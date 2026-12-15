// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/features/wallet/pages/perps/perp_market_details_sheet.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
    setState(() => _loading = true);

    // Fetch markets, clearinghouse (positions+margin), and orders in parallel.
    // getClearinghouseState combines positions + margin in a single API call.
    final results = await Future.wait([
      HyperliquidService.getMarkets(),
      HyperliquidService.getClearinghouseState(widget.walletAddress),
      HyperliquidService.getOpenOrders(widget.walletAddress),
    ]);

    if (mounted) {
      final chState = results[1] as ClearinghouseState;
      setState(() {
        _markets = results[0] as List<PerpMarket>;
        _positions = chState.positions;
        _orders = results[2] as List<PerpOrder>;
        _margin = chState.margin;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          S.of(context).g_key_earn_perps,
          style: AppTypography.title.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColorTokens.of(context).textPrimary,
          ),
        ),
        backgroundColor: AppColorTokens.of(context).bgBase,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: S.of(context).g_key_bridge_refresh,
            icon: const Icon(Icons.refresh, size: 20),
            onPressed: _loadData,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space8,
              vertical: AppSpacing.space2,
            ),
            child: ListenableBuilder(
              listenable: _tabController,
              builder: (context, _) {
                final c = AppColorTokens.of(context);
                return SegmentedButton<int>(
                  segments: [
                    ButtonSegment(
                      value: 0,
                      label: Text(
                        S.of(context).g_ui_markets_count('${_markets.length}'),
                      ),
                    ),
                    ButtonSegment(
                      value: 1,
                      label: Text(
                        S
                            .of(context)
                            .g_ui_positions_count('${_positions.length}'),
                      ),
                    ),
                    ButtonSegment(
                      value: 2,
                      label: Text(
                        S.of(context).g_ui_orders_count('${_orders.length}'),
                      ),
                    ),
                  ],
                  selected: {_tabController.index},
                  showSelectedIcon: false,
                  onSelectionChanged: (selection) =>
                      _tabController.animateTo(selection.first),
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.resolveWith((states) {
                      return states.contains(WidgetState.selected)
                          ? c.brandFill
                          : c.bgSurface;
                    }),
                    foregroundColor: WidgetStateProperty.resolveWith((states) {
                      return states.contains(WidgetState.selected)
                          ? Colors.white
                          : c.textSubtitle;
                    }),
                    textStyle: WidgetStateProperty.all(
                      AppTypography.bodySm.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    side: WidgetStateProperty.all(BorderSide(color: c.border)),
                    padding: WidgetStateProperty.all(
                      EdgeInsets.symmetric(
                        horizontal: AppSpacing.space4,
                        vertical: AppSpacing.space4,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
      backgroundColor: AppColorTokens.of(context).bgBase,
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // 如实标注：本页仅只读行情/仓位/订单查询。下单需要 Hyperliquid
                // 专有的 EIP-712 action 签名，尚未实现——不摆无效的交易按钮。
                _buildReadOnlyBanner(),

                // Margin summary
                if (_margin != null) _buildMarginBar(_margin!),

                // Tab content
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildMarketsList(),
                      _buildPositionsList(),
                      _buildOrdersList(),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildReadOnlyBanner() {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        0,
      ),
      child: Container(
        padding: EdgeInsets.all(AppSpacing.space4),
        decoration: BoxDecoration(
          color: c.warning.withValues(alpha: 0.10),
          borderRadius: AppRadius.brMd,
          border: Border.all(color: c.warning.withValues(alpha: 0.28)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(AppSpacing.space2),
              decoration: BoxDecoration(
                color: c.warning.withValues(alpha: 0.16),
                borderRadius: AppRadius.brSm,
              ),
              child: Icon(
                Icons.visibility_outlined,
                size: ScreenUtil().setWidth(28),
                color: c.warning,
              ),
            ),
            SizedBox(width: AppSpacing.space4),
            Expanded(
              child: Text(
                S.of(context).g_key_perps_read_only,
                style: AppTypography.caption.copyWith(
                  color: c.warning,
                  height: 1.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMarginBar(MarginSummary margin) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.space6),
        decoration: BoxDecoration(
          color: AppColorTokens.of(context).bgSurface,
          borderRadius: AppRadius.brXl,
          border: Border.all(
            color: AppColorTokens.of(context).border.withValues(alpha: 0.6),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: _buildMarginItem(
                S.of(context).g_key_dapp_connect_account,
                '\$${margin.accountValue.toStringAsFixed(2)}',
              ),
            ),
            _buildMarginDivider(),
            Expanded(
              child: _buildMarginItem(
                S.of(context).g_key_loyalty_used,
                '\$${margin.totalMarginUsed.toStringAsFixed(2)}',
              ),
            ),
            _buildMarginDivider(),
            Expanded(
              child: _buildMarginItem(
                S.of(context).g_ui_free_margin,
                '\$${margin.freeMargin.toStringAsFixed(2)}',
              ),
            ),
            _buildMarginDivider(),
            Expanded(
              child: _buildMarginItem(
                S.of(context).g_ui_margin_utilization,
                '${margin.marginUtilization.toStringAsFixed(1)}%',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMarginDivider() {
    return Container(
      width: 1,
      height: AppSpacing.space12,
      color: AppColorTokens.of(context).border.withValues(alpha: 0.6),
    );
  }

  Widget _buildMarginItem(String label, String value) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.captionSm.copyWith(
            color: AppColorTokens.of(context).textSubtitle,
          ),
        ),
        SizedBox(height: AppSpacing.space2),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            value,
            style: AppTypography.headline.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMarketsList() {
    return ListView.builder(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space8,
      ),
      itemCount: _markets.length,
      itemBuilder: (context, index) {
        final m = _markets[index];
        final isPositive = m.priceChangePct >= 0;
        final c = AppColorTokens.of(context);
        final changeColor = isPositive ? c.success : c.danger;
        return Padding(
          padding: EdgeInsets.only(bottom: AppSpacing.space4),
          child: Material(
            color: c.bgSurface,
            borderRadius: AppRadius.brLg,
            child: InkWell(
              onTap: () => showPerpMarketDetails(context, m),
              borderRadius: AppRadius.brLg,
              child: Padding(
                padding: EdgeInsets.all(AppSpacing.space6),
                child: Row(
                  children: [
                    // Brand-tinted circular badge with the coin initial.
                    Container(
                      width: ScreenUtil().setWidth(44),
                      height: ScreenUtil().setWidth(44),
                      decoration: BoxDecoration(
                        color: c.brand.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        m.symbol.isNotEmpty ? m.symbol.substring(0, 1) : '?',
                        style: AppTypography.bodyStrong.copyWith(
                          color: c.brandOnTint,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    SizedBox(width: AppSpacing.space4),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${m.symbol}-PERP',
                            style: AppTypography.bodyStrong.copyWith(
                              color: c.textPrimary,
                            ),
                          ),
                          SizedBox(height: AppSpacing.space2),
                          Text(
                            S
                                .of(context)
                                .g_ui_volume_interest(
                                  '\$${_formatCompact(m.volume24h)}',
                                  '\$${_formatCompact(m.openInterest * m.markPrice)}',
                                ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.captionSm.copyWith(
                              color: c.textSubtitle,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: AppSpacing.space4),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            '\$${m.markPrice.toStringAsFixed(2)}',
                            style: AppTypography.headline.copyWith(
                              color: c.textPrimary,
                            ),
                          ),
                        ),
                        SizedBox(height: AppSpacing.space2),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSpacing.space2,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: changeColor.withValues(alpha: 0.12),
                            borderRadius: AppRadius.brSm,
                          ),
                          child: Text(
                            '${isPositive ? '+' : ''}${m.priceChangePct.toStringAsFixed(2)}%',
                            style: AppTypography.caption.copyWith(
                              fontWeight: FontWeight.w600,
                              color: changeColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPositionsList() {
    if (_positions.isEmpty) {
      return _buildEmptyState(
        Icons.show_chart,
        S.of(context).g_ui_no_positions,
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(AppSpacing.space2),
      itemCount: _positions.length,
      itemBuilder: (context, index) {
        final p = _positions[index];
        final isProfitable = p.unrealizedPnl >= 0;
        final c = AppColorTokens.of(context);
        final side = p.isLong
            ? S.of(context).g_ui3_long
            : S.of(context).g_ui3_short;
        return Container(
          margin: EdgeInsets.only(bottom: ScreenUtil().setWidth(8)),
          padding: EdgeInsets.all(AppSpacing.space4),
          decoration: BoxDecoration(
            color: AppColorTokens.of(context).bgSurface,
            borderRadius: AppRadius.brMd,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.space4,
                      vertical: AppSpacing.space2,
                    ),
                    decoration: BoxDecoration(
                      color: (p.isLong ? c.success : c.danger).withValues(
                        alpha: 0.15,
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '$side ${p.leverage.toStringAsFixed(1)}x',
                      style: AppTypography.caption.copyWith(
                        fontWeight: FontWeight.w600,
                        color: p.isLong ? c.success : c.danger,
                      ),
                    ),
                  ),
                  SizedBox(width: AppSpacing.space2),
                  Text(
                    p.symbol,
                    style: AppTypography.body.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColorTokens.of(context).textPrimary,
                    ),
                  ),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '${isProfitable ? '+' : ''}\$${p.unrealizedPnl.toStringAsFixed(2)}',
                        style: AppTypography.bodySm.copyWith(
                          fontWeight: FontWeight.w600,
                          color: isProfitable ? c.success : c.danger,
                        ),
                      ),
                      Text(
                        '${isProfitable ? '+' : ''}${p.pnlPercentage.toStringAsFixed(2)}%',
                        style: AppTypography.caption.copyWith(
                          color: isProfitable ? c.success : c.danger,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: AppSpacing.space2),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildPosDetail(
                    S.of(context).g_ui_position_size,
                    p.size.abs().toStringAsFixed(4),
                  ),
                  _buildPosDetail(
                    S.of(context).g_ui_entry_price,
                    '\$${p.entryPrice.toStringAsFixed(2)}',
                  ),
                  _buildPosDetail(
                    S.of(context).g_ui_liquidation_price,
                    '\$${p.liquidationPrice.toStringAsFixed(2)}',
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPosDetail(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: AppTypography.captionSm.copyWith(
            color: AppColorTokens.of(context).textSubtitle,
          ),
        ),
        Text(
          value,
          style: AppTypography.caption.copyWith(
            color: AppColorTokens.of(context).textPrimary,
          ),
        ),
      ],
    );
  }

  Widget _buildOrdersList() {
    if (_orders.isEmpty) {
      return _buildEmptyState(
        Icons.receipt_long_outlined,
        S.of(context).g_ui_no_orders,
      );
    }

    return ListView.builder(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space8,
      ),
      itemCount: _orders.length,
      itemBuilder: (context, index) {
        final o = _orders[index];
        final c = AppColorTokens.of(context);
        final sideColor = o.isBuy ? c.success : c.danger;
        final side = o.isBuy
            ? S.of(context).g_pred_buy
            : S.of(context).g_ui3_sell;
        return Padding(
          padding: EdgeInsets.only(bottom: AppSpacing.space4),
          child: Container(
            padding: EdgeInsets.all(AppSpacing.space6),
            decoration: BoxDecoration(
              color: c.bgSurface,
              borderRadius: AppRadius.brLg,
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(AppSpacing.space4),
                  decoration: BoxDecoration(
                    color: sideColor.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    o.isBuy ? Icons.arrow_upward : Icons.arrow_downward,
                    color: sideColor,
                    size: ScreenUtil().setWidth(22),
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$side ${o.symbol} × ${o.size}',
                        style: AppTypography.bodyStrong.copyWith(
                          color: c.textPrimary,
                        ),
                      ),
                      SizedBox(height: AppSpacing.space2),
                      Text(
                        S
                            .of(context)
                            .g_ui_limit_value(
                              '\$${o.price.toStringAsFixed(2)}',
                            ),
                        style: AppTypography.captionSm.copyWith(
                          color: c.textSubtitle,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: S.of(context).g_ui_cancel_order,
                  icon: Icon(Icons.close, size: 18, color: c.danger),
                  onPressed: () {
                    // 撤单同样需要 Hyperliquid EIP-712 签名，未实现——如实提示。
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(S.of(context).g_key_perps_read_only),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildEmptyState(IconData icon, String message) {
    final c = AppColorTokens.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(AppSpacing.space6),
            decoration: BoxDecoration(
              color: c.brand.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: ScreenUtil().setWidth(48),
              color: c.textSubtitle,
            ),
          ),
          SizedBox(height: AppSpacing.space4),
          Text(
            message,
            style: AppTypography.bodySm.copyWith(color: c.textSubtitle),
          ),
        ],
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
