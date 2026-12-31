import 'package:n42_wallet/core/analytics/local_analytics.dart';

import 'dart:convert';

import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/mining/presentation/providers/mining_providers.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/transaction_providers.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';
import 'package:n42_wallet/core/utils/event_bus.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/core/security/secure_storage.dart';
import 'package:n42_wallet/core/providers/service_providers.dart';
import 'package:n42_wallet/core/di/provider_container.dart' show globalProviderContainer;
import 'package:n42_wallet/core/network/external_http.dart';
import 'package:n42_wallet/features/wallet/api/coin_wallet_ops.dart';
import 'package:n42_wallet/features/wallet/api/market_api.dart';
import 'package:n42_wallet/features/wallet/api/market_api_payload_utils.dart';
import 'package:n42_wallet/features/wallet/api/chain_data_api.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model_wallet_access.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/models/aggregated_token.dart';
import 'package:n42_wallet/features/wallet/models/aggregated_coin_model.dart';
import 'package:n42_wallet/features/wallet/provider/wallet_delete_utils.dart';
import 'package:n42_wallet/features/wallet/provider/watch_only_wallet_utils.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/utils/chain/chain_testnet_migration.dart';
import 'package:n42_wallet/features/wallet/utils/chain/custom_evm_chain.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:n42_wallet/core/utils/safe_change_notifier.dart';
import 'package:web3dart/web3dart.dart';
import 'package:n42_wallet/features/wallet/services/btc_path_compat.dart';
import 'package:n42_wallet/features/wallet/services/btc_address_discovery.dart';
import 'package:n42_wallet/core/network/request_url.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';

part 'wallet_action_provider_wallet.dart';
part 'wallet_action_provider_token.dart';
part 'wallet_action_provider_sort.dart';
part 'wallet_action_provider_market.dart';
part 'wallet_action_provider_aggregated.dart';

String? resolveBalanceRpcOverride(CoinModel coinModel) {
  // For EVM chains with a configured RPC, bypass the N42 API to avoid
  // 5xx errors for coin types it doesn't recognise (e.g. XDAI, PLUME).
  if (coinModel.config.blockchainType != 'Ethereum') return null;

  final coinType = coinModel.config.coinType;
  final canonical = chainUrlMap[coinType];

  final String? svc;
  if (canonical != null) {
    // 标准链：从 chainUrlMap 取规范 URL，避免存储数据因历史 bug 残留错误值
    final baseInfo = canonical['baseInfo'];
    svc = baseInfo is Map
        ? (coinModel.isTest ? baseInfo['service_test'] : baseInfo['service'])
              ?.toString()
              .trim()
        : null;
  } else {
    // 自定义链：从存储数据取
    svc =
        (coinModel.isTest
                ? coinModel.config.serviceTest
                : coinModel.config.service)
            .trim();
  }

  if (svc != null && svc.isNotEmpty) return svc;
  return null;
}

