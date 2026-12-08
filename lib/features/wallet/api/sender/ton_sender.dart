// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:convert';

import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/features/utils/data_utils.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/ton_api.dart';
import 'package:n42_wallet/features/wallet/utils/chain/ton_address.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';

import 'chain_sender.dart';

/// Network fee reserved for one TON wallet transfer (nanotons). Real
/// fees are ~0.003–0.006 TON; the remainder stays in the wallet.
final tonFeeReserve = BigInt.from(10000000); // 0.01 TON

/// TON attached to a jetton transfer to pay the jetton wallets' gas
/// (~0.03–0.04 TON for USDT, more when the recipient's jetton wallet has to
/// be deployed). The unused part is refunded to the sender.
final tonJettonAttach = BigInt.from(50000000); // 0.05 TON

/// TON needed in the wallet to send a jetton.
BigInt get tonJettonFeeNeeded => tonJettonAttach + tonFeeReserve;

/// TON (The Open Network) sender: native TON and TEP-74 jettons (USDT).
class TonSender implements ChainSender {
  TonSender({TonApi Function(bool isTest)? apiFactory, Trustdart? trustdart})
    : _apiFactory = apiFactory ?? ((t) => TonApi(isTest: t)),
      _trustdart = trustdart ?? Trustdart();

  final TonApi Function(bool isTest) _apiFactory;
  final Trustdart _trustdart;
  final _dataUtils = DataUtils();

  @override
  Future<SendResult> send(SendParams params) async {
    final coinType = params.coinType.toUpperCase();
    if (!TonAddress.canSendTo(
      params.fromAddress,
      params.toAddress,
      isTest: params.isTest,
    )) {
      return SendResult.fail(S.current.g_key_t_50);
    }
    final memo = params.memo?.trim() ?? '';
    if (utf8.encode(memo).length > tonMaxCommentBytes) {
      return SendResult.fail(
        S.current.g_key_send_memo_too_long(tonMaxCommentBytes),
      );
    }
    final tonApi = _apiFactory(params.isTest);
    try {
      return params.contractAddress.isEmpty
          ? await _sendTon(params, tonApi, coinType, memo)
          : await _sendJetton(params, tonApi, coinType, memo);
    } catch (e) {
      return SendResult.fail(e.toString());
    }
  }

  Future<BigInt?> _tonBalance(TonApi api, String address) async {
    final mm = await api.getBalanceTon(address);
    return mm.error ? null : mm.data as BigInt;
  }

  Future<SendResult> _sendTon(
    SendParams params,
    TonApi api,
    String coinType,
    String memo,
  ) async {
    final chainBalance = await _tonBalance(api, params.fromAddress);
    if (chainBalance == null) return SendResult.fail(S.current.g_key_t_44);
    BigInt value = ethToWeiString(params.amountDecimalString, params.decimals);
    double adjustedAmount = params.amount;
    // PAY_FEES_SEPARATELY: the fee comes on top of the value, so send-max
    // leaves the fee reserve in the wallet.
    if (params.sendMax && value + tonFeeReserve > chainBalance) {
      value = chainBalance - tonFeeReserve;
      adjustedAmount = toEther(value.toString(), params.decimals).toDouble();
    }
    if (value <= BigInt.zero || value + tonFeeReserve > chainBalance) {
      return SendResult.fail(S.current.g_key_wallet_m5(coinType));
    }
    return _signAndSubmit(params, api, coinType, {
      'amount': _dataUtils.bigIntToHex(value, need0x: false),
      'toAddress': params.toAddress,
      'fromAddress': params.fromAddress,
      'contractAddress': '',
      'memo': memo,
      'bounceable': tonBounceable(params.toAddress),
    }, adjustedAmount);
  }

