part of 'wallet_action_provider.dart';

/// Token & chain management: build coin models, add/remove chains/tokens,
/// and coin list operations.
extension WalletActionProviderToken on WalletActionProvider {
  /// 从链配置中提取 token map（test 取 testnetContract，main 取 mainnets）。
  /// 仅当 tokens 非空时返回，否则返回空 Map。
  Map<String, dynamic> _extractTokens(Map<dynamic, dynamic> chainConfig) {
    final Map<dynamic, dynamic> raw;
    if (chainConfig['isTest'] == true) {
      raw =
          chainConfig['testnets'][0]['testnetContract']
              as Map<dynamic, dynamic>;
    } else {
      raw = chainConfig['mainnets'] as Map<dynamic, dynamic>;
    }
    if (raw.isEmpty) return {};
    return Map<String, dynamic>.from(raw);
  }

  //构建 币模型
  Future<void> buildCoinModel() async {
    if (_walletInfoLsit.isEmpty) return;
    final owner = walletDataOwnerUuid;
    if (owner != userUUID) {
      _coinModelsOriginIsCurrent = null;
      return;
    }
    final index = walletIndex;
    final wallet = walletInfo;
    final keys = walletMap.keys.toList();
    _coinModelsOriginIsCurrent = null;

    _coinModels = [];
    for (final key in keys) {
      final chain = walletMap[key];
      chain['showList'] ??= true;
      CoinModel cm = CoinModel.fromMap(chain['baseInfo']);
      cm.showList = chain['showList'];
      cm.isTest = chain['isTest'];
      // supportTest 存在链条目**顶层**（不在 baseInfo 里），fromMap 取不到会
      // 落回 CoinModel 默认 true——七测真机证实 ATOM 运行时因此错误显示为
      // 支持测试网。必须显式复制顶层值。
      cm.supportTest = chain['supportTest'] as bool? ?? cm.supportTest;
      cm.addrType = chain['addrType'];
      cm.custom = chain['baseInfo']['custom'] ?? false;
      cm.pathIndex = chain['pathIndex'] ?? 0;
      final tokens = _extractTokens(chain);
      if (tokens.isNotEmpty) cm.tokens = tokens;
      cm.privateKey = walletInfo.privateKey;
      _coinModels.add(cm);
    }
    _applyChainOrder();
    final models = _coinModels;
    bool current() =>
        userUUID == owner &&
        walletIndex == index &&
        hasAssetVisibilityWallet &&
        identical(walletInfo, wallet) &&
        models.length == _coinModels.length &&
        models.every(_coinModels.contains);
    refresh();
    if (!current()) return;
    await buildCoinModelInfo();
    if (!current()) return;
    _coinModelsOriginIsCurrent = current;
    globalTripInstance.selectUndoneTr();
  }

  /// 按 walletInfo.chainOrder 重排 _coinModels。
  /// chainOrder 为空时直接返回（维持 walletMap 键顺序）。
  /// 不在 chainOrder 中的链追加到末尾（兼容自动添加的新链）。
  void _applyChainOrder() {
    if (walletInfo.chainOrder.isEmpty) return;
    final ordered = <CoinModel>[];
    final remaining = List<CoinModel>.from(_coinModels);
    for (final coinType in walletInfo.chainOrder) {
      final idx = remaining.indexWhere((cm) => cm.config.coinType == coinType);
      if (idx != -1) {
        ordered.add(remaining.removeAt(idx));
      }
    }
    // 不在 chainOrder 中的新链追加到末尾
    ordered.addAll(remaining);
    _coinModels = ordered;
  }

  /// 拖拽重排链顺序并持久化。
  /// 重排链顺序。[newIndex] 按 `ReorderableListView.onReorderItem` 语义，即
  /// **已经**按"移除 [oldIndex] 之后"的下标给出，此处不再做 newIndex-- 补偿。
  void reorderChain(int oldIndex, int newIndex) {
    final item = _coinModels.removeAt(oldIndex);
    _coinModels.insert(newIndex, item);
    walletInfo.chainOrder = _coinModels
        .map((m) => m.config.coinType)
        .where((s) => s.isNotEmpty)
        .toList();
    buildCoinModelInfo();
    saveCoinSort();
  }

  /// 切换链的显示/隐藏状态。
  void toggleChainVisibility(CoinModel cm) {
    final coinType = cm.coin['coinType'] as String?;
    if (coinType == null) return;
    cm.showList = !cm.showList;
    // 同步到 walletMap
    if (walletMap.containsKey(coinType)) {
      walletMap[coinType]['showList'] = cm.showList;
    }
    buildCoinModelInfo();
    saveWalletInfo(walletInfo, walletIndex);
  }

