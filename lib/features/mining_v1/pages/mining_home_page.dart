import 'dart:async';

import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/features/mining_v1/api/mining_api.dart';
import 'package:n42_wallet/features/mining_v1/pages/mining_index.dart';
import 'package:n42_wallet/features/mining_v1/provider/mining_v1_providers.dart';
import 'package:n42_wallet/features/mining_v1/utils/mining_utils.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/core/utils/event_bus.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/features/widgets/empty.dart';
import 'package:n42_wallet/features/widgets/loading.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

class MiningHomePage extends StatefulWidget {
  const MiningHomePage({super.key});

  @override
  State<MiningHomePage> createState() => _MiningHomePageState();
}

class _MiningHomePageState extends State<MiningHomePage>
    with AutomaticKeepAliveClientMixin {
  static Future<void>? _miningLifecycle;
  StreamSubscription<EventPublic>? _eventBusSub;
  int _requestId = 0;
  WalletInfo? _requestedWallet;
  String? _requestedOwner;

  @override
  void initState() {
    super.initState();
    _eventBusSub = eventBus.on<EventPublic>().listen((event) {
      if (event.type == EventPublicType.selectWallet) {
        if (event.stringValue == 'mainwallet') return;
        if (_requestedOwner == globalWapAdapter.walletDataOwnerUuid &&
            globalMiningV1.walletIndex != -1 &&
            event.stringValue == 'wallet') {
          return;
        }
        _initializeWallet(event.intValue ?? globalWapAdapter.walletIndex);
      }
      if (event.type == EventPublicType.selectMiningWallet) {
        _initializeWallet(event.intValue ?? globalWapAdapter.walletIndex);
      }
    });
    _initializeWallet(globalWapAdapter.walletIndex);
  }

  @override
  void dispose() {
    _eventBusSub?.cancel();
    if (_requestId != 0) _queueMiningWork(MiningUtils.stopMining);
    super.dispose();
  }

  static void _queueMiningWork(Future<void> Function() work) {
    final queued = (_miningLifecycle ?? Future<void>.value())
        .then((_) => work())
        .catchError((Object error) {
          AppLogger.w('MiningHomePage', 'V1 initialization failed: $error');
        });
    _miningLifecycle = queued;
    unawaited(
      queued.whenComplete(() {
        if (identical(_miningLifecycle, queued)) _miningLifecycle = null;
      }),
    );
  }

  void _refreshWallet() {
    final wap = globalWapAdapter;
    final previous = _requestedOwner == wap.walletDataOwnerUuid
        ? wap.walletInfoLsit.indexWhere(
            (wallet) => identical(wallet, _requestedWallet),
          )
        : -1;
    _initializeWallet(previous >= 0 ? previous : wap.walletIndex);
  }

  void _initializeWallet(int walletIndex) {
    final wap = globalWapAdapter;
    if (!wap.isWalletReady ||
        walletIndex < 0 ||
        walletIndex >= wap.walletInfoLsit.length) {
      return;
    }

    final wallet = wap.walletInfoLsit[walletIndex];
    final owner = wap.walletDataOwnerUuid;
    final request = ++_requestId;
    _requestedWallet = wallet;
    _requestedOwner = owner;
    bool isCurrent() =>
        mounted &&
        request == _requestId &&
        wap.isWalletReady &&
        wap.walletDataOwnerUuid == owner &&
        walletIndex < wap.walletInfoLsit.length &&
        identical(wap.walletInfoLsit[walletIndex], wallet);

    _queueMiningWork(() async {
      if (!isCurrent()) return;
      final isMain = await SPUtil().getIsMainChainMining() ?? true;
      if (!isCurrent()) return;
      await MiningUtils.stopMining();
      if (!isCurrent()) return;
      AppConfig.isMainChainMining = isMain;
      await MiningApi.cleanToken();
      if (!isCurrent()) return;

      final mining = globalMiningV1;
      mining.resetData();
      await mining.checkAddressMiningStatus(wIndex: walletIndex);
      if (!isCurrent()) return;

      final initialized = await MiningUtils.initEvmSdk(isCurrent: isCurrent);
      if (!isCurrent()) return;
      if (initialized) await MiningUtils.startMining(isCurrent: isCurrent);
      if (isCurrent()) {
        eventBus.fire(const EventPublic(EventPublicType.refreshMiningData));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SafeArea(child: buildContentView(context));
  }

  Widget buildContentView(BuildContext context) {
    return ListenableBuilder(
      listenable: globalMiningV1,
      builder: (context, _) {
        final miningModel = globalMiningV1;
        if (miningModel.depositsEnable == null &&
            !miningModel.isLoadingMiningDeposits) {
          return Center(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.space12),
              child: EmptyView(canRefresh: true, onPressed: _refreshWallet),
            ),
          );
        }
        if (miningModel.depositsEnable != null) {
          return const MiningIndex();
        }
        return const Loading();
      },
    );
  }

  @override
  bool get wantKeepAlive => true;
}