  /// TEP-74: the wallet sends `transfer` to the sender's OWN jetton wallet,
  /// which forwards the tokens to the recipient's jetton wallet (deployed
  /// on first receipt). Fees are paid in TON.
  Future<SendResult> _sendJetton(
    SendParams params,
    TonApi api,
    String coinType,
    String memo,
  ) async {
    final symbol = (params.chainConfig?['unit'] ?? 'USDT').toString();
    final master = params.contractAddress;
    final to = params.toAddress;
    if (TonAddress.tryParse(master) == null) {
      return SendResult.fail(S.current.g_key_t_50);
    }
    // Tokens sent to a jetton wallet "as owner" can never be moved again.
    if (await api.isJettonWallet(to)) {
      return SendResult.fail(S.current.g_key_ton_recipient_is_jetton_wallet);
    }

    final tonBalance = await _tonBalance(api, params.fromAddress);
    if (tonBalance == null) return SendResult.fail(S.current.g_key_t_44);
    if (tonBalance < tonJettonFeeNeeded) {
      return SendResult.fail(
        S.current.g_key_ton_jetton_fee_needed(
          symbol,
          toEther(tonJettonFeeNeeded.toString(), 9).toString(),
        ),
      );
    }

    final wallet = await api.getJettonWallet(params.fromAddress, master);
    if (wallet == null)
      return SendResult.fail(S.current.g_key_wallet_m5(symbol));
    BigInt amount = ethToWeiString(params.amountDecimalString, params.decimals);
    double adjustedAmount = params.amount;
    // Fees are paid in TON, so "max" is the whole jetton balance.
    if (params.sendMax && amount > wallet.balance) {
      amount = wallet.balance;
      adjustedAmount = toEther(amount.toString(), params.decimals).toDouble();
    }
    if (amount <= BigInt.zero || amount > wallet.balance) {
      return SendResult.fail(S.current.g_key_wallet_m5(symbol));
    }

    return _signAndSubmit(params, api, coinType, {
      'amount': _dataUtils.bigIntToHex(amount, need0x: false),
      'toAddress': to,
      'fromAddress': params.fromAddress,
      // Destination of the outgoing message: the sender's jetton wallet.
      'contractAddress': TonAddress.tryParse(wallet.address)!
          .friendly(testnet: params.isTest),
      'attachedAmount': _dataUtils.bigIntToHex(tonJettonAttach, need0x: false),
      // 1 nanoton makes the recipient wallet get transfer_notification with
      // the comment, which is how exchanges detect and credit deposits.
      'forwardAmount': '01',
      'memo': memo,
    }, adjustedAmount);
  }

  Future<SendResult> _signAndSubmit(
    SendParams params,
    TonApi api,
    String coinType,
    Map<String, dynamic> fields,
    double adjustedAmount,
  ) async {
    final seqno = await api.getSeqnoTon(params.fromAddress);
    if (seqno.error) return SendResult.fail(seqno.data?.toString());
    final expireAt =
        DateTime.now()
            .add(const Duration(seconds: 60))
            .millisecondsSinceEpoch ~/
        1000;
    final signMap = <String, dynamic>{
      ...fields,
      'sequenceNumber': seqno.data,
      'expireAt': expireAt,
      'withHash': true,
    };

    final String signStr;
    if (params.privateKey == null) {
      if (!AppGlobals.appContext.mounted) {
        return const SendResult.fail('Context is no longer valid');
      }
      signStr = await _trustdart.signTransaction(
        coinType,
        params.path,
        signMap,
        mnemonic: globalWapAdapter.walletInfo.mnemonic ?? '',
      );
    } else {
      signStr = await _trustdart.signTransaction(
        coinType,
        params.path,
        signMap,
        pk: params.privateKey!,
      );
    }

    final signed = parseTonSigned(signStr);
    if (signed == null) return SendResult.fail(S.current.g_key_wallet_m6);

    final sendMm = await api.submitTon(signed.boc);
    if (sendMm.error) return SendResult.fail(sendMm.data?.toString());
    // Record the external message hash: sendBoc only echoes a request ID,
    // which no explorer or status lookup understands.
    return SendResult.ok(signed.hash, actualAmount: adjustedAmount);
  }
}

/// A text comment must fit the message body's single cell (127 bytes minus
/// the 4-byte opcode); exchanges credit deposits by this comment.
const tonMaxCommentBytes = 123;

/// Bounce flag for [address]: user-friendly addresses carry it (EQ…/kQ…
/// bounceable, UQ…/0Q… not). A non-bounceable transfer is what lets TON reach
/// a fresh wallet that is not deployed yet; raw `0:…` addresses keep bounce.
bool tonBounceable(String address) {
  final a = address.trim();
  if (a.startsWith('UQ') || a.startsWith('0Q')) return false;
  return true;
}

/// Native TON signing output with `withHash`: `{"boc": base64, "hash": hex}`.
({String boc, String hash})? parseTonSigned(String raw) {
  if (raw.isEmpty) return null;
  try {
    final m = jsonDecode(raw);
    if (m is! Map) return null;
    final boc = m['boc'], hash = m['hash'];
    if (boc is! String || boc.isEmpty) return null;
    if (hash is! String || !RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(hash)) {
      return null;
    }
    return (boc: boc, hash: hash.toLowerCase());
  } on FormatException {
    return null;
  }
}

/// Recipient input as an address: accepts `ton://transfer/<addr>?…` links
/// and keeps raw `0:<hex>` addresses whole (splitting on ':' broke them).
String normalizeTonRecipient(String input) {
  var a = input.trim();
  final link = RegExp(
    r'^ton://transfer/([^?/#]+)',
    caseSensitive: false,
  ).firstMatch(a);
  if (link != null) {
    try {
      a = Uri.decodeComponent(link.group(1)!);
    } on FormatException {
      return '';
    } on ArgumentError {
      return '';
    }
  }
  return a;
}