  Future<void> buildCoinModelInfo() async {
    // Callers such as token refresh and chain visibility changes must retain
    // the user's selected network instead of silently rebuilding every chain.
    if (walletInfo.networkIndex != -1) {
      return buildCoinModelInfoWithCoin();
    }

    final revision = ++_coinListBuildRevision;
    coinList = [];
    _aggregatedCoins = [];
    int ethIndex = -1; // 记录 ETH 的位置，用于后续插入聚合代币

    for (int i = 0; i < _coinModels.length; i++) {
      CoinModel mm = _coinModels[i];
      await buildCoinWallet(mm, this);
      if (revision != _coinListBuildRevision || walletInfo.networkIndex != -1) {
        return;
      }
      applyCachedBalance(mm);
      if (mm.showList) {
        coinList.add(mm);

        // 记录 ETH 的位置
        if (mm.config.coinType == 'ETH' && ethIndex == -1) {
          ethIndex = coinList.length; // 记录插入位置（ETH 之后）
        }
      }
      for (final token in mm.tokens.values) {
        coinList.add(buildTokenCoinModel(mm, token));
      }
      refresh();
    }

    // 在所有代币添加完成后，插入聚合代币
    if (revision != _coinListBuildRevision || walletInfo.networkIndex != -1) {
      return;
    }
    await _insertAggregatedTokensAt(0); // 先插入，后面会排序
    if (revision != _coinListBuildRevision || walletInfo.networkIndex != -1) {
      return;
    }

    // 同步置顶状态并应用优先级排序
    _syncPinnedState();
    _applyPriorityOrder();
    _elevatePinnedToTop(); // 置顶优先于优先级链

    calculateBalanceWidthCoinModel();
    saveCoinSort();
    addCoinRefreshMap();
  }

  CoinModel buildTokenCoinModel(
    CoinModel mainChain,
    Map<String, dynamic> token,
  ) {
    CoinModel cm = CoinModel.fromMap(token);
    cm.parentChainMKey = mainChain.config.mKey;
    cm.mainCoinIcon = mainChain.config.icon;
    cm.privateKey = mainChain.privateKey;
    cm.pathIndex = mainChain.pathIndex;
    cm.isTest = mainChain.isTest;
    cm.addrType = mainChain.addrType;
    cm.custom = mainChain.custom;
    //ProviderUtil.walletActionProvider().getCoinPrice(cm);
    cm.address = mainChain.address;
    cm.addressType = mainChain.addressType;
    applyCachedBalance(cm);
    return cm;
  }

  //加载指定network的币
  Future<void> buildCoinModelInfoWithCoin() async {
    final selectedNetworkIndex = walletInfo.networkIndex;
    if (selectedNetworkIndex < 0 ||
        selectedNetworkIndex >= _coinModels.length) {
      // A removed/reordered chain can leave a stale persisted index behind.
      // Fall back to all networks instead of recursing through this method.
      walletInfo.networkIndex = -1;
      return buildCoinModelInfo();
    }

    final revision = ++_coinListBuildRevision;
    coinList = [];
    _aggregatedCoins = [];
    CoinModel mm = _coinModels[selectedNetworkIndex];
    await buildCoinWallet(mm, this);
    if (revision != _coinListBuildRevision ||
        walletInfo.networkIndex != selectedNetworkIndex) {
      return;
    }
    if (mm.showList) {
      applyCachedBalance(mm);
      coinList.add(mm);
    }
    for (final token in mm.tokens.values) {
      coinList.add(buildTokenCoinModel(mm, token));
    }
    _syncPinnedState();
    // 排序时保持优先级（如果有自定义排序，之后会覆盖）
    if (walletInfo.coinSort['assets'] == -1 &&
        walletInfo.coinSort['name'] == -1) {
      _applyPriorityOrder();
      _elevatePinnedToTop();
    } else {
      coinSortAssets(); // coinSortAssets 内部已调用 _elevatePinnedToTop
    }
    if (revision != _coinListBuildRevision ||
        walletInfo.networkIndex != selectedNetworkIndex) {
      return;
    }
    refresh();
    calculateBalanceWidthCoinModel();
    addCoinRefreshMap();
  }

  //保存币的排序缓存
  Future<void> saveCoinSort() async {
    saveWalletInfo(walletInfo, walletIndex);
  }

