import 'package:n42_wallet/generated/l10n.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/features/wallet/api/market_api.dart';
import 'package:n42_wallet/features/wallet/pages/market/market_coin_info.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

/// 迷你市场数据预览卡片 — 嵌入币种详情页 WalletChainInfo
///
/// 显示 7 天 sparkline、24h 涨跌百分比、Market Cap 和 24h Volume。
/// 点击跳转完整的 MarketCoinInfo 页面。
class WalletCoinMarketPreview extends StatefulWidget {
  final String geckoId;
  final double priceChange24h;
  final Map<String, dynamic> marketInfo;

  const WalletCoinMarketPreview({
    super.key,
    required this.geckoId,
    required this.priceChange24h,
    required this.marketInfo,
  });

  @override
  State<WalletCoinMarketPreview> createState() =>
      _WalletCoinMarketPreviewState();
}

class _WalletCoinMarketPreviewState extends State<WalletCoinMarketPreview> {
  List<double> _prices = [];
  bool _loading = true;
  int _chartRequestId = 0;

  @override
  void initState() {
    super.initState();
    _fetchChart();
  }

  @override
  void didUpdateWidget(covariant WalletCoinMarketPreview oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.geckoId != widget.geckoId) {
      _prices = [];
      _loading = true;
      _fetchChart();
    }
  }

  Future<void> _fetchChart() async {
    final requestId = ++_chartRequestId;
    final geckoId = widget.geckoId.trim();
    if (geckoId.isEmpty) {
      if (mounted && requestId == _chartRequestId) {
        setState(() {
          _prices = [];
          _loading = false;
        });
      }
      return;
    }
    try {
      final data = await MarketApi().getMarketChart(geckoId, days: 7);
      if (mounted && requestId == _chartRequestId) {
        setState(() {
          _prices = data['prices'] ?? [];
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted && requestId == _chartRequestId) {
        setState(() {
          _prices = [];
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final trendColor = widget.priceChange24h >= 0 ? c.success : c.danger;
    // The card keeps one height while the chart loads, so the transactions
    // below it do not jump. A failed chart only hides the line.
    final Widget chart = _loading
        ? DecoratedBox(
            decoration: BoxDecoration(
              color: c.disabledBg,
              borderRadius: AppRadius.brMd,
            ),
          )
        : _prices.length < 2
        ? const SizedBox.shrink()
        : RepaintBoundary(child: _buildSparkline(trendColor));

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      child: AppCard(
        onTap: _navigateToMarketCoinInfo,
        padding: EdgeInsets.all(AppSpacing.space8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    S.of(context).g_ui_view_market,
                    style: AppTypography.headline.copyWith(
                      color: c.textPrimary,
                    ),
                  ),
                ),
                _buildChangeBadge(),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: c.textSecondary,
                ),
              ],
            ),
            if (_loading || _prices.length >= 2) ...[
              SizedBox(height: AppSpacing.space6),
              SizedBox(height: 40, width: double.infinity, child: chart),
            ],
            SizedBox(height: AppSpacing.space6),
            _buildMetricsRow(c.textSecondary, c.textPrimary),
          ],
        ),
      ),
    );
  }

  Widget _buildSparkline(Color trendColor) {
    final minY = _prices.reduce((a, b) => a < b ? a : b);
    final maxY = _prices.reduce((a, b) => a > b ? a : b);
    final padding = (maxY - minY) * 0.1 + 0.001;

    return LineChart(
      LineChartData(
        minY: minY - padding,
        maxY: maxY + padding,
        gridData: const FlGridData(show: false),
        titlesData: const FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineTouchData: const LineTouchData(enabled: false),
        lineBarsData: [
          LineChartBarData(
            spots: _prices
                .asMap()
                .entries
                .map((e) => FlSpot(e.key.toDouble(), e.value))
                .toList(),
            isCurved: true,
            curveSmoothness: 0.3,
            color: trendColor,
            barWidth: 1.5,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: trendColor.withAlpha(20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChangeBadge() {
    final sign = widget.priceChange24h >= 0 ? '+' : '';
    return AppBadge(
      label: '$sign${widget.priceChange24h.toStringAsFixed(2)}%',
      tone: widget.priceChange24h >= 0
          ? AppBadgeTone.success
          : AppBadgeTone.danger,
    );
  }

  Widget _buildMetricsRow(Color subtitleColor, Color textColor) {
    final marketCap = widget.marketInfo['market_cap'];
    final volume24h = widget.marketInfo['volume_24h'];

    return Wrap(
      spacing: AppSpacing.space12,
      runSpacing: AppSpacing.space4,
      children: [
        if (marketCap != null)
          _buildMetric(
            S.of(context).g_key_m_2,
            _formatLargeNumber(marketCap),
            subtitleColor,
            textColor,
          ),
        if (volume24h != null)
          _buildMetric(
            S.of(context).g_ui_volume_24h,
            _formatLargeNumber(volume24h),
            subtitleColor,
            textColor,
          ),
      ],
    );
  }

  Widget _buildMetric(
    String label,
    String value,
    Color labelColor,
    Color valueColor,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.footnote.copyWith(color: labelColor)),
        Text(
          value,
          style: AppTypography.subheadline.copyWith(color: valueColor),
        ),
      ],
    );
  }

  String _formatLargeNumber(dynamic value) {
    final num v;
    if (value is num) {
      v = value;
    } else if (value is String) {
      v = num.tryParse(value) ?? 0;
    } else {
      return '—';
    }
    if (v <= 0) return '—';
    if (v >= 1e12) return '\$${(v / 1e12).toStringAsFixed(2)}T';
    if (v >= 1e9) return '\$${(v / 1e9).toStringAsFixed(2)}B';
    if (v >= 1e6) return '\$${(v / 1e6).toStringAsFixed(2)}M';
    if (v >= 1e3) return '\$${(v / 1e3).toStringAsFixed(1)}K';
    return '\$${v.toStringAsFixed(2)}';
  }

  void _navigateToMarketCoinInfo() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => MarketCoinInfo(widget.marketInfo)),
    );
  }
}
