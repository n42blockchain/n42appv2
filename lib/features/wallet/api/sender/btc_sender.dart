// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:meta/meta.dart';
import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/btc_api.dart';
import 'package:n42_wallet/features/wallet/api/token_view_api.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/utils/validation/signature_validator.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

import 'chain_sender.dart';

import 'package:n42_wallet/features/wallet/utils/transaction/utxo_order.dart';

/// Bitcoin-family sender: BTC, LTC, DOGE, BCH, DASH.
class BtcSender implements ChainSender {
  final _tokenViewApi = TokenViewApi();
  final _trustdart = Trustdart();

  @override
  Future<SendResult> send(SendParams params) async {
    final coinType = params.coinType.toUpperCase();
    final isTestNet = params.isTest;
    String fromAddress = params.fromAddress;

    // BCH uses legacy address for UTXOs
    if (coinType == CoinType.BCH.name) {
      if (!AppGlobals.appContext.mounted) {
        return const SendResult.fail('Context is no longer valid');
      }
      fromAddress = globalWapAdapter.getAddress(coinType, addrType: 'legacy');
    }

    // Get fee rate — use caller-provided value when available (skips API call)
    final int averageValue =
        params.btcFeeRate ??
        await _tokenViewApi.getUtxoFeeRate(coinType, isTest: isTestNet);

    final valuePrice = ethToWeiString(params.amountDecimalString, 8);
    final bool allValue;
    final List<Map<String, dynamic>> collectedUtxos;

    if (params.prebuiltUtxos != null && params.prebuiltUtxos!.isNotEmpty) {
      // Use pre-fetched UTXOs from UI — skips balance + UTXO network calls
      collectedUtxos = params.prebuiltUtxos!;
      allValue = params.sendMax;
    } else {
      // Fetch balance and UTXOs from scratch
      final mmb =
          await _tokenViewApi.getBalance(
            BlockchainType.Bitcoin.name,
            coinType,
            fromAddress,
            isTest: isTestNet,
          ) ??
          MessageModel.error();
      if (mmb.error) return SendResult.fail(mmb.data?.toString());
      final balance = mmb.data as BigInt;
      if (balance == BigInt.zero) {
        return SendResult.fail(S.current.g_key_wallet_m5(coinType));
      }
      // "Max" means sweep every UTXO. The displayed amount can be rounded, so
      // requiring it to equal the balance exactly silently disabled sweeping.
      allValue = params.sendMax;
      final List<Map<String, dynamic>> utxos = [];
      final mmutxo = await _getUTXO(
        coinType,
        valuePrice,
        fromAddress,
        utxos,
        0,
        averageValue,
        1000,
        1,
        allValue,
        inputVBytes: estimatedInputVBytes(fromAddress),
        isTest: isTestNet,
      );
      if (mmutxo.error) return SendResult.fail(mmutxo.data?.toString());
      collectedUtxos = List<Map<String, dynamic>>.from(
        mmutxo.data['utxo'] as List,
      );
    }

    // Calculate byte size and fees (uses real toAddress for accuracy)
    final byteSize = await _getSignByteSize(
      coinType,
      params.path,
      collectedUtxos,
      valuePrice,
      averageValue,
      fromAddress,
      params.toAddress,
      max: allValue,
      privateKey: params.privateKey,
    );
    if (byteSize <= 0) return SendResult.fail(S.current.g_key_wallet_m6);
    final byteSizeFees = byteSize * averageValue;

    double adjustedAmount = params.amount;
    if (allValue) {
      // Integer satoshis: double subtraction could drift by a satoshi.
      final totalUtxoValue = collectedUtxos.fold<BigInt>(
        BigInt.zero,
        (s, u) => s + BigInt.parse(u['value'] as String),
      );
      final received = totalUtxoValue - BigInt.from(byteSizeFees);
      if (received <= BigInt.zero) {
        return SendResult.fail(S.current.g_key_wallet_m5(coinType));
      }
      adjustedAmount = toEther(received.toString(), 8).toDouble();
    } else {
      final totalUtxoValue = BigInt.from(
        collectedUtxos.fold<int>(
          0,
          (s, u) => s + int.parse(u['value'] as String),
        ),
      );
      if (BigInt.from(byteSizeFees) + valuePrice > totalUtxoValue) {
        return SendResult.fail(S.current.g_key_wallet_m5(coinType));
      }
    }
    if (adjustedAmount <= 0) {
      return SendResult.fail(S.current.g_key_wallet_m5(coinType));
    }

    // Normalize BCH toAddress (strip "bitcoincash:" prefix)
    String toAddress = params.toAddress;
    if (coinType == CoinType.BCH.name) {
      final parts = toAddress.split(':');
      if (parts.length == 2) toAddress = parts[1];
    }

    // Sign
    final btcTxMap = <String, dynamic>{
      'toAddress': toAddress,
      'amount': valuePrice.toInt(),
      'byteFee': averageValue,
      'changeAddress': fromAddress,
      'fees': byteSizeFees,
      'utxo': collectedUtxos,
      'max': allValue,
    };

    String signStr;
    if (params.privateKey?.isNotEmpty ?? false) {
      signStr = await _trustdart.signTransaction(
        coinType,
        params.path,
        btcTxMap,
        pk: params.privateKey!,
      );
    } else {
      if (!AppGlobals.appContext.mounted) {
        return const SendResult.fail('Context is no longer valid');
      }
      signStr = await _trustdart.signTransaction(
        coinType,
        params.path,
        btcTxMap,
        mnemonic: globalWapAdapter.walletInfo.mnemonic ?? '',
      );
    }

    if (signStr.isEmpty) return SendResult.fail(S.current.g_key_wallet_m6);

    // Validate signature
    final sigResult = SignatureValidator.validateSignedTransaction(
      signedTx: signStr,
      coinType: coinType,
    );
    if (!sigResult.isValid) {
      return SendResult.fail(
        sigResult.errorMessage ?? 'Signature validation failed',
      );
    }

    // Broadcast
    final sendMm =
        await _tokenViewApi.sendTx(
          BlockchainType.Bitcoin.name,
          coinType,
          signStr,
          netMode: params.isTest ? 'test' : 'main',
        ) ??
        MessageModel.error();

    if (sendMm.error) return SendResult.fail(sendMm.data?.toString());
    return SendResult.ok(sendMm.data?.toString(), actualAmount: adjustedAmount);
  }

