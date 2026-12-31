part of 'wallet_action_provider.dart';

/// Wallet CRUD operations: create, import, delete, save, find, backup, key management.
extension WalletActionProviderWallet on WalletActionProvider {
  void _clearWalletListForOwner(String ownerUuid) {
    LocalAnalytics.instance.reset();
    _walletInfoStorageOwnerUuid = ownerUuid;
    for (final wallet in _walletInfoLsit) {
      wallet.clearSensitiveData();
    }
    _walletInfoLsit = [];
    _publicKeyAndPrivateKeyPair?.clear();
    _publicKeyAndPrivateKeyPair = null;
    coinRefreshMap.clear();
    _lastSyncFingerprint = '';
    _coinListBuildRevision++;
    walletIndex = 0;
    walletMiningIndex = 0;
  }

  String _secureWalletId(WalletInfo wallet, int index, String ownerUuid) {
    final walletId = wallet.timestamp?.trim();
    return '${ownerUuid}_${walletId?.isNotEmpty == true ? walletId : index}';
  }

  /// 从 JSON 列表解析钱包，填充 _walletInfoLsit 并设置 index。
  void _loadWalletList(Map<String, dynamic> source, String ownerUuid) {
    if (_walletInfoStorageOwnerUuid != ownerUuid) {
      LocalAnalytics.instance.reset();
    }
    _walletInfoStorageOwnerUuid = ownerUuid;
    _walletInfoLsit = (source['wallet'] as List<dynamic>? ?? [])
        .map((e) => WalletInfo.fromJson(e))
        .where(
          (wallet) =>
              wallet.walletUuid == null ||
              wallet.walletUuid!.isEmpty ||
              wallet.walletUuid == ownerUuid,
        )
        .toList();
    if (_walletInfoLsit.isEmpty) {
      walletIndex = 0;
      walletMiningIndex = 0;
      return;
    }
    final maxIndex = _walletInfoLsit.length - 1;
    walletIndex = (source['index'] as int? ?? 0).clamp(0, maxIndex);
    final miningIndex = source['miningIndex'] as int?;
    walletMiningIndex = miningIndex == null || miningIndex < 0
        ? walletIndex
        : miningIndex.clamp(0, maxIndex);
  }

  //读取钱包信息
  Future<void> getWalletInfo() async {
    final storageUuid = _walletInitializationOwnerUuid ?? userUUID;
    Map<String, dynamic>? walletAll = await SPUtil().getWalletInfo();
    if (storageUuid != userUUID) return;

    if (walletAll == null) {
      _clearWalletListForOwner(storageUuid);
      await createWallet();
    } else {
      final walletUser = walletAll[storageUuid];
      if (walletUser != null) {
        final storedWallets = walletUser['wallet'] as List<dynamic>? ?? [];
        _loadWalletList(walletUser, storageUuid);
        if (_walletInfoLsit.isEmpty && storedWallets.isNotEmpty) {
          // A prior app version could persist another account's in-memory list
          // under this account. Discard entries carrying a different owner ID.
          final cleanWalletUser = Map<String, dynamic>.from(walletUser)
            ..['wallet'] = <dynamic>[];
          walletAll[storageUuid] = cleanWalletUser;
          await SPUtil().setWalletInfo(walletAll);
          _clearWalletListForOwner(storageUuid);
          await createWallet();
        } else {
          await _restoreMnemonics(storageUuid);
        }
      } else {
        // Authenticated accounts must only load wallets stored under their own
        // UUID. Copying the anonymous wallet here leaks one account's assets
        // into the next account registered on the same device.
        _clearWalletListForOwner(storageUuid);
        await createWallet();
      }
    }
    if (storageUuid != userUUID) return;
    _load = Load.finish;
    refresh();
  }