  void setNetworkIndex(int value) {
    if (walletInfo.networkIndex == value) return;
    walletInfo.networkIndex = value;
    if (walletInfo.networkIndex == -1) {
      buildCoinModelInfo();
    } else {
      buildCoinModelInfoWithCoin();
    }
    saveWalletInfo(walletInfo, walletIndex);
  }

  //重新加载当前钱包的 某个 coin
  Future<void> reBuildCoin(WalletInfo wInfo, String coinType) async {
    _walletInfoLsit[walletIndex] = wInfo;
    saveWalletInfo(walletInfo, walletIndex);
    final cIndex = _coinModels.indexWhere((e) => e.config.coinType == coinType);
    _coinModels[cIndex].coin = walletMap[coinType]['baseInfo'];
    _coinModels[cIndex].pathIndex = walletMap[coinType]['pathIndex'];
    _coinModels[cIndex].addrType = walletMap[coinType]['addrType'];
    _coinModels[cIndex].address = null;

    final clIndex = coinList.indexWhere(
      (e) => e.config.coinType == coinType && e.coin['isContract'] == false,
    );
    if (clIndex != -1) {
      coinList[clIndex] = _coinModels[cIndex];
      buildCoinWallet(coinList[clIndex], this);
      applyCachedBalance(coinList[clIndex]);
      if (coinList[clIndex].tokens.isNotEmpty) {
        for (final token in coinList[clIndex].tokens.values) {
          final tIndex = coinList.indexWhere(
            (e) =>
                e.config.coinType == coinType &&
                e.config.contract == token['contract'],
          );
          if (tIndex != -1) {
            coinList[tIndex] = buildTokenCoinModel(coinList[clIndex], token);
          }
        }
      }
    }
    //getBalance_main();
    addCoinRefreshMap();
    refresh();
  }

  //添加主链币
  Future<void> addWalletChain(Map<String, dynamic> chainMap) {
    final base = chainMap['baseInfo'];
    return LocalAnalytics.instance.measure(
      base is Map && base['custom'] == true
          ? ProductMetric.customNetwork
          : ProductMetric.tokenDiscovery,
      () => _addWalletChain(chainMap),
    );
  }

  Future<void> _addWalletChain(Map<String, dynamic> chainMap) async {
    final base = chainMap['baseInfo'] as Map<String, dynamic>;
    final mKey = base['mKey'];
    final chains = walletMap;
    final cMap = chains[mKey];
    if (cMap == null && base['custom'] == true) {
      final id = int.tryParse(
        '${base['chainId'] ?? chainMap['mainnetChainID']}',
      );
      if (id == null ||
          id <= 0 ||
          CustomEvmChain.chainIdExists(
            id,
            customChains: CustomEvmChain.customNetworks(chains),
          )) {
        throw StateError('Custom chain ID is invalid or already registered');
      }
    }
    if (cMap != null) {
      final index = _coinModels.indexWhere(
        (e) => e.config.coinType == chainMap['baseInfo']['coinType'],
      );
      final coin = _coinModels[index];
      coin.showList = true;
      if (!coinList.contains(coin)) coinList.add(coin);
      getCoinPrice(coin);
      applyCachedBalance(coin);
      cMap['showList'] = chainMap['showList'];
      walletMap[mKey] = cMap;
    } else {
      CoinModel cm = CoinModel.fromMap(chainMap['baseInfo']);
      cm.showList = chainMap['showList'];
      cm.isTest = chainMap['isTest'];
      cm.custom = chainMap['baseInfo']['custom'] ?? false;
      cm.addrType = chainMap['addrType'];
      cm.pathIndex = chainMap['pathIndex'] ?? 0;
      final tokens = _extractTokens(chainMap);
      if (tokens.isNotEmpty) cm.tokens = tokens;
      _coinModels.add(cm);
      coinList.add(cm);
      getCoinPrice(cm);
      applyCachedBalance(cm);
      walletMap[mKey] = chainMap;
    }
    refresh();
    await saveWalletInfo(walletInfo, walletIndex);
  }

  //将币从当前钱包中移除
  //mKey 币的 map key值
  void removeWalletChain(String mKey, String unit) {
    int tokenCount = walletMap[mKey]['mainnets'].length;
    if (tokenCount == 0) {
      walletMap.remove(mKey);
      for (int i = 0; i < _coinModels.length; i++) {
        CoinModel cm = _coinModels[i];
        if (cm.config.mKey == mKey) {
          _coinModels.removeAt(i);
          break;
        }
      }
    } else {
      walletMap[mKey]['showList'] = false;
    }
    for (int i = 0; i < coinList.length; i++) {
      CoinModel cm = coinList[i];
      if (cm.config.mKey == mKey) {
        coinList.removeAt(i);
        break;
      }
    }

    // 清理该链及其所有合约代币的置顶记录（避免残留 stale key）
    walletInfo.pinnedCoins.removeWhere(
      (key) => key == unit || key.startsWith('${unit}_'),
    );
    _lastSyncFingerprint = ''; // 使缓存失效，下次强制重同步

    saveWalletInfo(walletInfo, walletIndex);
    refresh();
  }

