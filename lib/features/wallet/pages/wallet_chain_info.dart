import 'package:n42_wallet/features/wallet/models/aggregated_coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_aggregate_detail_page.dart';

import 'dart:async';

import 'package:n42_wallet/shared/utils/in_app_browser.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/sqlite/app_database.dart';
import 'package:n42_wallet/core/utils/event_bus.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/api/coin_wallet_ops.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/send/unified_send_page.dart';
import 'package:n42_wallet/features/wallet/pages/transactions/transaction_detail_eth.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_backup/backup_one.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_backup/backup_flow_utils.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_chain_info_actions.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_chain_info_sync.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_receive_qr.dart';
import 'package:n42_wallet/features/wallet/utils/browser/browser_address.dart';
import 'package:n42_wallet/features/wallet/utils/browser/browser_token_address.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_chain_info_board.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_coin_market_preview.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_chain_info_history.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/dialog_widget/tips_dialog_7.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/widgets/btc_other_addresses_banner.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';

class WalletChainInfo extends ConsumerStatefulWidget {
  final CoinModel coinModel;

  const WalletChainInfo(this.coinModel, {super.key});

  @override
  ConsumerState<WalletChainInfo> createState() => _WalletChainInfoState();
}

class _WalletChainInfoState extends ConsumerState<WalletChainInfo>
    with
        WalletChainInfoSyncMixin<WalletChainInfo>,
        WalletChainInfoActionsMixin<WalletChainInfo> {
  // ── DB accessor ───────────────────────────────────────────────────────────

  @override
  late final AppDatabase db = AppDatabase();

  // ── Display state ─────────────────────────────────────────────────────────

  String _chainName = '';
  String _chainSymbol = '';
  String? _tokenName;
  String? _tokenSymbol;
  CoinModel? _chainCoinModel;

  @override
  Map<String, dynamic>? marketInfo;

  @override
  String browserUrl = '';

  // ── Pagination & transaction list ─────────────────────────────────────────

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

  // ── Scroll & events ───────────────────────────────────────────────────────

  final ScrollController _scrollController = ScrollController();
  StreamSubscription? _eventBusFn;

  // ── Mixin contract ────────────────────────────────────────────────────────

  @override
  CoinModel get coinModel => widget.coinModel;

  @override
  CoinModel getCoinModel() => widget.coinModel;

  // ── Wallet provider ───────────────────────────────────────────────────────

  WalletActionProvider get _walletProvider => ref.read(wapBridgeProvider);

  // ── Backup guard ──────────────────────────────────────────────────────────

  @override
  Future<bool> ensureWalletBackedUp() async {
    final walletInfo = _walletProvider.walletInfo;
    if ((walletInfo.password ?? '').isNotEmpty) return true;
    if (!walletHasBackupableMnemonic(walletInfo)) {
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
          builder: (context) =>
              BackupOne(walletInfo, _walletProvider.walletIndex),
        ),
      );
    }
    return false;
  }

  // ── Actions (mixin contract implementation) ───────────────────────────────

  @override
  Future<void> handleSend({bool closeSheet = false}) async {
    if (!await _guardBackup(closeSheet)) return;
    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => UnifiedSendPage(widget.coinModel),
      ),
    );
    if (!mounted) return;
    await getTransactionData(Load.refresh);
    if (!mounted) return;
    if (closeSheet) Navigator.pop(context);
  }

  @override
  Future<void> handleReceive({bool closeSheet = false}) async {
    if (!await _guardBackup(closeSheet)) return;
    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => WalletReceiveQr(
          _chainCoinModel ?? widget.coinModel,
          // Also without its chain, a token is never asked for as native coins.
          tokenCoinModel:
              _chainCoinModel == null && !widget.coinModel.config.isContract
              ? null
              : widget.coinModel,
          allowChainSelection: false,
        ),
      ),
    );
    if (!mounted) return;
    if (closeSheet) Navigator.pop(context);
  }

  /// Shared guard: ensures wallet is backed up and pops sheet on failure.
  Future<bool> _guardBackup(bool closeSheet) async {
    if (!await ensureWalletBackedUp()) {
      if (!mounted) return false;
      if (closeSheet) Navigator.pop(context);
      return false;
    }
    if (!mounted) return false;
    return true;
  }

  @override
  Future<void> changeNet(bool isTest, Load loadType) async {
    try {
      final wap = ref.read(wapBridgeProvider);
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

  // ── Lifecycle ─────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _initData();
    _scrollController.addListener(_onScroll);
    _eventBusFn = eventBus.on().listen((event) async {
      if (event is EventPublic && event.type == EventPublicType.transferOk) {
        getTransactionData(Load.refresh);
        getTransactionDataNetwork(Load.refresh);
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

  // The remote endpoint always returns its first page, so scrolling only pages
  // the local records; asking again on every scroll tick repeated the request.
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
    final cm = widget.coinModel;
    final config = cm.config;
    final isContract = config.isContract;

    if (isContract) {
      _tokenName = config.name;
      _tokenSymbol = config.miniName;
      final wap = ref.read(wapBridgeProvider);
      final cIndex = wap.coinModels.indexWhere(
        (e) =>
            e.config.coinType == config.coinType &&
            !e.config.isContract &&
            e.isTest == cm.isTest,
      );
      // Without its parent chain the token still has a balance and a history.
      _chainCoinModel = cIndex < 0 ? null : wap.coinModels[cIndex];
      _chainName = _chainCoinModel?.config.name ?? config.coinType;
      _chainSymbol = _chainCoinModel?.config.miniName ?? config.coinType;
      browserUrl = getBrowserTokenAddress(
        config.coinType,
        cm.address,
        config.contract,
        isTest: cm.isTest,
      );
    } else {
      _chainName = config.name;
      _chainSymbol = config.miniName;
      browserUrl = getBrowserAddress(
        config.coinType,
        cm.address,
        isTest: cm.isTest,
      );
    }

    marketInfo = ref
        .read(wapBridgeProvider)
        .getCoinPriceWithUnitAll(config.unit);
    getTransactionData(Load.refresh);
    getTransactionDataNetwork(Load.refresh);
  }

  // ── Build ─────────────────────────────────────────────────────────────────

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
              SliverToBoxAdapter(child: _buildOverview(cm)),
              ...walletChainHistorySlivers(
                context,
                coinModel: cm,
                isBtc: cm.config.blockchainType == BlockchainType.Bitcoin.name,
                transactions: transactionList,
                loading: load != Load.finish || historySyncing,
                failed: historyFailed,
                onRetry: () {
                  getTransactionData(Load.refresh);
                  getTransactionDataNetwork(Load.refresh);
                },
                onBack: () => getTransactionData(Load.refresh),
                action: cm.config.blockchainType == BlockchainType.Ethereum.name
                    ? _buildSearchAction(cm)
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOverview(CoinModel cm) {
    final geckoId = (marketInfo?['coin_gecko_id'] ?? '').toString();
    return Column(
      children: [
        WalletChainInfoBoard(
          address: cm.address,
          coinType: cm.config.coinType,
          iconUrl: cm.config.icon,
          balanceStr:
              '${cm.balanceStringAll()} ${cm.config.unit.toUpperCase()}',
          balanceDollarStr: assetValueText(cm),
          marketValueStr: assetUnitPriceText(cm),
          balanceStale: cm.loadError,
          lockAmountStr: null,
          xmlLockInfoTap: null,
          sendTap: handleSend,
          receiveTap: handleReceive,
          browserTap: () => InAppBrowser.open(context, browserUrl),
        ),
        if (aggregatedTokenForCoin(cm) != null)
          AppButton(
            key: const ValueKey('asset_network_balances'),
            label: S.of(context).g_aggregate_network_balances,
            icon: Icons.account_tree_outlined,
            variant: AppButtonVariant.text,
            expand: false,
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => WalletAggregateDetailPage(coin: cm),
              ),
            ),
          ),
        // HD wallets imported from elsewhere may hold BTC on addresses
        // this app does not manage; say so instead of showing 0.
        if (cm.config.coinType == CoinType.BTC.name &&
            (cm.privateKey ?? '').isEmpty &&
            (globalWapAdapter.walletInfo.mnemonic ?? '').isNotEmpty)
          BtcOtherAddressesBanner(
            coinModel: cm,
            mnemonic: globalWapAdapter.walletInfo.mnemonic!,
          ),
        if (geckoId.isNotEmpty)
          WalletCoinMarketPreview(
            geckoId: geckoId,
            priceChange24h:
                (marketInfo!['price_change_per_24h'] as num?)?.toDouble() ?? 0,
            marketInfo: marketInfo!,
          ),
      ],
    );
  }

  Widget _buildSearchAction(CoinModel cm) => AppTapArea(
    tooltip: S.of(context).search,
    onTap: () async {
      final r = await Navigator.push<bool>(
        context,
        MaterialPageRoute(builder: (_) => TransactionDetailEth(cm, '')),
      );
      if (!mounted) return;
      if (r == true) getTransactionData(Load.refresh);
    },
    child: Icon(Icons.search, color: AppColorTokens.of(context).brand),
  );
}