  /// 从 SecureStorage 恢复被 WalletDataMigration 清除的 mnemonic
  Future<void> _restoreMnemonics(String ownerUuid) async {
    final secureStorage = SecureStorage();
    for (int i = 0; i < _walletInfoLsit.length; i++) {
      if (ownerUuid != userUUID) return;
      final wallet = _walletInfoLsit[i];
      if (wallet.hasMnemonic) continue;
      final walletId = _secureWalletId(wallet, i, ownerUuid);
      var mnemonic = await secureStorage.getMnemonic(walletId);
      // Migrate pre-isolation keys lazily after verifying the wallet itself is
      // present in this account's stored wallet list.
      if (mnemonic == null &&
          wallet.walletUuid == ownerUuid &&
          wallet.timestamp?.isNotEmpty == true) {
        mnemonic = await secureStorage.getMnemonic(wallet.timestamp!);
        if (mnemonic != null && ownerUuid == userUUID) {
          await secureStorage.saveMnemonic(
            walletId: walletId,
            mnemonic: mnemonic,
          );
        }
      }
      if (ownerUuid != userUUID) return;
      if (mnemonic != null && mnemonic.isNotEmpty) {
        wallet.mnemonic = mnemonic;
        if (kDebugMode) {
          debugPrint(
            'WalletActionProvider: Restored mnemonic for wallet index $i',
          );
        }
      }
    }
  }

  Future<void> initWallet({bool shouldInitCoinInfo = false}) async {
    if (buildwallet == true) {
      if (_walletInitializationOwnerUuid != null &&
          _walletInitializationOwnerUuid != userUUID) {
        _walletReinitializationQueued = true;
        _walletReinitializationShouldInitCoinInfo |= shouldInitCoinInfo;
        _clearWalletListForOwner(userUUID);
        coinList = [];
        _coinModels = [];
        _aggregatedCoins = [];
        refresh();
      }
      return;
    }
    buildwallet = true;
    _walletInitializationOwnerUuid = userUUID;
    if (_walletInfoStorageOwnerUuid != _walletInitializationOwnerUuid) {
      _clearWalletListForOwner(_walletInitializationOwnerUuid!);
    }
    // 入口先清空是为了让骨架屏接管；但构建中途抛错的话不能让用户的资产列表
    // 停在空白——失败时整体回滚到进入前的数据。
    final prevCoinList = coinList;
    final prevCoinModels = _coinModels;
    final prevCoinModelsOrigin = _coinModelsOriginIsCurrent;
    final prevAggregatedCoins = _aggregatedCoins;
    coinList = [];
    _coinModels = [];
    _aggregatedCoins = [];
    refresh();
    try {
      await getWalletInfo();
      if (_walletInitializationOwnerUuid != userUUID) return;
      await _syncNewChains();
      if (_walletInitializationOwnerUuid != userUUID) return;
      await buildCoinModel();
    } catch (_) {
      if (!_walletReinitializationQueued) {
        coinList = prevCoinList;
        _coinModels = prevCoinModels;
        _coinModelsOriginIsCurrent = prevCoinModelsOrigin;
        _aggregatedCoins = prevAggregatedCoins;
        rethrow;
      }
    } finally {
      buildwallet = false;
      _walletInitializationOwnerUuid = null;
      if (!_walletReinitializationQueued) refresh();
    }
    if (_walletReinitializationQueued) {
      final shouldInitAgain = _walletReinitializationShouldInitCoinInfo;
      _walletReinitializationQueued = false;
      _walletReinitializationShouldInitCoinInfo = false;
      _clearWalletListForOwner(userUUID);
      coinList = [];
      _coinModels = [];
      _aggregatedCoins = [];
      await initWallet(shouldInitCoinInfo: shouldInitAgain);
      return;
    }
    if (shouldInitCoinInfo) {
      eventBus.fire(
        EventPublic(
          EventPublicType.selectWallet,
          intValue: walletIndex,
          stringValue: "wallet",
        ),
      );
      initCoinInfo();
    }
    await refreshWalletListNotifier();
  }

  // 2026-08-15 清理：删除 _mergeCustomChains——它读取 SharedPreferences 的
  // `custom_evm_chains` 表，而唯一写入方 AddCustomChainPage 自引入起（9713293d，
  // 2026-04）从未有过任何导航调用方，该表在所有历史版本中恒为空。真正可达的
  // 加链路径是 add_token/wallet_chain_add.dart（addWalletChain 直接持久化进
  // 钱包 coinInfo），不经过这张表。死系统三文件已一并删除。

