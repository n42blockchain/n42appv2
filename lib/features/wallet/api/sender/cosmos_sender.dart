// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/atom_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/cosmos_chain_api.dart';
import 'package:n42_wallet/features/wallet/api/token_view_api.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/utils/validation/signature_validator.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

import 'chain_sender.dart';

/// Gas limit for a single MsgSend. Observed usage is 70k–120k across the
/// supported chains (Injective is the highest); unused gas is not refunded,
/// so the limit is kept modest.
const cosmosSendGasLimit = 200000;

/// Fee in base denom: `ceil(gasLimit × max(floor, 1.5 × market))`.
BigInt cosmosFee({
  required int gasLimit,
  required String floorPrice,
  String? marketPrice,
}) {
  // Prices are decimals such as "0.005"; scale by 1e18 to stay in BigInt.
  BigInt scaled(String v) {
    final parts = v.trim().split('.');
    final whole = BigInt.tryParse(parts[0].isEmpty ? '0' : parts[0]);
    final frac = parts.length > 1 ? parts[1] : '';
    if (whole == null || parts.length > 2 || !RegExp(r'^\d*$').hasMatch(frac)) {
      return BigInt.zero;
    }
    final f = (frac.length > 18 ? frac.substring(0, 18) : frac).padRight(18, '0');
    return whole * BigInt.from(10).pow(18) + BigInt.parse(f);
  }

  var price = scaled(floorPrice);
  if (marketPrice != null) {
    final market = scaled(marketPrice) * BigInt.from(3) ~/ BigInt.two;
    if (market > price) price = market;
  }
  final one = BigInt.from(10).pow(18);
  return (price * BigInt.from(gasLimit) + one - BigInt.one) ~/ one;
}

/// `account_number`/`sequence` from /cosmos/auth/v1beta1/accounts, whose
/// shape depends on the account type: BaseAccount, Injective's EthAccount
/// (`base_account`), vesting accounts (`base_vesting_account.base_account`).
({String accountNumber, String sequence})? cosmosBaseAccount(Object? account) {
  Object? node = account;
  for (var i = 0; i < 3 && node is Map; i++) {
    if (node['account_number'] != null) {
      return (
        accountNumber: node['account_number'].toString(),
        sequence: (node['sequence'] ?? '0').toString(),
      );
    }
    node = node['base_account'] ?? node['base_vesting_account'];
  }
  return null;
}

bool usesConfiguredCosmosRest(String coinType, String serviceUrl) =>
    coinType.toUpperCase() != CoinType.ATOM.name &&
    serviceUrl.trim().isNotEmpty;

/// Cosmos-SDK chain sender.
/// Handles ATOM, INJ, OSMO, TIA, DYDX, NTRN and all other Cosmos chains.
class CosmosSender implements ChainSender {
  final Map<String, dynamic>? _defaultChainConfig;
  final _tokenViewApi = TokenViewApi();
  final _trustdart = Trustdart();

  CosmosSender({Map<String, dynamic>? chainConfig})
    : _defaultChainConfig = chainConfig;

  /// 端点解析顺序：本次调用带的运行期配置 → 工厂注入的注册表配置。前者是钱包
  /// 持久化的 coin map，未必带 service；后者兜底。测试网取 service_test，取不到
  /// 就返回空让调用方失败——绝不能拿主网端点当测试网用。
  String _resolveServiceUrl(SendParams params) {
    for (final config in [params.chainConfig, _defaultChainConfig]) {
      final baseInfo = resolveChainBaseInfo(config);
      if (baseInfo == null) continue;
      final view = CoinConfigView(baseInfo);
      final url = params.isTest ? view.serviceTest : view.service;
      if (url.trim().isNotEmpty) return url;
    }
    return '';
  }

