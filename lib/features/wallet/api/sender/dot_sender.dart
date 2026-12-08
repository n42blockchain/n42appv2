// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/features/utils/data_utils.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/dot_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/dot_fee_check.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/utils/transaction/coin_gas.dart';

import 'chain_sender.dart';

/// Polkadot / Kusama sender.
class DotSender implements ChainSender {
  final _trustdart = Trustdart();
  final _dataUtils = DataUtils();

  @override
  Future<SendResult> send(SendParams params) async {
    final coinType = params.coinType.toUpperCase();
    final gas = getCoinGas(
      coinType,
      contract: params.contractAddress.isNotEmpty,
    );
    final dotApi = DotApi(coinType: coinType);

    // Get balance
    final mm = await dotApi.getTokens(
      params.fromAddress,
      coinType,
      isTest: params.isTest,
    );
    if (mm.error) return SendResult.fail(mm.data?.toString());
    final chainBalance = mm.data as BigInt;
    if (chainBalance == BigInt.zero) {
      return SendResult.fail(S.current.g_key_wallet_m5(coinType));
    }

    // Fixed gas estimate (DOT/KSM)
    final gasPrice = BigInt.from(10000000); // 0.01 DOT in planck
    final totalGasPrice = gasPrice * BigInt.from(gas);

    BigInt valuePrice = ethToWeiString(
      params.amountDecimalString,
      params.decimals,
    );
    double adjustedAmount = params.amount;

    if (valuePrice == chainBalance && params.sendMax) {
      if (totalGasPrice >= valuePrice) {
        return SendResult.fail(S.current.g_key_wallet_m5(coinType));
      }
      valuePrice = valuePrice - totalGasPrice;
      adjustedAmount = toEther(
        valuePrice.toString(),
        params.decimals,
      ).toDouble();
    }
    if (valuePrice <= BigInt.zero ||
        totalGasPrice + valuePrice > chainBalance) {
      return SendResult.fail(S.current.g_key_wallet_m5(coinType));
    }

    // Get chain data
    final genesisHash = await dotApi.getGenesisHash(
      index: 0,
      isTest: params.isTest,
    );
    if (genesisHash.error) return SendResult.fail(genesisHash.data?.toString());

    final nonce = await dotApi.getNonce(
      params.fromAddress,
      isTest: params.isTest,
    );
    if (nonce.error) return SendResult.fail(nonce.data?.toString());

    final runtimeVersion = await dotApi.getRuntimeVersion(
      isTest: params.isTest,
    );
    if (runtimeVersion.error) {
      return SendResult.fail(runtimeVersion.data?.toString());
    }

    // The mortal era starts at `blockNumber` and the signature commits to
    // that block's hash, so both must describe the same block: read the
    // header first, then the hash at its height.
    final blockNumber = await dotApi.getChainHeader(isTest: params.isTest);
    if (blockNumber.error) return SendResult.fail(blockNumber.data?.toString());
    final eraBlock = _dataUtils
        .hexToBigInt((blockNumber.data as Map<String, dynamic>)['number'])
        .toInt();

    final blockHash = await dotApi.getGenesisHash(
      index: eraBlock,
      isTest: params.isTest,
    );
    if (blockHash.error) return SendResult.fail(blockHash.data?.toString());

    final signMap = <String, dynamic>{
      'amount': _dataUtils.bigIntToHex(valuePrice, need0x: true),
      'toAddress': params.toAddress,
      'genesisHash': genesisHash.data,
      'blockHash': blockHash.data,
      'nonce': nonce.data,
      'specVersion':
          (runtimeVersion.data as Map<String, dynamic>)['specVersion'],
      'transactionVersion':
          (runtimeVersion.data as Map<String, dynamic>)['transactionVersion'],
      'blockNumber': eraBlock,
    };

    String signStr;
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

    if (signStr.isEmpty) return SendResult.fail(S.current.g_key_wallet_m6);

    // Substrate RPC rejects extrinsics without the 0x prefix.
    final extrinsic = signStr.startsWith('0x') ? signStr : '0x$signStr';

    // Real fee can only be known after signing: payment_queryInfo needs the
    // final encoded extrinsic. Check it before broadcasting so a conservative
    // pre-sign estimate can never under-fund the actual charge. A failed
    // lookup is non-fatal and falls back to the estimate.
    final realFee = await dotApi.queryRealFee(extrinsic, isTest: params.isTest);
    if (!canBroadcastWithFee(
      balance: chainBalance,
      amount: valuePrice,
      estimateFee: totalGasPrice,
      realFee: realFee,
    )) {
      return SendResult.fail(S.current.g_key_wallet_m5(coinType));
    }

    final sendMm = await dotApi.submitTxHash(extrinsic, isTest: params.isTest);
    if (sendMm.error) return SendResult.fail(sendMm.data?.toString());
    return SendResult.ok(sendMm.data?.toString(), actualAmount: adjustedAmount);
  }
}