  /// 同步新链到现有钱包
  /// 检查 chainUrlMap 中是否有新链不在当前钱包中，如果有则自动添加。
  /// 同时修复存储数据中错误的 service/service_test URL（如历史 bug 写入的 N42 RPC）。
  Future<void> _syncNewChains() async {
    if (_walletInfoLsit.isEmpty) return;

    bool hasChanges = false;

    // 遍历所有钱包
    for (int walletIdx = 0; walletIdx < _walletInfoLsit.length; walletIdx++) {
      final wallet = _walletInfoLsit[walletIdx];

      if (normalizeWatchOnlyWallet(wallet, supportedChains: chainUrlMap)) {
        hasChanges = true;
      }
      if (wallet.watchOnly) {
        continue;
      }
      if (wallet.coinInfo == null) continue;

      // 检查 chainUrlMap 中的每条链
      for (final chainKey in chainUrlMap.keys) {
        final chainConfig = chainUrlMap[chainKey];
        if (chainConfig == null) continue;

        final existing = wallet.coinInfo![chainKey];
        if (kUnsupportedChains.contains(chainKey) &&
            existing is Map &&
            existing['showList'] != false) {
          existing['showList'] = false;
          hasChanges = true;
          continue;
        }

        if (!wallet.coinInfo!.containsKey(chainKey)) {
          // 新链：添加到钱包
          if (chainConfig['showList'] == true) {
            wallet.coinInfo![chainKey] = _deepCopyChainConfig(chainConfig);
            hasChanges = true;
            if (kDebugMode) {
              debugPrint(
                'WalletActionProvider: Added new chain $chainKey to wallet ${wallet.walletName}',
              );
            }
          }
        } else {
          // 已有链：同步 service/service_test URL（修复历史 bug 写入的错误 RPC）
          final canonicalBase = chainConfig['baseInfo'];
          if (canonicalBase is! Map) continue;
          final storedChain = wallet.coinInfo![chainKey];
          if (storedChain is! Map) continue;
          final storedBase = storedChain['baseInfo'];
          if (storedBase is! Map) continue;

          bool changed = false;
          // 早期版本曾把已保存的 S 链 baseInfo 按 ETH 回退，导致 Sonic 资产
          // 显示为 ETH，并把余额、转账和交易记录请求发到以太坊。链 key 已明确
          // 是 S，因此以规范 Sonic 元数据修复身份字段；余额缓存保留，稍后会按
          // Sonic RPC 刷新。
          if (chainKey == CoinType.S.name &&
              (storedBase['coinType'] != CoinType.S.name ||
                  storedBase['name'] != canonicalBase['name'])) {
            const sonicIdentityKeys = <String>{
              'blockchainType',
              'coinType',
              'icon',
              'name',
              'miniName',
              'unit',
              'decimals',
              'mKey',
              'path',
              'chainId',
              'chainId_test',
              'contract',
              'contract_test',
              'canEdit',
              'rules',
            };
            for (final key in sonicIdentityKeys) {
              if (canonicalBase.containsKey(key) &&
                  storedBase[key] != canonicalBase[key]) {
                storedBase[key] = _deepCopyValue(canonicalBase[key]);
                changed = true;
              }
            }
            for (final key in const <String>[
              'mainnetChainID',
              'testnetChainID',
            ]) {
              if (chainConfig.containsKey(key) &&
                  storedChain[key] != chainConfig[key]) {
                storedChain[key] = chainConfig[key];
                changed = true;
              }
            }
          }
          if (syncChainTestnetFlags(storedChain, chainConfig)) {
            changed = true;
          }
          final canonicalService = canonicalBase['service'];
          final canonicalServiceTest = canonicalBase['service_test'];
          if (canonicalService != null &&
              storedBase['service'] != canonicalService) {
            storedBase['service'] = canonicalService;
            changed = true;
          }
          if (canonicalServiceTest != null &&
              storedBase['service_test'] != canonicalServiceTest) {
            storedBase['service_test'] = canonicalServiceTest;
            changed = true;
          }
          // Chain IDs of built-in chains follow the registry: a corrected ID
          // (e.g. Monad mainnet 41454 → 143) must reach existing wallets, or
          // EvmSender keeps signing for a chain ID the RPC rejects.
          if (storedBase['custom'] != true) {
            for (final key in const ['chainId', 'chainId_test']) {
              final canonical = canonicalBase[key];
              if (canonical != null && storedBase[key] != canonical) {
                storedBase[key] = canonical;
                changed = true;
              }
            }
            for (final key in const ['mainnetChainID', 'testnetChainID']) {
              final canonical = chainConfig[key];
              if (canonical != null && storedChain[key] != canonical) {
                storedChain[key] = canonical;
                changed = true;
              }
            }
          }

          // 链注册表新增的官方代币也要同步到已有钱包。过去只新增整条链，
          // 导致已创建钱包永远看不到后来接入的官方 ERC-20（如 N42 上的
          // S Coin），而新创建的钱包却正常，造成版本间资产展示不一致。
          final canonicalTokens = chainConfig['mainnets'];
          final storedTokens = storedChain['mainnets'];
          if (canonicalTokens is Map && storedTokens is Map) {
            for (final entry in canonicalTokens.entries) {
              final canonicalToken = entry.value;
              final canonicalContract = canonicalToken is Map
                  ? canonicalToken['contract']?.toString().toLowerCase()
                  : null;
              final alreadyAdded =
                  storedTokens.containsKey(entry.key) ||
                  (canonicalContract != null &&
                      storedTokens.values.any((token) {
                        return token is Map &&
                            token['contract']?.toString().toLowerCase() ==
                                canonicalContract;
                      }));
              if (!alreadyAdded) {
                storedTokens[entry.key] = _deepCopyValue(entry.value);
                changed = true;
              }
            }
          }
          if (changed) hasChanges = true;
        }
      }
    }

    // 如果有变更，保存钱包信息
    if (hasChanges) {
      for (int i = 0; i < _walletInfoLsit.length; i++) {
        await saveWalletInfo(_walletInfoLsit[i], i);
      }
      if (kDebugMode) {
        debugPrint(
          'WalletActionProvider: Synced chains and service URLs to all wallets',
        );
      }
    }
  }

