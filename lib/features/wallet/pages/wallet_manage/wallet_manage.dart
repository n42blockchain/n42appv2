import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_page.dart';

import 'dart:async';

import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/utils/event_bus.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/api/coin_wallet_ops.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_backup/backup_flow_utils.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_backup/backup_one.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_manage/edit_wallet.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_manage/edit_wallet_password.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_manage/keystore/one_coin_wallet_manage.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_manage/wallet_manage_flags_utils.dart';
import 'package:n42_wallet/features/wallet/widgets/item_wallet.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;

import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';

class WalletManage extends ConsumerStatefulWidget {
  final WalletInfo walletInfo;
  final int walletIndex;
  const WalletManage({
    required this.walletInfo,
    required this.walletIndex,
    super.key,
  });

  @override
  ConsumerState<WalletManage> createState() => _WalletManageState();
}

class _WalletManageState extends ConsumerState<WalletManage> {
  WalletInfo? walletInfo;
  List<CoinModel>? coinList;
  bool showDelete = false;
  bool showMainWallet = false;

  StreamSubscription? eventBusFn;

  void initEventBus() {
    eventBusFn?.cancel();
    eventBusFn = eventBus.on().listen((event) {
      if (event is EventPublic && event.type == EventPublicType.backup) {
        if (!mounted) return;
        setState(() {
          walletInfo = event.param as WalletInfo;
        });
      }
    });
  }

  @override
  void initState() {
    super.initState();
    initData();
  }

  @override
  void dispose() {
    eventBusFn?.cancel();
    super.dispose();
  }

  Future<void> initData() async {
    walletInfo = widget.walletInfo;
    final hasN42Coin =
        walletInfo?.mainWallet == false &&
        (walletInfo?.coinInfo?.keys.any(
              (e) => e.toString() == CoinType.N.name,
            ) ??
            false);
    showMainWallet = hasN42Coin;
    showDelete = ref.read(wapBridgeProvider).walletIndex != widget.walletIndex;
    await _buildCoinModels();
    if (!mounted) return;
    setState(() {});
  }

  Future<void> _buildCoinModels() async {
    final builtCoinList = <CoinModel>[];
    final walletCoinInfo = walletInfo?.coinInfo;
    if (walletCoinInfo == null) {
      coinList = builtCoinList;
      return;
    }
    for (final key in walletCoinInfo.keys) {
      final info = walletCoinInfo[key];
      if (info is! Map || info['baseInfo'] is! Map) {
        continue;
      }
      try {
        final cm =
            CoinModel.fromMap(Map<String, dynamic>.from(info['baseInfo']))
              ..isTest = info['isTest']
              ..addrType = info['addrType']
              ..pathIndex = info['pathIndex'] ?? 0
              ..privateKey = walletInfo?.privateKey;
        await buildCoinWallet(
          cm,
          ref.read(wapBridgeProvider),
          setAddress: false,
          walletIndex: widget.walletIndex,
        );
        builtCoinList.add(cm);
      } catch (err) {
        AppLogger.w('WalletManage', '_buildCoinModels skip $key: $err');
      }
    }
    coinList = builtCoinList;
  }

  Future<void> deleteWalletAlert() async {
    final s = S.of(context);
    final ok = await AppDialog.confirm(
      context,
      title: s.g_face_3,
      message: s.g_key_192,
      confirmText: s.g_key_78,
      cancelText: s.g_key_79,
      danger: true,
    );
    if (ok) deleteWallet();
  }

  Future<void> deleteWallet() async {
    final rmm = await ref
        .read(wapBridgeProvider)
        .deleteWalletInfo(info: walletInfo);
    if (!mounted) return;
    if (rmm == null) {
      Navigator.pop(context);
    } else {
      ToastUtils.show(rmm.data);
    }
  }

  Future<void> _editName() async {
    final res = await Navigator.push<WalletInfo>(
      context,
      MaterialPageRoute(
        builder: (_) => EditWallet(
          walletInfo: walletInfo!,
          walletIndex: widget.walletIndex,
        ),
      ),
    );
    if (!mounted || res == null) return;
    setState(() => walletInfo = res);
  }

  Future<void> _editPassword() async {
    final info = await Navigator.push<WalletInfo>(
      context,
      MaterialPageRoute(
        builder: (_) => EditWalletPassword(walletInfo!, widget.walletIndex),
      ),
    );
    if (!mounted || info == null) return;
    setState(() => walletInfo = info);
  }

