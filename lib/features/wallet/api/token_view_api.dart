import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/core/config/proxy_config.dart';
import 'package:n42_wallet/core/network/base_api.dart';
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
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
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

  TokenViewApi({UtxoHttpFetch? utxoFetch, SolApi? solApi})
    : _utxoRegistry = utxoFetch == null
          ? _sharedUtxoRegistry
          : UtxoProviderRegistry(fetch: utxoFetch),
      _utxoFetch = utxoFetch ?? defaultUtxoFetch,
      _solApi = solApi ?? SolApi() {
    url = AppConfig.getApiUrlOnline('tokenViewUri');
    header = {'content-type': 'application/json'};
  }

  Future<int?> getErc20Decimals(String contractAddress, String rpcUrl) {
    return EthAPI.getErc20Decimals(contractAddress, rpcUrl);
  }

  // ── 公共列表查询 ───────────────────────────────────────────────────────────

  /// 统一的 GET 请求模板：发起请求、校验状态码、提取数据
  Future<MessageModel> _request(
    String requestUrl, {
    int successCode = 200,
    dynamic Function(Map<String, dynamic> response)? extractData,
  }) async {
    try {
      final a = await BaseApi.requestEmptyH.get(
        requestUrl,
        params: {},
        header: ProxyConfig.mergeAuthHeaders(requestUrl, header),
      );
      final mm = MessageModel.error();
      if (a['code'] == successCode) {
        mm.error = false;
        mm.data = extractData != null ? extractData(a) : a['data'];
      } else {
        mm.data = errorMessage(a['code']);
      }
      return mm;
    } catch (e) {
      return MessageModel.error()..data = e.toString();
    }
  }

  /// 获取币列表（主链 + 代币）
  ///
  /// [chains] — 按主链全名过滤，如 "Solana,Bitcoin"
  /// [coins]  — 按代币 symbol 过滤，如 "eth,bnb"
  Future<MessageModel> getChainListAll({
    String chains = '',
    String coins = '',
  }) {
    final endpoint = Uri.parse(ProxyConfig.walletCatalog).replace(
      queryParameters: {
        if (chains.isNotEmpty) 'chains': chains,
        if (coins.isNotEmpty) 'coins': coins,
      },
    );
    return _request(endpoint.toString());
  }

  /// 获取某主链的所有代币列表
  Future<MessageModel> getTokenListFullname(String fullname) {
    final endpoint = Uri.parse(ProxyConfig.walletChainTokens)
        .replace(queryParameters: {'chains': fullname});
    return _request(
      endpoint.toString(),
      extractData: (a) {
        final List<dynamic> rData = a['data'];
        return rData.isEmpty ? [] : rData[0]['coins'];
      },
    );
  }

  /// 获取某笔交易的确认数
  Future<MessageModel> getTxConfirmation(String coinType, String txHash) {
    if (_usesIndependentUtxo(coinType)) {
      return _getIndependentUtxoConfirmations(coinType, txHash);
    }
    return _request(
      '${url}v1/vipapi/tx/confirmation?coin=${coinType.toLowerCase()}&tx_hash=$txHash',
      successCode: 1,
      extractData: (a) => a['data']['confirmation'],
    );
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
        if (isTest) return await BtcApi(test: isTest).getBalance(address);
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