  dynamic _deepCopyValue(dynamic value) {
    if (value is Map) return _deepCopyMap(value);
    if (value is List) return _deepCopyList(value);
    return value;
  }

  //创建钱包
  Future<void> createWallet() async {
    final ownerUuid = _walletInitializationOwnerUuid ?? userUUID;
    WalletInfo wInfo = WalletInfo(
      walletName: "",
      password: "",
      walletUuid: ownerUuid,
    );
    wInfo.mnemonic = await Trustdart().generateMnemonic();
    if (ownerUuid != userUUID) return;
    if (wInfo.mnemonic?.trim().isEmpty != false) {
      throw StateError('Wallet mnemonic generation failed');
    }
    wInfo.walletName = "Account${walletInfoLsit.length + 1}";
    wInfo.coinInfo = chainUrlMap;
    wInfo.mainWallet = true;
    wInfo.timestamp = "${DateTime.now().millisecondsSinceEpoch}";
    await addWalletInfo(wInfo);
  }

  /// An imported mnemonic whose BTC history is on this app's former native
  /// SegWit path (m/84'/1') keeps that path, so restoring a wallet never
  /// hides its existing balance. See [BtcPathCompat].
  Future<void> _keepLegacyBtcPathIfUsed(WalletInfo info) async {
    final btc = info.coinInfo?[CoinType.BTC.name];
    final base = btc is Map ? btc['baseInfo'] : null;
    final paths = base is Map ? base['path'] : null;
    if (paths is! Map || paths['segwit'] != BtcPathCompat.standardSegwitPath) {
      return;
    }
    final api = RequestUrl().getUrl2(CoinType.BTC.name, 'api', isTest: false);
    final path = await BtcPathCompat.pathForImport(
      deriveAddress: (p) async =>
          (await Trustdart().generateAddress(
                CoinType.BTC.name,
                p,
                'segwit',
                mnemonic: info.mnemonic ?? '',
                logFailure: false,
              ))['segwit']
              as String?,
      lookup: (a) => BtcAddressDiscovery.esploraActivity(
        api,
        a,
      ).timeout(const Duration(seconds: 8), onTimeout: () => null),
    );
    if (path == BtcPathCompat.standardSegwitPath) return;
    // coinInfo may be the shared chainUrlMap itself: copy before editing.
    final coinInfo = _deepCopyMap(info.coinInfo!);
    ((coinInfo[CoinType.BTC.name] as Map)['baseInfo']
            as Map)['path']['segwit'] =
        path;
    info.coinInfo = coinInfo;
    AppLogger.i('Wallet', 'imported wallet keeps legacy BTC SegWit path');
  }