class WalletActionProvider extends ChangeNotifier
    with SafeChangeNotifierMixin
    implements ICoinModelWalletAccess {
  WalletActionProvider({
    MarketApi? marketApi,
    Future<dynamic> Function(String)? stablecoinPriceRequest,
    DateTime Function()? now,
    Future<void> Function(WalletInfo, int)? assetVisibilityWriter,
  }) : _marketApi = marketApi ?? MarketApi(),
       _stablecoinPriceRequest =
           stablecoinPriceRequest ?? _requestStablecoinPrices,
       _now = now ?? DateTime.now,
       _assetVisibilityWriter = assetVisibilityWriter;

  static Future<dynamic> _requestStablecoinPrices(String url) =>
      ExternalHttp.get(url);
  final MarketApi _marketApi;
  final Future<dynamic> Function(String) _stablecoinPriceRequest;
  final DateTime Function() _now;
  final List<
    ({
      WalletInfo wallet,
      String owner,
      int index,
      String chainKey,
      int chainId,
      bool testnet,
      String contract,
    })
  >
  _pendingConfirmedTokenWrites = [];

  final Future<void> Function(WalletInfo, int)? _assetVisibilityWriter;
  Future<void>? _priceRefreshInFlight;
  Future<void> _walletCreationTail = Future<void>.value();
  bool _priceRefreshFailed = false;
  bool get priceRefreshFailed => _priceRefreshFailed;
  bool _hasPartialPrices = false;
  bool get hasPartialPrices => _hasPartialPrices;
  Set<String> _marketRequestedSymbols = {};

  /// 公开的刷新方法，用于通知监听者数据已更新
  @override
  void refresh() {
    notifyListeners();
  }

  Map<int, List<CoinModel>> coinRefreshMap = {};

  // Each asynchronous list rebuild claims a revision. A slower rebuild for a
  // previously selected network must not replace the latest filtered list.
  int _coinListBuildRevision = 0;

  // ── 置顶同步缓存（避免无变化时重复遍历）────────────────────────────────────
  /// 上次 _syncPinnedState 时的 fingerprint；格式：pinnedHash|coinListLength
  String _lastSyncFingerprint = '';
  String get userUUID => AppGlobals.walletStorageUuid;

  String assetVisibilityKey(CoinModel coin) =>
      '${coin.config.coinType}:${coin.isTest}:${coin.coin['chainId']}:${coin.coin['contract'] ?? ''}'
          .toLowerCase();

  bool get hasAssetVisibilityWallet =>
      walletIndex >= 0 && walletIndex < walletInfoLsit.length;

  Map<String, dynamic> get assetVisibilityRecords =>
      hasAssetVisibilityWallet ? walletInfo.assetVisibility : const {};

  Map? assetVisibilityRecord(CoinModel coin) =>
      assetVisibilityRecords[assetVisibilityKey(coin)] is Map
      ? assetVisibilityRecords[assetVisibilityKey(coin)] as Map
      : null;

  String assetVisibilityState(CoinModel coin) =>
      assetVisibilityRecord(coin)?['state']?.toString() ?? 'visible';

  bool _assetVisibilitySaving = false;

  Future<bool> setAssetVisibility(CoinModel coin, String state) async {
    if (!{'visible', 'warning', 'hidden', 'quarantined'}.contains(state)) {
      throw ArgumentError.value(state);
    }
    return _saveAssetVisibility(
      assetVisibilityKey(coin),
      state == 'visible'
          ? null
          : {
              'state': state,
              'source': 'User choice',
              'updatedAt': DateTime.now().toUtc().toIso8601String(),
              'name': coin.config.miniName,
            },
    );
  }

  Future<bool> restoreAssetVisibility(String key) =>
      _saveAssetVisibility(key, null);

  Future<bool> _saveAssetVisibility(
    String key,
    Map<String, dynamic>? value,
  ) async {
    if (_assetVisibilitySaving || !hasAssetVisibilityWallet) return false;
    _assetVisibilitySaving = true;
    final owner = walletInfo;
    final previous = Map<String, dynamic>.from(owner.assetVisibility);
    if (value == null) {
      owner.assetVisibility.remove(key);
    } else {
      owner.assetVisibility[key] = value;
    }
    try {
      if (_assetVisibilityWriter != null) {
        await _assetVisibilityWriter(owner, walletIndex);
      } else {
        await saveWalletInfoOrThrow(owner, walletIndex);
      }
      notifyListeners();
      return true;
    } catch (_) {
      owner.assetVisibility = previous;
      notifyListeners();
      return false;
    } finally {
      _assetVisibilitySaving = false;
    }
  }

  late final ChainDataApi chainDataApi = ChainDataApi();
  Load _load = Load.finish; //当前状态
  Load get load => _load;
  Load loadBalance = Load.finish;
  bool buildwallet = false;
  String? _walletInitializationOwnerUuid;
  String? _walletInfoStorageOwnerUuid;
  bool _walletReinitializationQueued = false;
  bool _walletReinitializationShouldInitCoinInfo = false;
  //数字格式化实例
  final NumberFormat _oCcy = NumberFormat("#,##0.00", "en_US");

  //钱包列表
  List<WalletInfo> _walletInfoLsit = [];
  List<WalletInfo> get walletInfoLsit => _walletInfoLsit;
  @override
  List<WalletInfo> get walletInfoList => _walletInfoLsit;

  String get walletDataOwnerUuid =>
      _walletInitializationOwnerUuid ?? _walletInfoStorageOwnerUuid ?? userUUID;

  /// 现在读 [walletInfo] / [walletMap] 是否安全。
  ///
  /// [initWallet] 在第一个 await 之前就同步清空列表（让骨架屏接管），
  /// 期间 `walletIndex` 仍指向旧位置，此时读 [walletInfo] 会抛。任何**延迟执行**
  /// 的消费者（post-frame 回调、Timer、await 之后的续体）都必须在真正读取前用
  /// 本 getter 重新判一次，不能沿用调度时捕获的快照——调度与执行之间状态会变。
  bool get isWalletReady =>
      !buildwallet && walletIndex >= 0 && walletIndex < _walletInfoLsit.length;

  @override
  WalletInfo get walletInfo {
    if (walletIndex < 0 || walletIndex >= _walletInfoLsit.length) {
      throw StateError(
        'Invalid walletIndex ($walletIndex) for list of ${_walletInfoLsit.length} wallets. '
        'Ensure wallet is initialized before accessing walletInfo.',
      );
    }
    return _walletInfoLsit[walletIndex];
  }

  //获取用户设置的钱包名字
  String get walletName {
    if (_walletInfoLsit.isEmpty ||
        walletIndex < 0 ||
        walletIndex >= _walletInfoLsit.length) {
      return "";
    }
    return walletInfo.walletName ?? "";
  }

  int walletIndex = -1; //钱包索引
  Future<void> setWalletIndex(int index) async {
    if (index == walletIndex) return;
    // Reject stale selections before changing the active wallet or consent.
    if (index < 0 || index >= walletInfoLsit.length) {
      LocalAnalytics.instance.start(ProductMetric.walletSwitch)(
        ProductResult.rejected,
      );
      throw RangeError.index(index, walletInfoLsit);
    }
    LocalAnalytics.instance.reset();
    removeConRefreshMap(walletIndex);
    walletIndex = index;
    await saveWalletInfo(walletInfoLsit[walletIndex], walletIndex);

    await initWallet(shouldInitCoinInfo: true);
    notifyListeners();
  }

  int walletMiningIndex = -1; //钱包挖矿索引
  Future<void> setWalletMiningIndex(int index) async {
    if (index == walletMiningIndex) return;
    walletMiningIndex = index;
    await saveWalletInfo(walletInfoLsit[walletIndex], walletIndex);
  }

  Map<String, String>? _publicKeyAndPrivateKeyPair; //_walletInfoLsit所有钱包N的公钥私钥对
  Future<Map<String, String>> publicKeyAndPrivateKeyPair() async {
    if (_publicKeyAndPrivateKeyPair == null) {
      await getPublicKeyAndPrivateKeyPairN();
    }
    return _publicKeyAndPrivateKeyPair ?? {};
  }

  //当前钱包数据
  Map<String, dynamic> get walletMap {
    // 安全访问 coinInfo，如果为 null 返回空 Map
    if (walletInfo.coinInfo == null) {
      debugPrint(
        'WalletActionProvider: walletMap accessed but coinInfo is null',
      );
      return {};
    }
    return walletInfo.coinInfo!;
  }

  /// 安全地更新 walletMap 中的数据
  void _safeUpdateWalletMap(CoinModel coinModel) {
    final coinType = coinModel.config.coinType;
    if (coinType.isEmpty || walletMap.isEmpty) return;

    final chainData = walletMap[coinType];
    if (chainData == null) return;

    try {
      if (coinModel.coin['isContract'] == false) {
        if (chainData['baseInfo'] != null) {
          walletMap[coinType]['baseInfo'] = coinModel.coin;
        }
      } else {
        if (coinModel.isTest) {
          final testnets = chainData['testnets'];
          if (testnets != null &&
              testnets.isNotEmpty &&
              testnets[0]['testnetContract'] != null) {
            walletMap[coinType]['testnets'][0]['testnetContract'][coinModel
                    .config
                    .mKey] =
                coinModel.coin;
          }
        } else {
          final mainnets = chainData['mainnets'];
          if (mainnets != null) {
            walletMap[coinType]['mainnets'][coinModel.config.mKey] =
                coinModel.coin;
          }
        }
      }
    } catch (e) {
      debugPrint(
        'WalletActionProvider: Error updating walletMap for ${coinModel.config.miniName}: $e',
      );
    }
  }

  /// 深拷贝链配置，确保所有嵌套对象都被正确复制
  Map<String, dynamic> _deepCopyChainConfig(Map<String, dynamic> config) =>
      _deepCopyMap(config);

  /// 深拷贝 Map
  Map<String, dynamic> _deepCopyMap(Map map) {
    final copy = <String, dynamic>{};
    for (final key in map.keys) {
      final value = map[key];
      if (value is Map) {
        copy[key.toString()] = _deepCopyMap(value);
      } else if (value is List) {
        copy[key.toString()] = _deepCopyList(value);
      } else {
        copy[key.toString()] = value;
      }
    }
    return copy;
  }

  /// 深拷贝 List
  List<dynamic> _deepCopyList(List list) {
    return list.map((item) {
      if (item is Map) {
        return _deepCopyMap(item);
      } else if (item is List) {
        return _deepCopyList(item);
      } else {
        return item;
      }
    }).toList();
  }

  bool Function()? _coinModelsOriginIsCurrent;

  bool get hasCurrentCoinModels =>
      !isDisposed && !buildwallet && _coinModelsOriginIsCurrent?.call() == true;

  /// Capture only a completed model build belonging to the selected wallet.
  ({List<CoinModel> models, bool Function() isCurrent})
  captureSigningCoinModels() {
    final origin = _coinModelsOriginIsCurrent;
    bool current() =>
        !isDisposed &&
        !buildwallet &&
        identical(_coinModelsOriginIsCurrent, origin) &&
        origin?.call() == true;
    if (!current())
      throw StateError('Wallet coin models are not ready for signing');
    return (
      models: List<CoinModel>.unmodifiable(_coinModels),
      isCurrent: current,
    );
  }

  List<CoinModel> _coinModels = [];
  List<CoinModel> get coinModels => _coinModels;
  //首页 显示的币列表（包含 CoinModel 和 AggregatedCoinModel）
  List<CoinModel> coinList = [];
  //钱包所有币种余额
  //可用余额，美刀
  double _balanceTotal = 0.0;
  double get balanceTotal => _balanceTotal;
  void setBalanceTotal(double price) {
    _balanceTotal = price;
    notifyListeners();
  }

  //获取外国余额，美刀形式
  String getBalanceTotal() {
    return _oCcy.format(_balanceTotal);
  }

  //市场上 币的信息，价格、涨跌幅、名称、名称缩写、icon地址
  List<dynamic> _coinMarketInfo = [];
  //币的地址 集合
  final Map<String, dynamic> _addrsss = {};
  Map<String, dynamic> get address => _addrsss;
  //根据 key 获取 币的地址
  dynamic getAddress(String coinKey, {String addrType = 'legacy'}) {
    Map<Object?, Object?>? addrs = _addrsss[coinKey];
    return addrs?[addrType];
  }

  Future<dynamic> getMainWalletAddressAsync(
    String coinKey, {
    String addrType = 'legacy',
  }) async {
    int index = walletInfoLsit.indexWhere((e) => e.mainWallet == true);
    if (index == -1) return "";
    if (walletInfoLsit[index].coinInfo == null) return "";
    Map<String, dynamic>? nCoinInfo = walletInfoLsit[index].coinInfo![coinKey];
    if (nCoinInfo == null) return "";
    Map<String, dynamic> pathMap = nCoinInfo['baseInfo']['path'];
    Map<Object?, Object?> rm = await Trustdart().generateAddress(
      coinKey,
      getPathWithIndex(pathMap[addrType], nCoinInfo['pathIndex']),
      addrType,
      mnemonic: walletInfoLsit[index].mnemonic ?? "",
      pk: walletInfoLsit[index].privateKey ?? "",
    );
    return rm[addrType];
  }

  //输入的是小写的coinKey
  CoinModel? getAddressCoinKeyLowerCase(String coinKey, String contract) {
    CoinModel? returnCM;
    if (contract == "") {
      for (CoinModel cm in _coinModels) {
        String cmCoinType = cm.config.coinType.toLowerCase();
        if (cmCoinType == coinKey) {
          returnCM = cm;
          break;
        }
      }
    } else {
      contract = contract.toLowerCase();
      // 安全访问 walletMap
      final chainData = walletMap[coinKey.toUpperCase()];
      if (chainData != null && chainData['mainnets'] != null) {
        Map<String, dynamic> mainnets = chainData['mainnets'];
        if (mainnets.isNotEmpty) {
          List<String> mKeys = mainnets.keys.toList();
          for (String key in mKeys) {
            Map<String, dynamic> coin = mainnets[key];
            if (contract.toLowerCase() ==
                coin['contract'].toString().toLowerCase()) {
              returnCM = CoinModel.fromMap(mainnets[key]);
              break;
            }
          }
        }
      }
    }
    return returnCM;
  }

  //添加币到 集合中
  @override
  void setAddress(String key, Map<String, dynamic> value) {
    _addrsss[key] = value;
  }

  //返回 coinType 的主链 coinmodel
  CoinModel? getCoinModelWithCoinType(String coinType) {
    final index = _coinModels.indexWhere((e) => e.config.coinType == coinType);
    return index != -1 ? _coinModels[index] : null;
  }

  //返回对应symbol 的coinmodel 列表（每个 symbol 只取第一个匹配）
  List<CoinModel> getCoinModelWithSymbols({
    String symbols = "ETH,BNB,TRX,OKT",
  }) {
    final symbolList = symbols.split(",");
    return [for (final symbol in symbolList) ?getCoinModelWithCoinType(symbol)];
  }

  /// 聚合代币列表 (USDT, USDC)
  List<AggregatedCoinModel> _aggregatedCoins = [];
  List<AggregatedCoinModel> get aggregatedCoins => _aggregatedCoins;

  /// 当前已置顶代币数量（O(1)，可安全在 build 中访问）。
  int get pinnedCoinCount => walletInfo.pinnedCoins.length;

  // ── 稳定币价格相关字段 ──────────────────────────────────────────────────

  /// 稳定币价格缓存（从 CoinGecko 获取）
  Map<String, Map<String, double>> _stablecoinPrices = {};

  /// 稳定币价格缓存时间戳
  DateTime? _stablecoinPricesFetchTime;

  /// 稳定币价格缓存有效期（5分钟）
  static const Duration _stablecoinCacheDuration = Duration(minutes: 5);

  // ---------------------------------------------------------------------------
  // USD → CNY 汇率（动态，从 CoinGecko 稳定币 CNY 报价推导）
  // ---------------------------------------------------------------------------

  /// 当前 USD→CNY 参考汇率，备用值 7.3
  double _usdToCnyRate = 7.3;
  double get usdToCnyRate => _usdToCnyRate;

  // ---------------------------------------------------------------------------
  // 市场价格最后成功更新时间（用于 UI "更新于 X 分钟前" 展示）
  // ---------------------------------------------------------------------------

  DateTime? _priceLastUpdated;
  DateTime? get priceLastUpdated => _priceLastUpdated;

  // ---------------------------------------------------------------------------
  // 市场数据防重复请求：普通行情请求共享 5 分钟缓存，手动刷新可强制更新
  // ---------------------------------------------------------------------------

  DateTime? _coinMarketInfoFetchTime;
  static const Duration _marketInfoMinInterval = Duration(minutes: 5);

  /// 稳定币 symbol 到 CoinGecko ID 的映射
  static const Map<String, String> _stablecoinGeckoIds = {
    'usdt': 'tether',
    'usdc': 'usd-coin',
    'dai': 'dai',
    'busd': 'binance-usd',
    'tusd': 'true-usd',
    'usdp': 'paxos-standard',
    'gusd': 'gemini-dollar',
    'frax': 'frax',
  };

  /// 稳定币列表
  static const Set<String> _stablecoins = {
    'usdt',
    'usdc',
    'dai',
    'busd',
    'tusd',
    'usdp',
    'gusd',
    'frax',
  };

  //计算余额
  @override
  void calculateBalanceWidthCoinModel() {
    double tBalance = 0.0;
    for (int i = 0; i < coinList.length; i++) {
      tBalance += coinList[i].value;
    }
    setBalanceTotal(tBalance);
  }

  // Bind each response to the wallet and network that started the request.
  bool Function() _captureBalanceContext(CoinModel coinModel) {
    final owner = userUUID;
    final index = walletIndex;
    final selected = index >= 0 && index < walletInfoLsit.length
        ? walletInfoLsit[index]
        : null;
    final address = coinModel.address;
    final testnet = coinModel.isTest;
    final data = coinModel.coin;
    final rpc = resolveBalanceRpcOverride(coinModel);
    final asset = (
      coinModel.config.coinType,
      coinModel.config.mKey,
      coinModel.config.chainId,
      coinModel.config.chainIdTest,
      coinModel.config.contract,
      coinModel.config.contractTest,
    );
    return () =>
        !isDisposed &&
        userUUID == owner &&
        walletIndex == index &&
        identical(
          selected,
          index >= 0 && index < walletInfoLsit.length
              ? walletInfoLsit[index]
              : null,
        ) &&
        identical(data, coinModel.coin) &&
        coinModel.address == address &&
        coinModel.isTest == testnet &&
        (
              coinModel.config.coinType,
              coinModel.config.mKey,
              coinModel.config.chainId,
              coinModel.config.chainIdTest,
              coinModel.config.contract,
              coinModel.config.contractTest,
            ) ==
            asset &&
        resolveBalanceRpcOverride(coinModel) == rpc;
  }

  @override
  Future<bool> getBalanceWithCoinModel(CoinModel coinModel) async {
    final contextIsCurrent = _captureBalanceContext(coinModel);
    if (coinModel.address == null) {
      debugPrint(
        'WalletActionProvider: Skipping balance fetch for ${coinModel.config.miniName} - address is null',
      );
      coinModel.loadError = true;
      return true;
    }

    // ALGO tokens have a separate fetch path; exit early before address/contract resolution.
    if (coinModel.config.isContract &&
        coinModel.config.coinType == CoinType.ALGO.name) {
      return await getBalanceTokenAlgoWithCoinModel(coinModel);
    }

    String address = coinModel.address.toString();
    if (coinModel.config.coinType == CoinType.BCH.name) {
      address = getAddress(coinModel.config.coinType, addrType: 'legacy');
    }

    final String contract = coinModel.config.isContract
        ? (coinModel.isTest
              ? coinModel.config.contractTest
              : coinModel.config.contract)
        : '';
    final rpcOverride = resolveBalanceRpcOverride(coinModel);

    if (requiresEvmTokenMetadataVerification(coinModel)) {
      if (contract.isEmpty || rpcOverride == null) {
        coinModel.loadError = true;
        return true;
      }
      final decimals = await chainDataApi.getErc20Decimals(
        contract,
        rpcOverride,
      );
      if (!contextIsCurrent()) return true;
      if (decimals == null) {
        coinModel.loadError = true;
        return true;
      }
      coinModel.coin['decimals'] = decimals;
      coinModel.coin['decimals_verified'] = true;
      _safeUpdateWalletMap(coinModel);
    }

    final MessageModel mm =
        await chainDataApi.getBalance(
          coinModel.config.blockchainType,
          coinModel.config.coinType,
          address,
          contract: contract,
          isTest: coinModel.isTest,
          rpc: rpcOverride,
        ) ??
        MessageModel.error();

    if (!contextIsCurrent()) return true;
    _applyMarketPrice(coinModel);

    if (mm.error) {
      debugPrint(
        'WalletActionProvider: Balance fetch failed for ${coinModel.config.miniName}, using cached balance',
      );
      _safeUpdateWalletMap(coinModel);
      applyCachedBalance(coinModel);
      coinModel.loadError = true;
      return true;
    }

    final BigInt balance;
    final String coinType = coinModel.config.coinType;
    if (coinType == CoinType.ALGO.name) {
      balance = mm.data['balance'] as BigInt;
      coinModel.other = AlgoModel.fromMinBalance(mm.data['minBalance']);
    } else if (coinType == CoinType.XRP.name) {
      balance = mm.data['balance'] as BigInt;
      coinModel.other = XrpModel(
        mm.data['sequence'],
        mm.data['account'],
        mm.data['ownerCount'],
      );
    } else {
      balance = mm.data as BigInt;
    }

    final balanceKey = coinModel.isTest ? 'balance_test' : 'balance';
    coinModel.coin[balanceKey] = balance.toString();
    _safeUpdateWalletMap(coinModel);
    applyCachedBalance(coinModel);
    if (!hasValidContractTokenDecimals(coinModel)) {
      return true;
    }
    coinModel.loadError = false;
    return false;
  }

  /// 从市场数据更新 coinModel 的价格信息
  void _applyMarketPrice(CoinModel coinModel) {
    final coinInfo = getCoinPriceWithUnit(coinModel.config.unit);
    if (coinInfo == null) return;
    coinModel.coin['percentage'] = coinInfo['percentage'];
    coinModel.coin['coinPrice'] = coinModel.isTest
        ? 0.0
        : coinInfo['coinPrice'];
    // Market quotes may omit the image (stablecoins) or carry a dead URL.
    // Never overwrite a working chain-config icon with a null/broken value.
    final marketIcon = coinInfo['icon'];
    if (marketIcon is String && marketIcon.isNotEmpty) {
      coinModel.coin['icon'] = marketIcon;
    }
  }
}
