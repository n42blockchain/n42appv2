import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/core/config/proxy_config.dart';
import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/ada_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/algo_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/apt_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/atom_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/btc_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/cosmos_balance_api_registry.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/dot_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/egld_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/xlm_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/vet_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/eth_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/fil_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/near_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/sol_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/sui_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/ton_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/trx_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/xrp_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/xtz_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/zil_api.dart';
import 'package:n42_wallet/features/wallet/api/utxo/providers/doge_provider.dart';
import 'package:n42_wallet/features/wallet/api/utxo/providers/bch_provider.dart';
import 'package:n42_wallet/features/wallet/api/utxo/providers/dash_insight_provider.dart';
import 'package:n42_wallet/features/wallet/api/utxo/providers/esplora_provider.dart';
import 'package:n42_wallet/features/wallet/api/utxo/utxo_index.dart';
import 'package:n42_wallet/features/wallet/utils/transaction/coin_gas.dart';
import 'package:n42_wallet/generated/l10n.dart';

part 'token_view_api_btc.dart';
part 'token_view_api_eth.dart';
part 'token_view_api_ns.dart';

class TokenViewApi {
  late String url;
  late Map<String, String> header;
  final UtxoProviderRegistry _utxoRegistry;
  final UtxoHttpFetch _utxoFetch;
  final SolApi _solApi;
  final Future<HttpStatusResult> Function(Uri)? _walletRead;

  TokenViewApi({
    UtxoHttpFetch? utxoFetch,
    SolApi? solApi,
    Future<HttpStatusResult> Function(Uri)? walletRead,
  }) : _utxoRegistry = utxoFetch == null
           ? _sharedUtxoRegistry
           : UtxoProviderRegistry(fetch: utxoFetch),
       _utxoFetch = utxoFetch ?? defaultUtxoFetch,
       _solApi = solApi ?? SolApi(),
       _walletRead = walletRead {
    url = AppConfig.getApiUrlOnline('tokenViewUri');
    header = {'content-type': 'application/json'};
  }

  Future<int?> getErc20Decimals(String contractAddress, String rpcUrl) {
    return EthAPI.getErc20Decimals(contractAddress, rpcUrl);
  }

  // ── 公共列表查询 ───────────────────────────────────────────────────────────

  Future<HttpStatusResult> _read(Uri endpoint) {
    final read = _walletRead;
    if (read != null) return read(endpoint);
    return BaseApi.requestEmptyH.requestWithStatus(
      endpoint.toString(),
      method: 'GET',
      header: header,
    );
  }

  /// Keep deployed wallet reads available while the new proxy routes roll out.
  /// An HTTP 404 means the new route was not installed. A 401 from the proxy
  /// means its auth token is unavailable/rejected; for public wallet catalogs
  /// the legacy endpoint is still authoritative and safe to fall back to.
  /// Other application errors returned by an installed route stay authoritative.
  Future<MessageModel> _readWalletResource(
    String endpoint,
    Map<String, String> query, {
    String? legacyPath,
    bool fallbackOnUnauthorized = false,
  }) async {
    try {
      final proxy = Uri.parse(endpoint).replace(queryParameters: query);
      var response = await _read(proxy);
      final canFallback =
          legacyPath != null &&
          (response.statusCode == 404 ||
              (fallbackOnUnauthorized && response.statusCode == 401));
      if (canFallback) {
        final legacy = Uri.parse(url).resolve(legacyPath);
        response = await _read(legacy.replace(queryParameters: query));
      }
      final payload = response.jsonObject;
      if (response.statusCode == 200 && payload?['code'] == 200) {
        return MessageModel()..data = payload!['data'];
      }
      return MessageModel.error()
        ..data =
            payload?['msg'] ?? payload?['error'] ?? 'Wallet lookup unavailable';
    } catch (e) {
      return MessageModel.error()..data = e.toString();
    }
  }

  /// 获取币列表（主链 + 代币）
  Future<MessageModel> getChainListAll({
    String chains = '',
    String coins = '',
  }) => _readWalletResource(
    ProxyConfig.walletCatalog,
    {
      if (chains.isNotEmpty) 'chains': chains,
      if (coins.isNotEmpty) 'coins': coins,
    },
    legacyPath: 'v2/chains/coins/v2',
    fallbackOnUnauthorized: true,
  );

  /// 获取某主链的所有代币列表
  Future<MessageModel> getTokenListFullname(String fullname) async {
    final reply = await _readWalletResource(
      ProxyConfig.walletChainTokens,
      {'chains': fullname},
      legacyPath: 'v1/chains/coins',
      fallbackOnUnauthorized: true,
    );
    if (reply.error) return reply;
    final chains = reply.data;
    if (chains is! List) {
      return MessageModel.error()..data = 'Invalid wallet catalog';
    }
    if (chains.isEmpty) return reply..data = [];
    final chain = chains.first;
    if (chain is! Map || chain['coins'] is! List) {
      return MessageModel.error()..data = 'Invalid wallet catalog';
    }
    return reply..data = chain['coins'];
  }

  /// 获取某笔交易的确认数
  Future<MessageModel> getTxConfirmation(String coinType, String txHash) async {
    final coin = coinType.toUpperCase();
    if (!_utxoRegistry.supports(coin)) {
      return MessageModel.error()..data = 'No UTXO provider for $coin';
    }
    return _getIndependentUtxoConfirmations(coin, txHash);
  }

  // ── 多链 dispatch ──────────────────────────────────────────────────────────