  // Known Cosmos chain metadata: chainId + denom
  static const Map<String, _CosmosChainMeta> _knownChains = {
    'ATOM': _CosmosChainMeta('cosmoshub-4', 'uatom', 6, '0.01'),
    'INJ': _CosmosChainMeta('injective-1', 'inj', 18, '500000000'),
    'OSMO': _CosmosChainMeta('osmosis-1', 'uosmo', 6, '0.05'),
    'TIA': _CosmosChainMeta('celestia', 'utia', 6, '0.004'),
    'DYDX': _CosmosChainMeta('dydx-mainnet-1', 'adydx', 18, '15000000000'),
    'NTRN': _CosmosChainMeta('neutron-1', 'untrn', 6, '0.01'),
    'AKT': _CosmosChainMeta('akashnet-2', 'uakt', 6),
    'SCRT': _CosmosChainMeta('secret-4', 'uscrt', 6),
    'JUNO': _CosmosChainMeta('juno-1', 'ujuno', 6),
    'KUJI': _CosmosChainMeta('kaiyo-1', 'ukuji', 6),
    'STRD': _CosmosChainMeta('stride-1', 'ustrd', 6),
    'XPRT': _CosmosChainMeta('core-1', 'uxprt', 6),
    'RUNE': _CosmosChainMeta('thorchain-1', 'rune', 8, '0'),
    'KAVA2': _CosmosChainMeta('kava_2222-10', 'ukava', 6),
    'SEI2': _CosmosChainMeta('pacific-1', 'usei', 6),
    'CRE': _CosmosChainMeta('crescent-1', 'ucre', 6),
    'SOMM': _CosmosChainMeta('sommelier-3', 'usomm', 6),
    'MARS': _CosmosChainMeta('mars-1', 'umars', 6),
    'CMDX': _CosmosChainMeta('comdex-1', 'ucmdx', 6),
    'BAND': _CosmosChainMeta('laozi-mainnet', 'uband', 6),
    'BLD': _CosmosChainMeta('agoric-3', 'ubld', 6),
    'BLZ': _CosmosChainMeta('bluzelle-9', 'ubnt', 6),
    'FET': _CosmosChainMeta('fetchhub-4', 'afet', 18, '5000000000'),
    'UMEE': _CosmosChainMeta('umee-1', 'uumee', 6),
    'AXL': _CosmosChainMeta('axelar-dojo-1', 'uaxl', 6),
    'CANTO': _CosmosChainMeta('canto_7700-1', 'acanto', 18, '1000000000000'),
    'LUNA': _CosmosChainMeta('phoenix-1', 'uluna', 6),
    'LUNC': _CosmosChainMeta('columbus-5', 'uluna', 6),
    'NOBLE': _CosmosChainMeta('noble-1', 'uusdc', 6),
    'STARS': _CosmosChainMeta('stargaze-1', 'ustars', 6),
    'QSR': _CosmosChainMeta('quasar-1', 'uqsr', 6),
    'COREUM': _CosmosChainMeta('coreum-mainnet-1', 'ucore', 6),
  };

  static Future<BigInt?> quoteFee(String coinType, String restUrl) async {
    final meta = _knownChains[coinType.toUpperCase()];
    if (meta == null) return null;
    final price = restUrl.trim().isEmpty
        ? null
        : await CosmosChainApi(restUrl, meta.denom).getGasPrice(meta.denom);
    return cosmosFee(
      gasLimit: cosmosSendGasLimit,
      floorPrice: meta.gasPrice,
      marketPrice: price,
    );
  }

