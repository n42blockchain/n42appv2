// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/features/wallet/pages/perps/perp_market_details_sheet.dart';

import 'package:n42_wallet/features/wallet/pages/perps/hyperliquid_service.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Perpetual futures page — Hyperliquid integration (read-only).
///
/// Displays available markets, the user's positions/orders and margin
/// summary. Order placement/cancellation requires Hyperliquid's EIP-712
/// action signing, which is NOT implemented yet — the page banner says so.
class PerpsPage extends StatefulWidget {
  final String walletAddress;

  const PerpsPage({super.key, required this.walletAddress});

  @override
  State<PerpsPage> createState() => _PerpsPageState();
}

class _PerpsPageState extends State<PerpsPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<PerpMarket> _markets = [];
  List<PerpPosition> _positions = [];
  List<PerpOrder> _orders = [];
  MarginSummary? _margin;
  bool _loading = true;
  bool _marketsFailed = false;
  bool _accountFailed = false;
  bool _ordersFailed = false;
  int _request = 0;

  bool get _hasWallet => widget.walletAddress.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    final request = ++_request;
    Future<T?> attempt<T>(Future<T> load) =>
        load.then<T?>((v) => v, onError: (_) => null);

    // Fetch markets, clearinghouse (positions+margin), and orders in parallel.
    // getClearinghouseState combines positions + margin in a single API call.
    final (markets, account, orders) = await (
      attempt(HyperliquidService.getMarkets(throwOnError: true)),
      _hasWallet
          ? attempt(
              HyperliquidService.getClearinghouseState(
                widget.walletAddress,
                throwOnError: true,
              ),
            )
          : Future.value(ClearinghouseState.empty()),
      _hasWallet
          ? attempt(
              HyperliquidService.getOpenOrders(
                widget.walletAddress,
                throwOnError: true,
              ),
            )
          : Future.value(<PerpOrder>[]),
    ).wait;

    // An older response must not overwrite a newer refresh.
    if (!mounted || request != _request) return;
    // What failed keeps its last known rows.
    setState(() {
      _markets = markets ?? _markets;
      _positions = account?.positions ?? _positions;
      _margin = account == null ? _margin : account.margin;
      _orders = orders ?? _orders;
      _marketsFailed = markets == null;
      _accountFailed = account == null;
      _ordersFailed = orders == null;
      _loading = false;
    });
  }

  /// Number of rows, or "—" while it is not known.
  String _count(List<Object> rows, bool failed) =>
      _loading || (failed && rows.isEmpty) ? '—' : '${rows.length}';

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          s.g_key_earn_perps,
          style: AppTypography.title.copyWith(
            fontWeight: FontWeight.w600,
            color: c.textPrimary,
          ),
        ),
        backgroundColor: c.bgBase,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: s.g_key_bridge_refresh,
            icon: Icon(Icons.refresh, size: 24, color: c.brand),
            onPressed: _loadData,
          ),
        ],
      ),
      backgroundColor: c.bgBase,
      body: Column(
        children: [
          if (_margin != null) _buildMargin(_margin!),
          _buildTabs(),
          // 如实标注：本页仅只读行情/仓位/订单查询。下单需要 Hyperliquid
          // 专有的 EIP-712 action 签名，尚未实现——不摆无效的交易按钮。
          _buildReadOnlyBanner(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildList(
                  rows: _markets,
                  failed: _marketsFailed,
                  emptyIcon: Icons.show_chart,
                  emptyTitle: s.g_key_132,
                  row: _buildMarket,
                ),
                _buildList(
                  rows: _positions,
                  failed: _accountFailed,
                  emptyIcon: Icons.show_chart,
                  emptyTitle: _hasWallet
                      ? s.g_ui_no_positions
                      : s.g_key_stake_no_wallet,
                  row: _buildPosition,
                ),
                _buildList(
                  rows: _orders,
                  failed: _ordersFailed,
                  emptyIcon: Icons.receipt_long_outlined,
                  emptyTitle: _hasWallet
                      ? s.g_ui_no_orders
                      : s.g_key_stake_no_wallet,
                  row: _buildOrder,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      child: SizedBox(
        width: double.infinity,
        child: ListenableBuilder(
          listenable: _tabController,
          builder: (context, _) => SegmentedButton<int>(
            segments: [
              for (final (i, label) in [
                s.g_ui_markets_count(_count(_markets, _marketsFailed)),
                s.g_ui_positions_count(_count(_positions, _accountFailed)),
                s.g_ui_orders_count(_count(_orders, _ordersFailed)),
              ].indexed)
                ButtonSegment(value: i, label: Text(label)),
            ],
            selected: {_tabController.index},
            showSelectedIcon: false,
            onSelectionChanged: (selection) =>
                _tabController.animateTo(selection.first),
            style: ButtonStyle(
              minimumSize: const WidgetStatePropertyAll(Size(0, 44)),
              backgroundColor: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? c.brandSubtle
                    : c.disabledBg,
              ),
              foregroundColor: WidgetStateProperty.resolveWith(
                (states) => states.contains(WidgetState.selected)
                    ? c.brandOnTint
                    : c.textSecondary,
              ),
              textStyle: WidgetStatePropertyAll(
                AppTypography.subheadline.copyWith(fontWeight: FontWeight.w600),
              ),
              side: const WidgetStatePropertyAll(BorderSide.none),
              padding: WidgetStatePropertyAll(
                EdgeInsets.symmetric(horizontal: AppSpacing.space4),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildReadOnlyBanner() {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space2,
      ),
      child: Row(
        children: [
          Icon(Icons.visibility_outlined, size: 16, color: c.textSecondary),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              S.of(context).g_key_perps_read_only,
              style: AppTypography.footnote.copyWith(color: c.textSecondary),
            ),
          ),
        ],
      ),
    );
  }

  /// Account value first; the margin split is the supporting detail.
  Widget _buildMargin(MarginSummary margin) {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    final note = AppTypography.footnote.copyWith(color: c.textSecondary);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      child: Column(
        children: [
          Text(s.g_key_dapp_connect_account, style: note),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '\$${margin.accountValue.toStringAsFixed(2)}',
              style: AppTypography.hero.copyWith(color: c.textPrimary),
            ),
          ),
          Text(
            [
              '${s.g_key_loyalty_used} \$${margin.totalMarginUsed.toStringAsFixed(2)}',
              '${s.g_ui_free_margin} \$${margin.freeMargin.toStringAsFixed(2)}',
              '${s.g_ui_margin_utilization} ${margin.marginUtilization.toStringAsFixed(1)}%',
            ].join(' · '),
            textAlign: TextAlign.center,
            style: note,
          ),
        ],
      ),
    );
  }

  Widget _buildList<T extends Object>({
    required List<T> rows,
    required bool failed,
    required IconData emptyIcon,
    required String emptyTitle,
    required Widget Function(T) row,
  }) {
    if (_loading) return _buildSkeleton();
    return RefreshIndicator(
      onRefresh: _loadData,
      child: rows.isEmpty
          ? ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(height: AppSpacing.space16),
                if (failed)
                  AppEmptyState(
                    icon: Icons.cloud_off_outlined,
                    title: S.of(context).g_key_5,
                    message: S.of(context).g_iap_check_network,
                    action: AppButton(
                      label: S.of(context).g_key_retry,
                      expand: false,
                      onPressed: _loadData,
                    ),
                  )
                else
                  AppEmptyState(icon: emptyIcon, title: emptyTitle),
              ],
            )
          : ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
              itemCount: rows.length,
              itemBuilder: (context, index) => row(rows[index]),
            ),
    );
  }

  Widget _buildSkeleton() {
    final fill = AppColorTokens.of(context).disabledBg;
    Widget box(double width, double height) => Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: fill, borderRadius: AppRadius.brPill),
    );
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
      itemCount: 8,
      itemBuilder: (_, _) => _row(
        leading: box(40, 40),
        body: Align(alignment: Alignment.centerLeft, child: box(120, 16)),
        trailing: box(72, 16),
      ),
    );
  }

  Widget _row({
    required Widget leading,
    required Widget body,
    required Widget trailing,
  }) => Padding(
    padding: EdgeInsets.symmetric(
      horizontal: AppSpacing.space8,
      vertical: AppSpacing.space6,
    ),
    child: Row(
      children: [
        leading,
        SizedBox(width: AppSpacing.space6),
        Expanded(child: body),
        SizedBox(width: AppSpacing.space4),
        trailing,
      ],
    ),
  );

  /// Sign and arrow carry the direction; color only repeats it.
  Widget _change(double value, String text) {
    final c = AppColorTokens.of(context);
    return Text(
      '${value >= 0 ? '▲ +' : '▼ -'}$text',
      style: AppTypography.footnote.copyWith(
        fontWeight: FontWeight.w600,
        color: c.textOnTintOf(value >= 0 ? c.success : c.danger, alpha: 0),
      ),
    );
  }

  Widget _buildMarket(PerpMarket m) {
    final c = AppColorTokens.of(context);
    final note = AppTypography.footnote.copyWith(color: c.textSecondary);
    return InkWell(
      onTap: () => showPerpMarketDetails(context, m),
      child: _row(
        leading: Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: c.brandSubtle,
            shape: BoxShape.circle,
          ),
          child: Text(
            m.symbol.isNotEmpty ? m.symbol.substring(0, 1) : '?',
            style: AppTypography.headline.copyWith(color: c.brandOnTint),
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${m.symbol}-PERP',
              style: AppTypography.headline.copyWith(color: c.textPrimary),
            ),
            Text(
              S
                  .of(context)
                  .g_ui_volume_interest(
                    '\$${_formatCompact(m.volume24h)}',
                    '\$${_formatCompact(m.openInterest * m.markPrice)}',
                  ),
              style: note,
            ),
          ],
        ),
        trailing: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              formatPerpPrice(m.markPrice),
              style: AppTypography.headline.copyWith(color: c.textPrimary),
            ),
            if (m.hasPriceChange)
              _change(
                m.priceChangePct,
                '${m.priceChangePct.abs().toStringAsFixed(2)}%',
              )
            else
              Text('—', style: note),
          ],
        ),
      ),
    );
  }

  Widget _buildPosition(PerpPosition p) {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    final side = p.isLong ? s.g_ui3_long : s.g_ui3_short;
    final pnl = p.unrealizedPnl;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space4,
      ),
      child: AppCard(
        padding: EdgeInsets.all(AppSpacing.space8),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: AppSpacing.space4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        p.symbol,
                        style: AppTypography.headline.copyWith(
                          color: c.textPrimary,
                        ),
                      ),
                      AppBadge(
                        label: '$side ${p.leverage.toStringAsFixed(1)}x',
                        tone: p.isLong
                            ? AppBadgeTone.success
                            : AppBadgeTone.danger,
                      ),
                    ],
                  ),
                ),
                _change(
                  pnl,
                  '\$${pnl.abs().toStringAsFixed(2)} (${p.pnlPercentage.abs().toStringAsFixed(2)}%)',
                ),
              ],
            ),
            SizedBox(height: AppSpacing.space6),
            _buildDetail(
              s.g_ui_position_size,
              '${p.size.abs().toStringAsFixed(4)} ${p.symbol}',
            ),
            _buildDetail(s.g_ui_entry_price, formatPerpPrice(p.entryPrice)),
            _buildDetail(
              s.g_ui_liquidation_price,
              formatPerpPrice(p.liquidationPrice),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetail(String label, String value) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: AppTypography.footnote.copyWith(color: c.textSecondary),
            ),
          ),
          Text(
            value,
            style: AppTypography.footnote.copyWith(
              fontWeight: FontWeight.w600,
              color: c.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrder(PerpOrder o) {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    return _row(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(color: c.disabledBg, shape: BoxShape.circle),
        child: Icon(
          o.isBuy ? Icons.arrow_upward : Icons.arrow_downward,
          color: c.textSecondary,
          size: 20,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${o.isBuy ? s.g_pred_buy : s.g_ui3_sell} ${o.symbol} × ${o.size}',
            style: AppTypography.headline.copyWith(color: c.textPrimary),
          ),
          Text(
            s.g_ui_limit_value(formatPerpPrice(o.price)),
            style: AppTypography.footnote.copyWith(color: c.textSecondary),
          ),
        ],
      ),
      trailing: IconButton(
        tooltip: s.g_ui_cancel_order,
        icon: Icon(Icons.close, size: 20, color: c.textSecondary),
        onPressed: () {
          // 撤单同样需要 Hyperliquid EIP-712 签名，未实现——如实提示。
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(s.g_key_perps_read_only)));
        },
      ),
    );
  }

  String _formatCompact(double value) {
    if (value >= 1e9) return '${(value / 1e9).toStringAsFixed(1)}B';
    if (value >= 1e6) return '${(value / 1e6).toStringAsFixed(1)}M';
    if (value >= 1e3) return '${(value / 1e3).toStringAsFixed(1)}K';
    return value.toStringAsFixed(0);
  }
}