  /// Persist an approved token to the captured wallet and exact parent network.
  /// Existing manual import APIs retain their behavior. No signing is involved.
  Future<void> addConfirmedWalletToken({
    required CoinModel parent,
    required String contract,
    required String symbol,
    required int decimals,
    required void Function() validateRequest,
  }) => LocalAnalytics.instance.measure(
    ProductMetric.tokenDiscovery,
    () => _measuredAddConfirmedWalletToken(
      parent: parent,
      contract: contract,
      symbol: symbol,
      decimals: decimals,
      validateRequest: validateRequest,
    ),
  );

  Future<void> _measuredAddConfirmedWalletToken({
    required CoinModel parent,
    required String contract,
    required String symbol,
    required int decimals,
    required void Function() validateRequest,
  }) async {
    final owner = walletDataOwnerUuid;
    final index = walletIndex;
    final wallet = walletInfo;
    final chainKey = parent.config.mKey;
    final testnet = parent.isTest;
    final chainId = testnet ? parent.config.chainIdTest : parent.config.chainId;
    if (!RegExp(r'^0x[0-9a-fA-F]{40}$').hasMatch(contract) ||
        symbol.trim().isEmpty ||
        decimals < 0 ||
        decimals > 255 ||
        chainId <= 0) {
      throw ArgumentError('Invalid approved token');
    }
    void validate() {
      validateRequest();
      if (owner != userUUID ||
          owner != walletDataOwnerUuid ||
          !isWalletReady ||
          walletIndex != index ||
          !identical(walletInfo, wallet) ||
          !_coinModels.contains(parent) ||
          parent.isTest != testnet ||
          (testnet ? parent.config.chainIdTest : parent.config.chainId) !=
              chainId) {
        throw StateError('Asset owner or network changed');
      }
    }

    validate();
    final timestamp = wallet.timestamp;
    final walletUuid = wallet.walletUuid;
    final pendingWrite = (
      wallet: wallet,
      owner: owner,
      index: index,
      chainKey: chainKey,
      chainId: chainId,
      testnet: testnet,
      contract: contract,
    );
    _pendingConfirmedTokenWrites.add(pendingWrite);
    late final Map<String, dynamic> token;
    try {
      token = await SPUtil().updateWalletInfo<Map<String, dynamic>>((all) {
        validate();
        final wallets = (all[owner] as Map?)?['wallet'];
        if (wallets is! List || index < 0 || index >= wallets.length) {
          throw StateError('Asset owner is no longer stored');
        }
        final record = wallets[index] as Map;
        if (record['timestamp'] != timestamp || record['UUID'] != walletUuid) {
          throw StateError('Stored wallet identity changed');
        }
        final chain = (record['coinInfo'] as Map?)?[chainKey];
        if (chain is! Map ||
            chain['isTest'] != testnet ||
            resolveChainConfigIdOrNull(
                  Map<String, dynamic>.from(chain),
                  isTest: testnet,
                ) !=
                chainId) {
          throw StateError('Stored asset network changed');
        }
        final Map tokens;
        if (testnet) {
          final networks = chain['testnets'];
          if (networks is! List || networks.isEmpty || networks.first is! Map) {
            throw StateError('Missing stored test network');
          }
          tokens = networks.first['testnetContract'] as Map;
        } else {
          tokens = chain['mainnets'] as Map;
        }
        for (final existing in tokens.values) {
          if (existing is Map &&
              existing['contract']?.toString().toLowerCase() ==
                  contract.toLowerCase()) {
            return Map<String, dynamic>.from(existing);
          }
        }
        final added = Map<String, dynamic>.from(chain['baseInfo'] as Map)
          ..addAll({
            'contract': contract,
            'contract_test': testnet ? contract : '',
            'balance': '0',
            'balance_test': '0',
            'coinPrice': 0.0,
            'percentage': 0.0,
            'canEdit': true,
            'decimals_verified': true,
            'mKey': contract.toUpperCase(),
            'name': symbol,
            'miniName': symbol,
            'symbol': symbol,
            'unit': symbol,
            'decimals': decimals,
            'customer': true,
            'isContract': true,
            'icon': '',
          });
        tokens[contract.toUpperCase()] = added;
        return added;
      });
    } finally {
      _pendingConfirmedTokenWrites.remove(pendingWrite);
    }
    validate();
    final chain = walletMap[chainKey] as Map;
    final Map tokens = testnet
        ? chain['testnets'][0]['testnetContract'] as Map
        : chain['mainnets'] as Map;
    final present = tokens.values.any(
      (existing) =>
          existing is Map &&
          existing['contract']?.toString().toLowerCase() ==
              contract.toLowerCase(),
    );
    if (!present) tokens[token['mKey']] = token;
    parent.tokens = Map<String, dynamic>.from(tokens);
    final visible =
        wallet.networkIndex == -1 ||
        (wallet.networkIndex >= 0 &&
            wallet.networkIndex < _coinModels.length &&
            identical(_coinModels[wallet.networkIndex], parent));
    if (visible &&
        !coinList.any(
          (coin) =>
              coin.config.contract.toLowerCase() == contract.toLowerCase() &&
              (coin.isTest ? coin.config.chainIdTest : coin.config.chainId) ==
                  chainId,
        )) {
      final model = buildTokenCoinModel(parent, token);
      coinList.add(model);
      coinRefreshMap[index]?.add(model);
    }
    refresh();
  }