  @override
  Future<SendResult> send(SendParams params) async {
    final coinType = params.coinType.toUpperCase();
    if (params.contractAddress.isNotEmpty) {
      return const SendResult.fail('Unsupported Cosmos token transfer');
    }
    if (params.isTest) {
      return const SendResult.fail('Unsupported Cosmos testnet signing');
    }
    final meta = _knownChains[coinType];
    final denomDecimals = meta?.decimals ?? params.decimals;
    // 运行期 chainConfig（钱包持久化的 coin map）可能没带 service；工厂注入的
    // 注册表配置里往往有可用端点，不回退就会把本可发送的链判成缺端点。
    final serviceUrl = _resolveServiceUrl(params);
    if (coinType != CoinType.ATOM.name && serviceUrl.trim().isEmpty) {
      return SendResult.fail('Missing Cosmos REST endpoint for $coinType');
    }
    final cosmosApi = usesConfiguredCosmosRest(coinType, serviceUrl)
        ? CosmosChainApi(
            serviceUrl,
            meta?.denom ?? 'u${coinType.toLowerCase()}',
          )
        : null;

    // Get balance
    final mmb = cosmosApi == null
        ? await _tokenViewApi.getBalance(
            BlockchainType.Cosmos.name,
            CoinType.ATOM.name,
            params.fromAddress,
            isTest: params.isTest,
          )
        : await cosmosApi.getBalance(params.fromAddress);
    if (mmb == null) {
      return SendResult.fail('Unable to query $coinType balance');
    }
    if (mmb.error) return SendResult.fail(mmb.data?.toString());
    final chainBalance = mmb.data as BigInt;
    if (chainBalance == BigInt.zero) {
      return SendResult.fail(S.current.g_key_wallet_m5(coinType));
    }

    // Fee = gas limit × gas price, at least the chain's minimum. Fee-market
    // chains (Cosmos Hub, Neutron, Osmosis) are queried and given headroom.
    final totalGasPrice = params.expectedFeeBaseUnits ??
        await quoteFee(coinType, serviceUrl);
    if (totalGasPrice == null || totalGasPrice <= BigInt.zero) {
      return SendResult.fail(S.current.g_audit_quote_changed);
    }

    BigInt valuePrice = ethToWeiString(
      params.amountDecimalString,
      denomDecimals,
    );
    double adjustedAmount = params.amount;

    if (valuePrice == chainBalance && params.sendMax) {
      if (totalGasPrice >= valuePrice) {
        return SendResult.fail(S.current.g_key_wallet_m5(coinType));
      }
      valuePrice = valuePrice - totalGasPrice;
      adjustedAmount = toEther(
        valuePrice.toString(),
        denomDecimals,
      ).toDouble();
    }
    if (valuePrice <= BigInt.zero ||
        totalGasPrice + valuePrice > chainBalance) {
      return SendResult.fail(S.current.g_key_wallet_m5(coinType));
    }

    MessageModel amm;
    if (coinType == 'ATOM') {
      amm = await AtomApi().getAccounts(params.fromAddress);
    } else {
      amm = await cosmosApi!.getAccount(params.fromAddress);
    }
    if (amm.error) return SendResult.fail(amm.data?.toString());

    final base = cosmosBaseAccount(amm.data);
    // A fresh account (never received funds) does not exist on chain; it
    // could not pay a fee anyway, and signing with number 0 would be invalid.
    if (base == null) return SendResult.fail(S.current.g_key_wallet_m5(coinType));
    final accountNumber = base.accountNumber;
    final sequence = base.sequence;
    final denom = meta?.denom ?? 'u${coinType.toLowerCase()}';
    final chainId = meta?.chainId;
    if (chainId == null) {
      return SendResult.fail('Unsupported Cosmos chain: $coinType');
    }

    final signMap = <String, dynamic>{
      'chainId': chainId,
      'toAddress': params.toAddress,
      'accountNumber': accountNumber,
      'sequence': sequence,
      // 缺省 memo 必须为空串——此前的字面量 'memo' 会写进链上交易，向依赖
      // memo 记账的交易所充值时产生噪音/误导。
      'memo': params.memo ?? '',
      'fee': {
        'gas': cosmosSendGasLimit.toString(),
        'amount': totalGasPrice.toString(),
        'denom': denom,
      },
      'amount': {'amount': valuePrice.toString(), 'denom': denom},
    };

    // Sign with the chain's own coin: it decides the bech32 prefix, the key
    // type (Injective uses ethsecp256k1) and the from address.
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

    // Validate signature
    final sigResult = SignatureValidator.validateSignedTransaction(
      signedTx: signStr,
      coinType: CoinType.ATOM.name,
    );
    if (!sigResult.isValid) {
      return SendResult.fail(
        sigResult.errorMessage ?? 'Signature validation failed',
      );
    }

    // Broadcast
    MessageModel sendMm;
    if (coinType == 'ATOM') {
      sendMm = await AtomApi().sendTxs(signStr);
    } else {
      sendMm = await cosmosApi!.sendTx(signStr);
    }

    if (sendMm.error) return SendResult.fail(sendMm.data?.toString());
    return SendResult.ok(sendMm.data?.toString(), actualAmount: adjustedAmount);
  }
}

class _CosmosChainMeta {
  final String chainId;
  final String denom;
  final int decimals;

  /// Gas price floor in base denom per gas unit (decimal string), at or
  /// above the chain's minimum (checked against each node's
  /// /cosmos/base/node/v1beta1/config or fee market on 2026-12-01).
  final String gasPrice;
  const _CosmosChainMeta(
    this.chainId,
    this.denom,
    this.decimals, [
    this.gasPrice = '0.025',
  ]);
}