  /// 获取余额（按链分派）
  Future<MessageModel?> getBalance(
    String blockchain,
    String coinType,
    String address, {
    String contract = '',
    bool returnDouble = false,
    bool isTest = false,
    String? rpc,
  }) async {
    switch (blockchain) {
      case 'Bitcoin':
        if (isTest) {
          final coin = coinType.toUpperCase();
          if (coin == 'BTC') return BtcApi(test: true).getBalance(address);
          return MessageModel.error()..data = '$coin testnet is unsupported';
        }
        return await getBalanceBtc(
          coinType,
          address,
          returnDouble: returnDouble,
        );
      case 'Ethereum':
        return await getBalanceEth(
          coinType,
          address,
          contract,
          isTest: isTest,
          rpc: rpc,
        );
      case 'Solana':
        return _solApi.getBalance(address, contract, isTest: isTest);
      case 'Tron':
        return await TrxApi().getBalanceTrx(address, contract, isTest: isTest);
      case 'Algorand':
        return await AlgoApi().getBalance(
          address,
          assetId: contract,
          isTest: isTest,
        );
      case 'Tezos':
        return await XtzApi().getBalanceXtz(
          address,
          contract,
          'balance',
          isTest,
        );
      case 'Ripple':
        return await XrpApi().getAccountInfoXrp(address, isTest);
      case 'Cosmos':
        final api = resolveCosmosBalanceApi(coinType, isTest: isTest);
        if (api == null) {
          return MessageModel.error()
            ..data = 'Unsupported Cosmos balance chain: $coinType';
        }
        return await api.getBalance(
          address,
          denom: contract.isEmpty ? null : contract,
        );
      case 'Filecoin':
        return await FilApi().getBalance(address, isTest: isTest);
      case 'Polkadot':
        return await DotApi().getTokens(address, coinType, isTest: isTest);
      case 'Aptos':
        return await AptApi(isTest: isTest)
            .getBalance(address, contract: contract);
      case 'Sui':
        return await SuiApi(isTest: isTest).getBalanceSui(address);
      case 'TheOpenNetwork':
        final ton = TonApi(isTest: isTest);
        return contract.isEmpty
            ? await ton.getBalanceTon(address)
            : await ton.getJettonBalance(address, contract);
      case 'Zilliqa':
        return await ZilApi(isTest: isTest).getBalance(address);
      case 'Near':
        return await NearApi(isTest: isTest).getBalance(address);
      case 'MultiversX':
        return await EgldApi().getBalance(address, isTest: isTest);
      case 'Stellar':
        return await XlmApi().getBalance(address, isTest: isTest);
      case 'VeChain':
        return await VetApi().getBalance(address, isTest: isTest);
      case 'Cardano':
        return await AdaApi(
          projectId: const String.fromEnvironment(
            'BLOCKFROST_PROJECT_ID',
            defaultValue: '',
          ),
        ).getBalance(address, isTest: isTest);
    }
    return null;
  }

  /// 发送交易（按链分派）
  Future<MessageModel?> sendTx(
    String blockchain,
    String coinType,
    dynamic signHash, {
    String netMode = 'main',
    String? rpc,
  }) async {
    switch (blockchain) {
      case 'Bitcoin':
        return await sendTxBtc(coinType, signHash, isTest: netMode != 'main');
      case 'Ethereum':
        return await sendTxEth(coinType, signHash, netMode, rpc: rpc);
      case 'Solana':
        return _solApi.sendTransaction(signHash, isTest: netMode != 'main');
      case 'Tron':
        return TrxApi().sendTxTrx(signHash, isTest: netMode != 'main');
      case 'Cosmos':
        return await AtomApi().sendTxs(signHash);
      case 'Algorand':
        return await AlgoApi().sendTx(signHash, isTest: netMode != 'main');
      case 'Zilliqa':
        return await ZilApi(isTest: netMode != 'main')
            .createTransaction(signHash);
    }
    return null;
  }

  /// 获取 gasPrice（按链分派）
  Future<MessageModel?> getGasPrice(
    String blockchain,
    String coinType, {
    bool isTest = false,
    String? rpc,
    String signMessage = '',
  }) async {
    switch (blockchain) {
      case 'Ethereum':
        return await getGasPriceEth(coinType, isTest: isTest, rpc: rpc);
      case 'Solana':
        return await _solApi.getFeeForMessage(signMessage, isTest: isTest);
      case 'Tron':
        return TrxApi().getGasPriceTrx(isTest: isTest);
      case 'Algorand':
        return await AlgoApi().getTransactionsParams(isTest: isTest);
      case 'Tezos':
        return MessageModel()..data = BigInt.from(500);
      case 'Ripple':
        return await XrpApi().getGasPriceXrp(isTest);
      case 'Cosmos':
        return MessageModel()..data = BigInt.from(20000);
      case 'Filecoin':
        return await FilApi().getGasPrice(isTest: isTest);
      case 'Aptos':
        return await AptApi(isTest: isTest).getGasPrice();
      case 'Sui':
        return await SuiApi(isTest: isTest).getGasPriceSui();
      case 'Zilliqa':
        return await ZilApi(isTest: isTest).getMinimumGasPrice();
    }
    return null;
  }

  // ── 工具方法 ──────────────────────────────────────────────────────────────

  /// 将 API 错误码转换为本地化提示文本
  String errorMessage(int errorcode) {
    switch (errorcode) {
      case 404:
        return S.current.g_key_error_14;
      case 429:
        return S.current.g_key_error_24;
      case 500:
        return S.current.g_key_error_5;
      case 40001:
        return S.current.g_key_error_23; // 系统繁忙
      case 10001:
        return S.current.g_key_error_25;
      case 10002:
        return S.current.g_key_error_26;
      default:
        return S.current.g_key_error_3; // 未知错误
    }
  }
}