  ///添加钱包
  Future<void> addWalletInfo(WalletInfo info) {
    final ownerUuid = walletDataOwnerUuid;
    final operation = _walletCreationTail.then(
      (_) => _addWalletInfoForOwner(info, ownerUuid),
    );
    // Keep the queue usable after a failure, while returning the original
    // operation so its caller must still handle that failure.
    _walletCreationTail = operation.then<void>(
      (_) {},
      onError: (Object error, StackTrace stack) {},
    );
    return operation;
  }

  Future<void> _addWalletInfoForOwner(WalletInfo info, String ownerUuid) async {
    if (ownerUuid != userUUID ||
        ownerUuid != walletDataOwnerUuid ||
        (info.walletUuid?.isNotEmpty == true && info.walletUuid != ownerUuid)) {
      throw StateError('Wallet owner changed before creation');
    }
    info.walletUuid = ownerUuid;
    if (info.hasMnemonic) {
      await _keepLegacyBtcPathIfUsed(info);
      if (ownerUuid != userUUID || ownerUuid != walletDataOwnerUuid) {
        throw StateError('Wallet owner changed during BTC path selection');
      }
    }
    // Keep the draft out of the visible list until both writes complete.
    // The secure wallet record retains recovery data if the secondary key
    // write fails; do not delete that durable record on an uncertain failure.
    final newWalletInfo = WalletInfo.fromJson(info.toJson());
    final newIndex = _walletInfoLsit.length;
    await saveWalletInfoOrThrow(newWalletInfo, newIndex, isNewWallet: true);
    if (ownerUuid != userUUID || ownerUuid != walletDataOwnerUuid) {
      throw StateError('Wallet owner changed during creation');
    }
    if (info.hasMnemonic) {
      final walletId = _secureWalletId(info, newIndex, ownerUuid);
      await SecureStorage().saveMnemonic(
        walletId: walletId,
        mnemonic: info.mnemonic!,
      );
    }
    if (ownerUuid != userUUID || ownerUuid != walletDataOwnerUuid) {
      throw StateError('Wallet owner changed during creation');
    }
    LocalAnalytics.instance.reset();
    _walletInfoLsit.add(info);
    walletIndex = newIndex;
    if (walletMiningIndex == -1) {
      walletMiningIndex = walletIndex;
    }
    initWallet(shouldInitCoinInfo: true);
    refresh();
  }

  /// 添加观察钱包（Watch-only）
  /// [name] 钱包显示名称；[address] 要追踪的 EVM 地址（0x...）
  Future<void> addWatchOnlyWallet(String name, String address) async {
    final wInfo = WalletInfo(
      walletName: name.trim().isEmpty
          ? 'Watch ${_walletInfoLsit.length + 1}'
          : name.trim(),
      password: '0', // 非空，避免触发备份提示
      walletUuid: walletDataOwnerUuid,
    );
    wInfo.watchOnly = true;
    wInfo.watchAddress = address.trim();
    wInfo.mnemonic = '';
    wInfo.privateKey = '';
    wInfo.coinInfo = buildWatchOnlyCoinInfo(chainUrlMap);
    wInfo.mainWallet = false;
    wInfo.timestamp = '${DateTime.now().millisecondsSinceEpoch}';
    await addWalletInfo(wInfo);
  }

  ///删除一个钱包
  Future<MessageModel?> deleteWalletInfo({WalletInfo? info}) async {
    if (_walletInfoLsit.isEmpty) return null;
    if (info == null) {
      //不传 默认移除第一个
      _removeWalletAt(0);
      return null;
    } else {
      final rIndex = _walletInfoLsit.indexWhere((e) => e == info);
      if (rIndex == -1) return null;

      final wallet = _walletInfoLsit[rIndex];
      final miningChainConfig = walletDeletionMiningChainConfig(wallet);
      if (miningChainConfig != null) {
        final pathMap = Map<String, dynamic>.from(
          miningChainConfig['baseInfo']['path'] as Map,
        );
        final addrType = miningChainConfig['addrType'].toString();
        var rmAddress = await Trustdart().generateAddress(
          CoinType.N.name,
          getPathWithIndex(pathMap[addrType], miningChainConfig['pathIndex']),
          addrType,
          mnemonic: wallet.mnemonic ?? "",
          pk: wallet.privateKey ?? "",
        );
        String miningAddress = rmAddress[addrType];
        var miningData = globalMiningInstance.miningData?[miningAddress];
        if (miningData != null && miningData['isMining'] == true) {
          MessageModel rmm = MessageModel.error();
          rmm.data =
              "The validator's wallet cannot be deleted!"; //"验证者钱包，无法删除！";
          return rmm;
        }
      }
      _removeWalletAt(rIndex);
      saveWalletInfoAll();
      return null;
    }
  }

