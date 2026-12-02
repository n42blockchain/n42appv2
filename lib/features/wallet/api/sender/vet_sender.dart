// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:math';

import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/features/utils/data_utils.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/vet_api.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';

import 'chain_sender.dart';

/// VeChain (VET) sender.
class VetSender implements ChainSender {
  final Trustdart _trustdart;
  final VetApi _api;
  final Object? Function() _ownerIdentity;
  final String? Function() _readMnemonic;

  VetSender({
    Trustdart? trustdart,
    VetApi? api,
    Object? Function()? ownerIdentity,
    String? Function()? readMnemonic,
  }) : _trustdart = trustdart ?? Trustdart(),
       _api = api ?? VetApi(),
       _ownerIdentity = ownerIdentity ?? _currentOwner,
       _readMnemonic = readMnemonic ?? _currentMnemonic;

  static Object? _currentOwner() {
    try {
      if (!globalWapAdapter.isWalletReady) return null;
      return (
        AppGlobals.walletStorageUuid,
        AppGlobals.userInfo,
        globalWapAdapter.walletIndex,
        globalWapAdapter.walletInfo,
      );
    } catch (_) {
      return null;
    }
  }

  static String? _currentMnemonic() {
    try {
      return globalWapAdapter.isWalletReady
          ? globalWapAdapter.walletInfo.mnemonic
          : null;
    } catch (_) {
      return null;
    }
  }

  final _dataUtils = DataUtils();

  @override
  Future<SendResult> send(SendParams params) async {
    final Object? owner;
    final String? mnemonic;
    try {
      owner = _ownerIdentity();
      mnemonic = params.privateKey == null ? _readMnemonic() : null;
    } catch (_) {
      return const SendResult.fail('Wallet is not ready');
    }
    bool signerIsCurrent() {
      try {
        return _ownerIdentity() == owner &&
            (params.privateKey != null ||
                (owner != null && mnemonic == _readMnemonic()));
      } catch (_) {
        return false;
      }
    }

    if (!signerIsCurrent() ||
        (params.privateKey ?? mnemonic ?? '').trim().isEmpty) {
      return const SendResult.fail('Wallet signing context is unavailable');
    }
    final vetApi = _api;

    // Get account balance
    final mmAccount = await vetApi.getAccount(
      params.fromAddress,
      isTest: params.isTest,
    );
    if (mmAccount.error) return SendResult.fail(mmAccount.data?.toString());
    final accountData = mmAccount.data as Map<String, dynamic>;

    // VET balance is in hex (wei)
    final balanceHex = accountData['balance']?.toString() ?? '0x0';
    final chainBalance = _dataUtils.hexToBigInt(
      balanceHex.startsWith('0x') ? balanceHex.substring(2) : balanceHex,
    );

    if (chainBalance == BigInt.zero) {
      return SendResult.fail(S.current.g_key_wallet_m5('VET'));
    }

    // Get best block for blockRef
    final mmBlock = await vetApi.getBestBlock(isTest: params.isTest);
    if (mmBlock.error) return SendResult.fail(mmBlock.data?.toString());
    final blockData = mmBlock.data as Map<String, dynamic>;
    final blockId = blockData['id']?.toString() ?? '';
    if (!RegExp(r'^0x[0-9a-fA-F]{16}').hasMatch(blockId)) {
      return const SendResult.fail('Invalid VeChain best block');
    }

    const int gasLimit = 21000;
    // VTHO cost = gasLimit * gasPriceCoef. At coef=0, minimal cost from energy.
    // For native VET transfer, no explicit fee from VET balance (paid in VTHO).
    BigInt valuePrice = ethToWeiString(
      params.amountDecimalString,
      params.decimals,
    );
    double adjustedAmount = params.amount;

    if (valuePrice > chainBalance) {
      return SendResult.fail(S.current.g_key_wallet_m5('VET'));
    }

    if (valuePrice == chainBalance && params.sendMax) {
      // VET transfer fee is in VTHO, not VET — so max = full balance
      // Just use exact balance
    }

    final valueHex = _dataUtils.bigIntToHex(valuePrice, need0x: true);

    final signMap = <String, dynamic>{
      'toAddress': params.toAddress,
      'amount': valueHex,
      // Native signers take decimal strings for every integer field.
      'gas': '$gasLimit',
      // 0x4a = mainnet, 0x27 = testnet
      'chainTag': '${params.isTest ? 0x27 : 0x4a}',
      'blockRef': vetBlockRef(blockId).toString(),
      'expiration': '32',
      'clauses': [
        {'to': params.toAddress, 'value': valueHex, 'data': '0x'},
      ],
      'gasPriceCoef': '0',
      'nonce': '${Random().nextInt(0xFFFFFFFF)}',
    };

    if (!signerIsCurrent()) {
      return const SendResult.fail('Wallet signing context changed');
    }
    final Map derived;
    try {
      derived = await _trustdart.generateAddress(
        CoinType.VET.name,
        params.path,
        'legacy',
        mnemonic: mnemonic ?? '',
        pk: params.privateKey ?? '',
        isTest: params.isTest,
      );
    } catch (_) {
      return const SendResult.fail('Unable to verify signing address');
    }
    if (!signerIsCurrent()) {
      return const SendResult.fail('Wallet signing context changed');
    }
    // VeChain uses 20-byte hex account addresses; compare their bytes.
    final address = derived['legacy'];
    if (address is! String ||
        !RegExp(r'^0x[0-9a-fA-F]{40}$').hasMatch(address) ||
        address.toLowerCase() != params.fromAddress.toLowerCase()) {
      return const SendResult.fail('Signing key does not match sender');
    }
    final signStr = await _trustdart.signTransaction(
      CoinType.VET.name,
      params.path,
      signMap,
      mnemonic: mnemonic ?? '',
      pk: params.privateKey ?? '',
    );
    if (!signerIsCurrent()) {
      return const SendResult.fail('Wallet signing context changed');
    }

    if (signStr.isEmpty) return SendResult.fail(S.current.g_key_wallet_m6);

    // Thor rejects raw transactions without the 0x prefix.
    final raw = signStr.startsWith('0x') ? signStr : '0x$signStr';
    final sendMm = await vetApi.sendTransaction(raw, isTest: params.isTest);
    if (sendMm.error) return SendResult.fail(sendMm.data?.toString());

    final txId =
        (sendMm.data as Map<String, dynamic>?)?['id']?.toString() ??
        sendMm.data?.toString();
    return SendResult.ok(txId, actualAmount: adjustedAmount);
  }
}

/// VeChain blockRef: the first 8 bytes of a block ID, as an unsigned integer.
BigInt vetBlockRef(String blockId) =>
    BigInt.parse(blockId.substring(2, 18), radix: 16);
