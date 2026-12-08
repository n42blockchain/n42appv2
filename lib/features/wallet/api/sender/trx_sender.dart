// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/features/utils/data_utils.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/trx_api.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/utils/transaction/coin_gas.dart';
import 'package:n42_wallet/features/wallet/utils/validation/signature_validator.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';

import 'chain_sender.dart';

/// Tron chain sender.
class TrxSender implements ChainSender {
  TrxSender({TrxApi? trxApi, Trustdart? trustdart})
    : _trxApi = trxApi ?? TrxApi(),
      _trustdart = trustdart ?? Trustdart();

  final TrxApi _trxApi;
  final Trustdart _trustdart;
  final _dataUtils = DataUtils();

  @override
  Future<SendResult> send(SendParams params) async {
    final isContract = params.contractAddress.isNotEmpty;
    final gas = getCoinGas(CoinType.TRX.name, contract: isContract);
    final isTestnet = params.isTest;

    final nativeBalance = await _trxApi.getBalanceTrx(
      params.fromAddress,
      '',
      isTest: isTestnet,
    );
    if (nativeBalance.error) {
      return SendResult.fail(nativeBalance.data?.toString());
    }
    final chainBalance = nativeBalance.data as BigInt;
    if (chainBalance <= BigInt.zero) {
      return SendResult.fail(S.current.g_key_wallet_m5('TRX'));
    }

    var tokenBalance = BigInt.zero;
    if (isContract) {
      final token = await _trxApi.getBalanceTrx(
        params.fromAddress,
        params.contractAddress,
        isTest: isTestnet,
      );
      if (token.error) return SendResult.fail(token.data?.toString());
      tokenBalance = token.data as BigInt;
      if (tokenBalance <= BigInt.zero) {
        return SendResult.fail(S.current.g_key_wallet_m4);
      }
    }

    final gasQuote = await _trxApi.getGasPriceTrx(isTest: isTestnet);
    if (gasQuote.error) return SendResult.fail(gasQuote.data?.toString());
    final gasPrice = gasQuote.data as BigInt;
    final totalGasPrice = gasPrice * BigInt.from(gas);

    BigInt valuePrice;
    double adjustedAmount = params.amount;

    if (!isContract) {
      valuePrice = ethToWeiString(params.amountDecimalString, params.decimals);
      if (valuePrice == chainBalance && params.sendMax) {
        if (totalGasPrice >= valuePrice) {
          return SendResult.fail(S.current.g_key_wallet_m5('TRX'));
        }
        valuePrice = valuePrice - totalGasPrice;
        adjustedAmount = toEther(
          valuePrice.toString(),
          params.decimals,
        ).toDouble();
      }
      if (valuePrice <= BigInt.zero ||
          totalGasPrice + valuePrice > chainBalance) {
        return SendResult.fail(S.current.g_key_wallet_m5('TRX'));
      }
    } else {
      valuePrice = ethToWeiString(
        params.amountDecimalString,
        params.tokenDecimals,
      );
      if (valuePrice <= BigInt.zero || valuePrice > tokenBalance) {
        return SendResult.fail(S.current.g_key_wallet_m4);
      }
      if (totalGasPrice > chainBalance) {
        return SendResult.fail(S.current.g_key_wallet_m5('TRX'));
      }
    }

    final block = await _trxApi.getBlockNowTrx(isTest: isTestnet);
    if (block.error) return SendResult.fail(block.data?.toString());
    final blockInfo = block.data is Map ? block.data['raw_data'] : null;
    if (blockInfo is! Map ||
        blockInfo['timestamp'] is! int ||
        blockInfo['number'] is! int) {
      return const SendResult.fail('Invalid TRON block header');
    }
    final txData = <String, dynamic>{
      'ownerAddress': params.fromAddress,
      'toAddress': params.toAddress,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
      'blockTime': blockInfo['timestamp'],
      'txTrieRoot': blockInfo['txTrieRoot'],
      'witnessAddress': blockInfo['witness_address'],
      'parentHash': blockInfo['parentHash'],
      'version': blockInfo['version'],
      'number': blockInfo['number'],
      'feeLimit': totalGasPrice.toInt(),
    };

    if (isContract) {
      txData['cmd'] = 'TRC20';
      txData['contractAddress'] = params.contractAddress;
      txData['amount'] = _dataUtils.bigIntToHex(valuePrice, need0x: false);
    } else {
      txData['amount'] = valuePrice.toInt();
      txData['cmd'] = CoinType.TRX.name;
    }

    String signStr;
    if (params.privateKey == null) {
      if (!AppGlobals.appContext.mounted) {
        return const SendResult.fail('Context is no longer valid');
      }
      signStr = await _trustdart.signTransaction(
        CoinType.TRX.name,
        params.path,
        txData,
        mnemonic: globalWapAdapter.walletInfo.mnemonic ?? '',
      );
    } else {
      signStr = await _trustdart.signTransaction(
        CoinType.TRX.name,
        params.path,
        txData,
        pk: params.privateKey!,
      );
    }

    if (signStr.isEmpty) return SendResult.fail(S.current.g_key_wallet_m6);

    // Validate signature
    final sigResult = SignatureValidator.validateSignedTransaction(
      signedTx: signStr,
      coinType: CoinType.TRX.name,
    );
    if (!sigResult.isValid) {
      return SendResult.fail(
        sigResult.errorMessage ?? 'Signature validation failed',
      );
    }

    final submitted = await _trxApi.sendTxTrx(signStr, isTest: isTestnet);
    if (submitted.error) return SendResult.fail(submitted.data?.toString());
    final txHash = submitted.data;
    if (txHash is! String || !RegExp(r'^[a-fA-F0-9]{64}$').hasMatch(txHash)) {
      return const SendResult.fail('TRON broadcast outcome is unknown');
    }
    return SendResult.ok(txHash, actualAmount: adjustedAmount);
  }
}