  void _removeWalletAt(int index) {
    LocalAnalytics.instance.reset();
    _walletInfoLsit.removeAt(index);
    int adjustIndex(int value) {
      if (value > index) value--;
      if (value >= _walletInfoLsit.length) {
        value = _walletInfoLsit.length - 1;
      }
      return value;
    }

    walletIndex = adjustIndex(walletIndex);
    walletMiningIndex = adjustIndex(walletMiningIndex);
  }

  //isFirst 用户第一次创建钱包 缓存中还未有数据
  Future<int> checkWalletMnemonic(WalletInfo info) async {
    try {
      final valid = await Trustdart().checkMnemonic(info.mnemonic!);
      return valid ? 0 : -1;
    } catch (e) {
      return -1;
    }
  }

  WalletInfo? findWallet({String pk = "", String mnemonic = ""}) {
    final index = walletInfoLsit.indexWhere(
      (e) => pk.isNotEmpty ? e.privateKey == pk : e.mnemonic == mnemonic,
    );
    return index == -1 ? null : walletInfoLsit[index];
  }

  //返回公钥、私钥对
  Future<void> getPublicKeyAndPrivateKeyPairN() async {
    final ownerUuid = walletDataOwnerUuid;
    final wallets = List<WalletInfo>.of(walletInfoLsit);
    final keyPairs = <String, String>{};
    Trustdart trustdart = Trustdart();
    for (WalletInfo wInfo in wallets) {
      if (ownerUuid != userUUID || ownerUuid != walletDataOwnerUuid) return;
      if (wInfo.mainWallet == false) {
        continue;
      }
      // 检查 coinInfo 和 N 链配置是否存在
      if (wInfo.coinInfo == null || wInfo.coinInfo![CoinType.N.name] == null) {
        if (kDebugMode) {
          debugPrint(
            'WalletActionProvider: Skipping wallet ${wInfo.walletName} - coinInfo or N chain config is null',
          );
        }
        continue;
      }
      final nChainConfig = wInfo.coinInfo![CoinType.N.name];
      if (nChainConfig['baseInfo'] == null ||
          nChainConfig['baseInfo']['path'] == null) {
        if (kDebugMode) {
          debugPrint(
            'WalletActionProvider: Skipping wallet ${wInfo.walletName} - N chain baseInfo or path is null',
          );
        }
        continue;
      }
      // EDGE-M03: 验证路径配置完整性，防止 addrType 不存在时产生难以追踪的空指针
      final pathMap = nChainConfig['baseInfo']?['path'];
      final addrType = nChainConfig['addrType'] as String?;
      if (pathMap == null || addrType == null || pathMap[addrType] == null) {
        if (kDebugMode) {
          debugPrint(
            'WalletActionProvider: Invalid path config for ${wInfo.walletName}, addrType=$addrType',
          );
        }
        continue;
      }
      try {
        String path = getPathWithIndex(
          pathMap[addrType],
          nChainConfig['pathIndex'],
        );
        String privateKeyStr = await trustdart.getPrivateKeyAndPublicKeyPair(
          CoinType.N.name,
          path,
          mnemonic: wInfo.mnemonic ?? "",
          pk: wInfo.privateKey ?? "",
        );
        if (ownerUuid != userUUID || ownerUuid != walletDataOwnerUuid) return;
        if (privateKeyStr.isEmpty) {
          if (kDebugMode) {
            debugPrint(
              'WalletActionProvider: Empty key pair response for ${wInfo.walletName}',
            );
          }
          continue;
        }
        Map<dynamic, dynamic> pkPair = json.decode(privateKeyStr);
        final pubKey = bytesToHex(base64Decode(pkPair['publicKey'].toString()));
        final privateKey = bytesToHex(
          base64Decode(pkPair['privateKey'].toString()),
        );
        keyPairs[pubKey] = privateKey;
      } catch (e) {
        if (kDebugMode) {
          debugPrint(
            'WalletActionProvider: Failed to load key pair for ${wInfo.walletName}: $e',
          );
        }
      }
    }
    if (ownerUuid == userUUID && ownerUuid == walletDataOwnerUuid) {
      _publicKeyAndPrivateKeyPair = keyPairs;
    }
  }