  //添加代币
  void addWalletChainToken(Map<String, dynamic> token) {
    String symbolStr = token['coinType'].toString().toUpperCase();
    final chain = walletMap[symbolStr];
    if (chain == null) {
      throw StateError('Missing parent chain configuration for $symbolStr');
    }
    final coinIndex = _coinModels.indexWhere(
      (e) => e.config.coinType == token['coinType'],
    );
    if (coinIndex == -1) {
      throw StateError('Missing parent coin model for $symbolStr');
    }

    Map<dynamic, dynamic> t;
    if (chain['isTest']) {
      t = chain['testnets'][0]['testnetContract'];
      if (t.isEmpty) {
        chain['testnets'][0]['testnetContract'] = {'${token['mKey']}': token};
      } else {
        Map<String, dynamic> tokens = chain['testnets'][0]['testnetContract'];
        final t = tokens[token['mKey']];
        if (t == null) {
          tokens[token['mKey']] = token;
        } else {
          return;
        }
      }
    } else {
      t = chain['mainnets'];
      if (t.isEmpty) {
        chain['mainnets'] = {'${token['mKey']}': token};
      } else {
        Map<String, dynamic> tokens = chain['mainnets'];
        final t = tokens[token['mKey']];
        if (t == null) {
          tokens[token['mKey']] = token;
        } else {
          return;
        }
      }
    }
    saveWalletInfo(walletInfo, walletIndex);

    CoinModel mm = _coinModels[coinIndex];
    CoinModel cm = CoinModel.fromMap(token);
    cm.pathIndex = mm.pathIndex;
    cm.isTest = mm.isTest;
    cm.addrType = mm.addrType;
    cm.address = mm.address;
    cm.addressType = mm.addressType;
    cm.mainCoinIcon = mm.config.icon;
    coinList.add(cm);
    refresh();
  }

  //将代币从当前钱包中移除
  void removeWalletChainToken(
    Map<String, dynamic> token, {
    String? symbol,
    String? miniName,
  }) {
    final symbolStr = (symbol ?? token['symbol']).toString().toUpperCase();
    Map<String, dynamic> tokens;
    if (walletMap[symbolStr]['isTest']) {
      tokens = walletMap[symbolStr]['testnets'][0]['testnetContract'];
    } else {
      tokens = walletMap[symbolStr]['mainnets'];
    }
    tokens.remove(token['contract'].toString().toUpperCase());

    // 清理该合约代币对应的置顶记录
    final tokenMiniName =
        (miniName ??
                token['miniName']?.toString() ??
                token['coin_name']?.toString() ??
                '')
            .toUpperCase();
    if (tokenMiniName.isNotEmpty) {
      walletInfo.pinnedCoins.remove('${symbolStr}_$tokenMiniName');
      _lastSyncFingerprint = ''; // 使缓存失效，下次强制重同步
    }

    saveWalletInfo(walletInfo, walletIndex);
    for (CoinModel cm in coinList) {
      if (cm.config.coinType == symbolStr) {
        if (cm.config.mKey == token['contract'].toString().toUpperCase()) {
          coinList.remove(cm);
          break;
        }
      }
    }
    refresh();
  }
}