  Future<void> _backup() async {
    if (!walletHasBackupableMnemonic(walletInfo!)) {
      ToastUtils.show(S.of(context).g_ui3_backup_phrase_unavailable);
      return;
    }
    initEventBus();
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BackupOne(walletInfo!, widget.walletIndex),
      ),
    );
  }

  Future<void> _openFalcon() async {
    final ownerUuid = walletInfo!.walletUuid!;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FalconPage(
          isOwnerCurrent: () => AppGlobals.walletStorageUuid == ownerUuid,
          walletScope:
              '${walletInfo!.walletUuid ?? ''}:${walletInfo!.timestamp}',
        ),
      ),
    );
  }

  Future<void> _openCoin(CoinModel model) async {
    final isEdit = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => OneCoinWalletManage(
          walletInfo: widget.walletInfo,
          model: model,
          walletIndex: widget.walletIndex,
        ),
      ),
    );
    if (!mounted || isEdit == null) return;
    await initData();
  }

  void _setMain() {
    final mm = ref.read(wapBridgeProvider).setMainWallet(widget.walletIndex);
    if (mm.error) {
      ToastUtils.show(mm.data);
    } else {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final wallet = walletInfo;
    return Scaffold(
      appBar: AppBarWidget(text: s.g_key_wallet_manage),
      body: SafeArea(
        child: wallet == null
            ? AppEmptyState(
                icon: Icons.account_balance_wallet_outlined,
                title: s.g_key_132,
              )
            : Column(
                children: [
                  Expanded(
                    child: CustomScrollView(slivers: _slivers(s, wallet)),
                  ),
                  if (showMainWallet)
                    WalletFlowActions(
                      children: [
                        AppButton(label: s.g_key_15, onPressed: _setMain),
                      ],
                    ),
                ],
              ),
      ),
    );
  }

  List<Widget> _slivers(S s, WalletInfo wallet) {
    final coins = coinList;
    Widget box(Widget child) => SliverPadding(
      padding: EdgeInsets.all(AppSpacing.space8),
      sliver: SliverToBoxAdapter(child: child),
    );
    return [
      box(
        WalletRowGroup(
          children: [
            WalletRow(
              title: s.g_key_nft_2,
              value: wallet.walletName ?? '',
              onTap: _editName,
            ),
            if (walletHasUserPassword(wallet))
              WalletRow(title: s.g_key_206, onTap: _editPassword),
            if (walletCanBackupFromManage(wallet))
              WalletRow(title: s.g_key_wallet_c38, onTap: _backup),
            if (!wallet.watchOnly &&
                (wallet.timestamp?.isNotEmpty ?? false) &&
                (wallet.walletUuid?.isNotEmpty ?? false))
              WalletRow(title: 'Falcon-512', onTap: _openFalcon),
          ],
        ),
      ),
      if (coins == null)
        box(const WalletRowsSkeleton())
      else if (coins.isNotEmpty) ...[
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.space8,
            AppSpacing.space4,
            AppSpacing.space8,
            0,
          ),
          sliver: SliverToBoxAdapter(child: WalletGroupLabel(s.g_key_address)),
        ),
        SliverPadding(
          padding: AppSpacing.pageHorizontal,
          sliver: DecoratedSliver(
            decoration: BoxDecoration(
              color: AppColorTokens.of(context).bgSurface,
              borderRadius: AppRadius.brXl,
            ),
            sliver: SliverList.separated(
              itemCount: coins.length,
              separatorBuilder: (context, _) => Divider(
                height: 1,
                thickness: 0.5,
                indent: AppSpacing.space8,
                endIndent: AppSpacing.space8,
                color: AppColorTokens.of(context).border,
              ),
              itemBuilder: (_, index) => ItemWallet(
                iconPath: coins[index].config.icon,
                coinAddress: coins[index].address ?? '',
                coinType: coins[index].config.miniName,
                fullName: coins[index].config.name,
                onTap: () => _openCoin(coins[index]),
              ),
            ),
          ),
        ),
      ],
      if (showDelete)
        box(
          Padding(
            padding: EdgeInsets.only(top: AppSpacing.space4),
            child: WalletRowGroup(
              children: [
                WalletRow(
                  title: s.g_key_113,
                  danger: true,
                  leading: Icon(
                    Icons.delete_outline_rounded,
                    color: AppColorTokens.of(context).danger,
                  ),
                  onTap: deleteWalletAlert,
                ),
              ],
            ),
          ),
        ),
    ];
  }
}