  String? getPrivateKeyWithPublicKey(String publicKey) {
    return _publicKeyAndPrivateKeyPair?[publicKey];
  }

  //设置主钱包
  MessageModel setMainWallet(int wIndex) {
    final index = walletInfoLsit.indexWhere((e) => e.mainWallet == true);
    if (index == -1) {
      final rmm = MessageModel.error();
      rmm.data = "Main wallet not found!";
      return rmm;
    }
    walletInfoLsit[index].mainWallet = false;
    walletInfoLsit[wIndex].mainWallet = true;
    saveWalletInfoAll();
    eventBus.fire(
      EventPublic(
        EventPublicType.selectWallet,
        intValue: -1,
        stringValue: "mainwallet",
      ),
    );
    return MessageModel();
  }

  //保存钱包修改到SPUtil
  //isNewWallet，是否是添加新钱包
  Future<void> saveWalletInfo(
    WalletInfo newWalletInfo,
    int wIndex, {
    bool isNewWallet = false,
  }) async {
    try {
      await saveWalletInfoOrThrow(
        newWalletInfo,
        wIndex,
        isNewWallet: isNewWallet,
      );
    } catch (e) {
      if (kDebugMode) {
        debugPrint("saveWalletInfo error: $e");
      }
    }
  }

  /// Saves a wallet record and propagates storage failures to callers that
  /// need to keep the user on the current flow until sensitive data is saved.
  Future<void> saveWalletInfoOrThrow(
    WalletInfo newWalletInfo,
    int wIndex, {
    bool isNewWallet = false,
  }) => _writeWalletInfo(newWalletInfo, wIndex, isNewWallet: isNewWallet);

  Future<void> _writeWalletInfo(
    WalletInfo newWalletInfo,
    int wIndex, {
    required bool isNewWallet,
  }) async {
    final sPUtils = SPUtil();
    final storageUuid = walletDataOwnerUuid;
    final record =
        jsonDecode(jsonEncode(newWalletInfo.toJson())) as Map<String, dynamic>;
    final miningIndex = walletMiningIndex;
    // A full snapshot captured during an approved token write must not erase
    // that token when its turn in the storage queue arrives. Capture only
    // in-flight additions; later intentional removals remain authoritative.
    final pendingTokens = _pendingConfirmedTokenWrites
        .where(
          (pending) =>
              identical(pending.wallet, newWalletInfo) &&
              pending.owner == storageUuid &&
              pending.index == wIndex,
        )
        .toList(growable: false);
    await sPUtils.updateWalletInfo<void>((walletAll) {
      final userWallets = walletAll[storageUuid];
      if (userWallets == null) {
        walletAll[storageUuid] = {
          'index': 0,
          'miningIndex': 0,
          'wallet': [record],
        };
      } else {
        if (isNewWallet) {
          (userWallets['wallet'] as List).add(record);
        } else {
          final latest = userWallets['wallet'][wIndex] as Map;
          if (latest['timestamp'] == record['timestamp'] &&
              latest['UUID'] == record['UUID']) {
            for (final pending in pendingTokens) {
              final latestChain =
                  (latest['coinInfo'] as Map?)?[pending.chainKey];
              final snapshotChain =
                  (record['coinInfo'] as Map?)?[pending.chainKey];
              if (latestChain is! Map ||
                  snapshotChain is! Map ||
                  resolveChainConfigIdOrNull(
                        Map<String, dynamic>.from(latestChain),
                        isTest: pending.testnet,
                      ) !=
                      pending.chainId ||
                  resolveChainConfigIdOrNull(
                        Map<String, dynamic>.from(snapshotChain),
                        isTest: pending.testnet,
                      ) !=
                      pending.chainId) {
                continue;
              }
              Map? bucket(Map chain) {
                if (!pending.testnet) return chain['mainnets'] as Map?;
                final networks = chain['testnets'];
                if (networks is! List ||
                    networks.isEmpty ||
                    networks.first is! Map) {
                  return null;
                }
                return networks.first['testnetContract'] as Map?;
              }

              final storedTokens = bucket(latestChain);
              final snapshotTokens = bucket(snapshotChain);
              if (storedTokens == null || snapshotTokens == null) continue;
              for (final entry in storedTokens.entries) {
                final token = entry.value;
                if (token is Map &&
                    token['contract']?.toString().toLowerCase() ==
                        pending.contract.toLowerCase() &&
                    !snapshotTokens.values.any(
                      (value) =>
                          value is Map &&
                          value['contract']?.toString().toLowerCase() ==
                              pending.contract.toLowerCase(),
                    )) {
                  snapshotTokens[entry.key] = Map<String, dynamic>.from(token);
                }
              }
            }
          }
          userWallets['wallet'][wIndex] = record;
        }
        userWallets['index'] = wIndex;
        userWallets['miningIndex'] = miningIndex;
      }
    });
    await refreshWalletListNotifier();
  }

