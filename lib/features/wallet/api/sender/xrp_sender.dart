// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/xrp_api.dart';
import 'package:n42_wallet/features/wallet/api/token_view_api.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/utils/transaction/coin_gas.dart';
import 'package:n42_wallet/features/wallet/utils/validation/signature_validator.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

import 'chain_sender.dart';

/// XRP (Ripple) sender.
class XrpSender implements ChainSender {
  final _tokenViewApi = TokenViewApi();
  final _trustdart = Trustdart();

  @override
  Future<SendResult> send(SendParams params) async {
    final xrpApi = XrpApi();

    // Check destination account activation
    final mmDest = await xrpApi.getAccountInfoXrp(
      params.toAddress,
      params.isTest,
    );
    if (mmDest.error) {
      return SendResult.fail(S.current.g_key_t_45(params.toAddress));
    }
    final isCreate = (mmDest.data as Map<String, dynamic>)['account'] == true;

    // Reserves come from the network (base reserve is 1 XRP since 2024, it
    // was 10 earlier); they are locked and cannot be sent.
    final mmState = await xrpApi.getServerStateXrp(isTest: params.isTest);
    if (mmState.error) return SendResult.fail(mmState.data?.toString());
    final reserves = xrpReserves(mmState.data);
    if (reserves == null) return SendResult.fail(S.current.g_key_wallet_m6);
    final requestedDrops = ethToWeiString(
      params.amountDecimalString,
      params.decimals,
    );
    if (!isCreate && requestedDrops < reserves.base) {
      return SendResult.fail(
        S.current.g_key_t_52(toEther(reserves.base.toString(), 6).toString()),
      );
    }

    // Balance and sequence of the sender (account_info returns both).
    final mmb = await xrpApi.getAccountInfoXrp(
      params.fromAddress,
      params.isTest,
    );
    if (mmb.error) return SendResult.fail(mmb.data?.toString());
    final account = mmb.data as Map<String, dynamic>;
    final chainBalance = account['balance'] as BigInt;
    if (chainBalance == BigInt.zero) {
      return SendResult.fail(S.current.g_key_wallet_m5('XRP'));
    }
    final ownerCount = (account['ownerCount'] as num?)?.toInt() ?? 0;
    final spendable =
        chainBalance - reserves.base - reserves.inc * BigInt.from(ownerCount);

    // Get gas price
    final mmg =
        await _tokenViewApi.getGasPrice(
          BlockchainType.Ripple.name,
          CoinType.XRP.name,
          isTest: params.isTest,
        ) ??
        MessageModel.error();
    if (mmg.error) return SendResult.fail(mmg.data?.toString());
    final gasPrice = mmg.data as BigInt;
    final gas = getCoinGas(CoinType.XRP.name, contract: false);
    final totalGasPrice = gasPrice * BigInt.from(gas);

    BigInt valuePrice = ethToWeiString(
      params.amountDecimalString,
      params.decimals,
    );
    double adjustedAmount = params.amount;

    if (params.sendMax && valuePrice >= spendable) {
      valuePrice = spendable;
      if (totalGasPrice >= valuePrice) {
        return SendResult.fail(S.current.g_key_wallet_m5('XRP'));
      }
      valuePrice = valuePrice - totalGasPrice;
      adjustedAmount = toEther(
        valuePrice.toString(),
        params.decimals,
      ).toDouble();
    }
    if (valuePrice <= BigInt.zero || totalGasPrice + valuePrice > spendable) {
      return SendResult.fail(S.current.g_key_wallet_m5('XRP'));
    }

    final sequence = account['sequence'] ?? 0;

    // Get ledger index
    final mmLedger = await xrpApi.getLedgerXrp(isTest: params.isTest);
    if (mmLedger.error) return SendResult.fail(mmLedger.data?.toString());
    final ledgerIndex = mmLedger.data;

    final signMap = <String, dynamic>{
      'amount': valuePrice.toString(),
      'toAddress': params.toAddress,
      'sequence': sequence,
      'ledgerIndex': ledgerIndex,
      'fee': totalGasPrice.toString(),
      'txType': 'XRP',
      'issuer': '',
      'currency': '',
      if (params.destinationTag != null)
        'destinationTag': params.destinationTag,
    };

    final wi = globalWapAdapter.walletInfo;
    String signStr;
    if (params.privateKey == null) {
      if (!AppGlobals.appContext.mounted) {
        return const SendResult.fail('Context is no longer valid');
      }
      signStr = await _trustdart.signTransaction(
        CoinType.XRP.name,
        params.path,
        signMap,
        mnemonic: wi.mnemonic ?? '',
        pk: wi.privateKey ?? '',
      );
    } else {
      signStr = await _trustdart.signTransaction(
        CoinType.XRP.name,
        params.path,
        signMap,
        pk: params.privateKey!,
      );
    }

    if (signStr.isEmpty) return SendResult.fail(S.current.g_key_wallet_m6);

    // Validate signature
    final sigResult = SignatureValidator.validateSignedTransaction(
      signedTx: signStr,
      coinType: CoinType.XRP.name,
    );
    if (!sigResult.isValid) {
      return SendResult.fail(
        sigResult.errorMessage ?? 'Signature validation failed',
      );
    }

    final sendMm = await xrpApi.sendTxXrp(signStr, params.isTest);
    if (sendMm.error) return SendResult.fail(sendMm.data?.toString());
    return SendResult.ok(sendMm.data?.toString(), actualAmount: adjustedAmount);
  }
}

/// Base and per-object owner reserve in drops from [XrpApi.getServerStateXrp].
({BigInt base, BigInt inc})? xrpReserves(Object? state) {
  if (state is! Map) return null;
  final base = BigInt.tryParse('${state['reserve_base']}');
  final inc = BigInt.tryParse('${state['reserve_inc']}');
  if (base == null || inc == null) return null;
  return (base: base, inc: inc);
}