  /// Virtual size of the transaction [params] would sign at [feeRate],
  /// spending exactly [params.prebuiltUtxos]. Used to price replacements
  /// (BIP-125 requires the new fee to cover the new size at the relay rate).
  Future<int> estimateSignedVBytes(SendParams params, int feeRate) {
    final coinType = params.coinType.toUpperCase();
    final from = coinType == CoinType.BCH.name
        ? globalWapAdapter.getAddress(coinType, addrType: 'legacy')
        : params.fromAddress;
    return _getSignByteSize(
      coinType,
      params.path,
      params.prebuiltUtxos ?? const [],
      ethToWeiString(params.amountDecimalString, 8),
      feeRate,
      from,
      params.toAddress,
      max: params.sendMax,
      privateKey: params.privateKey,
    );
  }

  Future<MessageModel> _getUTXO(
    String coinType,
    BigInt value,
    String address,
    List<Map<String, dynamic>> utxos,
    int input2Price,
    int gasFee,
    int pageSize,
    int pageNum,
    bool allValue, {
    required int inputVBytes,
    bool isTest = false,
  }) async {
    final mm = await _tokenViewApi.getUTXOBtc(
      coinType,
      address,
      pageSize: pageSize,
      pageNum: pageNum,
      isTest: isTest,
    );
    if (mm.error) return mm;

    final page = mm.data as List<dynamic>;
    final bool lastPage = isTest || page.length < pageSize;
    final unspents = utxosLargestFirst(page, isTest: isTest);

    final mmutxoC = await _calculateGasFee(
      value,
      unspents,
      utxos,
      input2Price,
      gasFee,
      inputVBytes: inputVBytes,
      allValue: allValue,
      isTest: isTest,
    );
    if (mmutxoC.error) return mmutxoC;
    final collected = mmutxoC.data['inputPrice'] as int;
    final fee = (utxos.length * inputVBytes + 78) * gasFee;
    if (!allValue && BigInt.from(collected - fee) >= value) return mmutxoC;

    if (lastPage) {
      if (allValue && utxos.isNotEmpty) return mmutxoC;
      return MessageModel.error()..data = S.current.g_key_wallet_m5(coinType);
    }
    return _getUTXO(
      coinType,
      value,
      address,
      (mmutxoC.data['utxo'] as List).cast<Map<String, dynamic>>(),
      mmutxoC.data['inputPrice'] as int,
      gasFee,
      pageSize,
      pageNum + 1,
      allValue,
      inputVBytes: inputVBytes,
      isTest: isTest,
    );
  }

