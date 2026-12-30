import 'dart:async';

import 'package:n42_wallet/core/utils/event_bus.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/shared/utils/in_app_browser.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';
import 'package:n42_wallet/features/sqlite/app_database.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/xrp_api.dart';
import 'package:n42_wallet/features/wallet/api/coin_wallet_ops.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_backup/backup_one.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_backup/backup_flow_utils.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_chain_info_sync.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_chain_info_xrp_actions.dart';
import 'package:n42_wallet/features/wallet/utils/browser/browser_address.dart';
import 'package:n42_wallet/features/wallet/utils/browser/browser_token_address.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_chain_info_board.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_chain_info_history.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/dialog_widget/tips_dialog_7.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';

class WalletChainInfoXRP extends ConsumerStatefulWidget {
  final CoinModel coinModel;

  const WalletChainInfoXRP(this.coinModel, {super.key});

  @override
  ConsumerState<WalletChainInfoXRP> createState() => _WalletChainInfoXRPState();
}

class _WalletChainInfoXRPState extends ConsumerState<WalletChainInfoXRP>
    with
        WalletChainInfoSyncMixin<WalletChainInfoXRP>,
        WalletChainInfoXrpActionsMixin<WalletChainInfoXRP> {
  AppDatabase? _dbInstance;

  @override
  AppDatabase get db {
    _dbInstance ??= AppDatabase();
    return _dbInstance!;
  }

  String _chainName = '';
  String _chainSymbol = '';
  String? _tokenName;
  String? _tokenSymbol;

  @override
  CoinModel? chainCoinModel;

  @override
  Map<String, dynamic>? marketInfo;

  @override
  String browserUrl = '';

  @override
  Load load = Load.finish;

  @override
  int pageSize = 10;

  @override
  int page = 1;

  @override
  bool lastPage = false;

  @override
  final List<dynamic> transactionList = [];

  final ScrollController _scrollController = ScrollController();
  StreamSubscription? _eventBusFn;

  @override
  CoinModel get coinModel => widget.coinModel;

  @override
  CoinModel getCoinModel() => widget.coinModel;

  WalletActionProvider get _walletProvider => ref.read(wapBridgeProvider);

  @override
  Future<bool> ensureWalletBackedUp() async {
    if ((_walletProvider.walletInfo.password ?? '').isNotEmpty) return true;
    if (!walletHasBackupableMnemonic(_walletProvider.walletInfo)) {
      ToastUtils.show(walletBackupPhraseUnavailableMessage);
      return false;
    }
    final flag = await tipsDialog7(context);
    if (!mounted) return false;
    if (flag == true) {
      await Navigator.push(
        context,
        MaterialPageRoute(
          settings: const RouteSettings(name: 'BackupOne'),
          builder: (context) => BackupOne(
            _walletProvider.walletInfo,
            _walletProvider.walletIndex,
          ),
        ),
      );
    }
    return false;
  }

  /// Runs [action] after ensuring wallet backup, then optionally closes sheet.
  Future<void> _guardedAction(
    Future<void> Function() action, {
    bool closeSheet = false,
  }) async {
    if (!await ensureWalletBackedUp()) {
      if (mounted && closeSheet) Navigator.pop(context);
      return;
    }
    if (!mounted) return;
    await action();
    if (mounted && closeSheet) Navigator.pop(context);
  }

  @override
  Future<void> handleSend({bool closeSheet = false}) =>
      _guardedAction(() async {
        await navigateToXrpSend();
        await getTransactionData(Load.refresh);
      }, closeSheet: closeSheet);

  @override
  Future<void> handleReceive({bool closeSheet = false}) =>
      _guardedAction(() => navigateToReceive(), closeSheet: closeSheet);

  @override
  Future<void> changeNet(bool isTest, Load loadType) async {
    try {
      final wap = _walletProvider;
      wap.walletMap[widget.coinModel.config.coinType]['isTest'] = isTest;
      widget.coinModel.isTest = isTest;
      await wap.saveWalletInfo(wap.walletInfo, wap.walletIndex);
      widget.coinModel.address = null;
      await buildCoinWallet(widget.coinModel, wap);
      await fetchCoinBalance(widget.coinModel, wap);
      if (!mounted) return;
      setState(() {});
      _initData();
    } catch (e) {
      ToastUtils.show(e.toString());
    }
  }

  @override
  void initState() {
    super.initState();
    _initData();
    _scrollController.addListener(_onScroll);
    _eventBusFn = eventBus.on().listen((event) async {
      if (event is EventPublic && event.type == EventPublicType.transferOk) {
        _refreshTransactions(Load.refresh);
        await fetchCoinBalance(widget.coinModel, _walletProvider);
        if (!mounted) return;
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _eventBusFn?.cancel();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _refreshTransactions(Load loadType) {
    getTransactionData(loadType);
    getTransactionDataNetwork(loadType);
  }

  // The remote endpoint always returns its first page, so scrolling only pages
  // the local records.
  void _onScroll() {
    final position = _scrollController.position;
    if (position.pixels > position.maxScrollExtent - 200) {
      getTransactionData(Load.nextPage);
    }
  }

  Future<void> _refresh() async {
    await Future.wait([
      getTransactionData(Load.refresh),
      getTransactionDataNetwork(Load.refresh),
      fetchCoinBalance(widget.coinModel, _walletProvider),
    ]);
    if (mounted) setState(() {});
  }

  void _initData() {
    final wap = _walletProvider;
    final config = widget.coinModel.config;

    if (config.isContract) {
      final cIndex = wap.coinModels.indexWhere(
        (e) => e.config.coinType == config.coinType,
      );
      chainCoinModel = cIndex < 0 ? null : wap.coinModels[cIndex];
      _chainName = chainCoinModel?.config.name ?? config.coinType;
      _chainSymbol = chainCoinModel?.config.miniName ?? config.coinType;
      _tokenName = config.name;
      _tokenSymbol = config.miniName;
      browserUrl = getBrowserTokenAddress(
        config.coinType,
        widget.coinModel.address,
        config.contract,
        isTest: widget.coinModel.isTest,
      );
    } else {
      _chainName = config.name;
      _chainSymbol = config.miniName;
      browserUrl = getBrowserAddress(
        config.coinType,
        widget.coinModel.address,
        isTest: widget.coinModel.isTest,
      );
      _getServiceState();
    }
    marketInfo = wap.getCoinPriceWithUnitAll(config.unit);
    _refreshTransactions(Load.refresh);
  }

  Future<void> _getServiceState() async {
    final MessageModel mm = await XrpApi().getServerStateXrp(
      isTest: widget.coinModel.isTest,
    );
    if (!mounted) return;
    if (mm.error == false) {
      widget.coinModel.other?.setServiceState(mm.data);
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final cm = widget.coinModel;
    final chainTitle = '$_chainSymbol ($_chainName)';

    return Scaffold(
      appBar: AppBarWidget(
        titleWidget: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _tokenSymbol == null ? chainTitle : '$_tokenSymbol($_tokenName)',
              style: AppTypography.headline.copyWith(color: c.textPrimary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (_tokenSymbol != null)
              Text(
                chainTitle,
                style: AppTypography.footnote.copyWith(color: c.textSecondary),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
          ],
        ),
        actions: [
          // The margin stays inside the tap area: >= 44pt at 320pt too.
          AppTapArea(
            onTap: showActionButtonListWidget,
            tooltip: S.of(context).g_key_m_7,
            child: Container(
              width: 20.0,
              height: 20.0,
              margin: EdgeInsets.only(
                right: AppSpacing.space8,
                left: AppSpacing.space4,
              ),
              child: Image.asset('assets/wallet/w_actions.png', color: c.brand),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _refresh,
          child: CustomScrollView(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: WalletChainInfoBoard(
                  address: cm.address,
                  coinType: cm.config.coinType,
                  iconUrl: cm.config.icon,
                  balanceStr:
                      '${cm.balanceStringAll()} ${cm.config.unit.toUpperCase()}',
                  balanceDollarStr: assetValueText(cm),
                  marketValueStr: assetUnitPriceText(cm),
                  balanceStale: cm.loadError,
                  lockAmountStr:
                      '${toEther((cm.other?.getLockAmount ?? 0).toString(), cm.config.decimals)} ${CoinType.XRP.name}',
                  xmlLockInfoTap: showXMLLockAmountWidget,
                  sendTap: () async => handleSend(),
                  receiveTap: () async => handleReceive(),
                  browserTap: () => InAppBrowser.open(context, browserUrl),
                ),
              ),
              ...walletChainHistorySlivers(
                context,
                coinModel: cm,
                isBtc: false,
                transactions: transactionList,
                loading: load != Load.finish || historySyncing,
                failed: historyFailed,
                onRetry: () => _refreshTransactions(Load.refresh),
                onBack: () => getTransactionData(Load.refresh),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