  //保存钱包数据
  Future<void> saveWalletInfoAll() async {
    SPUtil sPUtils = SPUtil();
    final storageUuid = walletDataOwnerUuid;
    Map<String, dynamic>? walletAll = await sPUtils.getWalletInfo();
    if (walletAll != null) {
      walletAll[storageUuid]['wallet'] = walletInfoLsit
          .map((e) => e.toJson())
          .toList();
      walletAll[storageUuid]['index'] = walletIndex;
      walletAll[storageUuid]['miningIndex'] = walletMiningIndex;
      await sPUtils.setWalletInfo(walletAll);
      await refreshWalletListNotifier();
    }
  }

  //刷新缓存
  Future<void> refreshWalletListNotifier() async {
    // 刷新 WalletListNotifier 以同步数据
    try {
      final walletService = globalProviderContainer.read(walletServiceProvider);
      if (walletService != null) {
        await walletService.refreshWallets();
        if (kDebugMode) {
          debugPrint(
            "saveWalletInfo: WalletListNotifier refreshed successfully",
          );
        }
      } else {
        if (kDebugMode) {
          debugPrint(
            "saveWalletInfo: WalletService not available, skipping refresh",
          );
        }
      }
    } catch (refreshError) {
      if (kDebugMode) {
        debugPrint(
          "saveWalletInfo: Error refreshing WalletListNotifier: $refreshError",
        );
      }
      // 不抛出异常，因为保存已经成功
    }
  }

  //添加一个导入钱包
  Future<bool> addImportWalletInfo(WalletInfo info) async {
    try {
      if (info.walletName == null || info.walletName!.isEmpty) {
        if (kDebugMode) {
          debugPrint(
            'WalletActionProvider: Cannot add import wallet - walletName is null or empty',
          );
        }
        return false;
      }
      final walletNameUpper = info.walletName!.toUpperCase();
      final chainMapWallet = walletMap[walletNameUpper];
      if (chainMapWallet == null) {
        if (kDebugMode) {
          debugPrint(
            'WalletActionProvider: Cannot add import wallet - chain config not found for $walletNameUpper',
          );
        }
        return false;
      }
      // Wallet configs contain nested maps. A shallow copy lets the imported
      // wallet reset mutate the shared config used by the active wallet.
      final chainMap =
          jsonDecode(jsonEncode(chainMapWallet)) as Map<String, dynamic>;
      chainMap['baseInfo']['isTest'] = false;
      chainMap['baseInfo']['mainnets'] = {};
      chainMap['baseInfo']['balance'] = "0";
      chainMap['baseInfo']['balance_test'] = "0";
      chainMap['baseInfo']['canEdit'] = false;
      info.coinInfo = {walletNameUpper: chainMap};
      await saveWalletInfo(info, walletInfoLsit.length, isNewWallet: true);
      initWallet();
      return true;
    } catch (e) {
      return false;
    }
  }
}