  Future<MessageModel> _calculateGasFee(
    BigInt value,
    List<dynamic> unspents,
    List<Map<String, dynamic>> utxos,
    int input2Price,
    int gasFee, {
    required int inputVBytes,
    required bool allValue,
    bool isTest = false,
  }) async {
    final int valuePriceInt = value.toInt();

    for (final item in unspents) {
      final u = item as Map<String, dynamic>;
      if (isTest) {
        u['hex'] ??= await BtcApi(test: true).getPrevoutScript(u);
        if (u['hex'] == null) {
          return MessageModel.error()..data = S.current.g_key_wallet_m6;
        }
        final amount = u['value'] as int;
        input2Price += amount;
        utxos.add({
          'txid': u['txid'],
          'vout': u['vout'],
          'value': amount.toString(),
          'script': u['hex'],
        });
      } else {
        final amount = ethToWeiString(
          double.parse(u['value'].toString()).toString(),
          8,
        );
        input2Price += amount.toInt();
        utxos.add({
          'txid': u['txid'],
          'vout': u['output_no'],
          'value': amount.toString(),
          'script': u['hex'],
        });
      }

      final byteSizeFees = (utxos.length * inputVBytes + 78) * gasFee;
      if (!allValue && byteSizeFees + valuePriceInt <= input2Price) break;
    }

    final rmm = MessageModel();
    rmm.data = {'utxo': utxos, 'inputPrice': input2Price};
    return rmm;
  }

  /// Virtual size of one input spent from [address], for UTXO selection.
  /// The exact fee is computed afterwards by the native signer; this only
  /// decides how many UTXOs to gather. Legacy's 148 bytes over-selected
  /// SegWit inputs (~68 vB) by more than 2×.
  @visibleForTesting
  static int estimatedInputVBytes(String address) {
    final a = address.toLowerCase();
    if (a.startsWith('bc1p') || a.startsWith('tb1p')) return 58; // P2TR
    if (a.startsWith('bc1q') ||
        a.startsWith('tb1q') ||
        a.startsWith('ltc1q') ||
        a.startsWith('tltc1q')) {
      return 68; // P2WPKH
    }
    return 148; // P2PKH
  }

  Future<int> _getSignByteSize(
    String coinType,
    String path,
    List<Map<String, dynamic>> utxos,
    BigInt price,
    int byteFee,
    String address,
    String toAddress, {
    bool max = false,
    String? privateKey,
  }) async {
    final btcTxMap = <String, dynamic>{
      'utxo': utxos,
      'toAddress': toAddress,
      'amount': price.toInt(),
      'byteFee': byteFee,
      'changeAddress': address,
      'max': max,
    };
    String signByteSize;
    if (privateKey == null || privateKey.isEmpty) {
      signByteSize = await _trustdart.signTransactionMaxValue(
        coinType,
        path,
        btcTxMap,
        mnemonic: globalWapAdapter.walletInfo.mnemonic ?? '',
      );
    } else {
      signByteSize = await _trustdart.signTransactionMaxValue(
        coinType,
        '',
        btcTxMap,
        pk: privateKey,
      );
    }
    return int.tryParse(signByteSize) ?? 0;
  }
}
