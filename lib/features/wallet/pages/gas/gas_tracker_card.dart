// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

part of 'gas_tracker_page.dart';

extension _GasTrackerCardBuilders on _GasTrackerPageState {
  /// Text-safe shade of a chain / status [hue] on its light tint over the
  /// card (raw hues such as BNB yellow or system green are ~2:1 as text).
  Color _hueText(Color hue) => AppContrast.ensure(hue, [
    Color.alphaBlend(hue.withAlpha(40), AppColorTokens.of(context).bgSurface),
  ], darken: Theme.of(context).brightness != Brightness.dark);

  Widget buildHeader() {
    final blueColor = AppColorTokens.of(context).brand;
    return Container(
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [blueColor.withAlpha(30), blueColor.withAlpha(10)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppRadius.brMd,
      ),
      child: Row(
        children: [
          Icon(
            Icons.local_gas_station_rounded,
            size: AppSpacing.space12,
            color: blueColor,
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S.of(context).g_key_gas_realtime_prices,
                  style: AppTypography.body.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColorTokens.of(context).textPrimary,
                  ),
                ),
                SizedBox(height: AppSpacing.space2),
                Text(
                  S.of(context).g_key_gas_auto_refresh('15'),
                  style: AppTypography.caption.copyWith(
                    color: AppColorTokens.of(context).textSubtitle,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildNetworkCard(NetworkConfig network) {
    final data = _gasData[network.symbol];
    final history = _history[network.symbol] ?? [];
    final hasAlert = _alertConfigs[network.symbol]?.enabled ?? false;
    final subtitleColor = AppColorTokens.of(context).textSubtitle;

    return Container(
      margin: EdgeInsets.only(bottom: AppSpacing.space4),
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).bgSurface,
        borderRadius: AppRadius.brMd,
        border: Border.all(color: network.color.withAlpha(50), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _NetworkIcon(network: network, size: 44, iconSize: 24),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      network.name,
                      style: AppTypography.body.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColorTokens.of(context).textPrimary,
                      ),
                    ),
                    Text(
                      network.symbol,
                      style: AppTypography.caption.copyWith(
                        color: subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
              AppTapArea(
                onTap: () => _showAlertSheet(network),
                tooltip: S.of(context).g_key_gas_alert,
                child: Icon(
                  hasAlert
                      ? Icons.notifications_active
                      : Icons.notifications_none,
                  size: 18.0,
                  color: hasAlert ? network.color : subtitleColor,
                ),
              ),
              SizedBox(width: AppSpacing.space2),
              buildNetworkStatus(data?.gasPrice),
            ],
          ),
          SizedBox(height: AppSpacing.space4),
          if (data != null) ...[
            buildGasRow(
              S.of(context).g_key_t_17,
              '${data.gasPrice.toStringAsFixed(2)} Gwei',
              network.color,
            ),
            if (data.baseFee != null)
              buildGasRow(
                S.of(context).g_key_gas_base_fee,
                '${data.baseFee!.toStringAsFixed(2)} Gwei',
                network.color.withAlpha(180),
              ),
            if (data.priorityFee != null)
              buildGasRow(
                S.of(context).g_key_gas_priority_fee,
                '${data.priorityFee!.toStringAsFixed(2)} Gwei',
                network.color.withAlpha(180),
              ),
          ] else
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
                child: Text(
                  _isLoading
                      ? S.of(context).g_key_106
                      : S.of(context).g_key_ens_unavailable,
                  style: AppTypography.caption.copyWith(color: subtitleColor),
                ),
              ),
            ),
          if (history.length >= 3) ...[
            SizedBox(height: AppSpacing.space4),
            buildSparkline(history, network),
          ],
          buildMempoolIndicator(network.symbol),
        ],
      ),
    );
  }

  Widget buildSparkline(List<double> history, NetworkConfig network) {
    final minY = history.reduce((a, b) => a < b ? a : b);
    final maxY = history.reduce((a, b) => a > b ? a : b);
    final padding = (maxY - minY) * 0.1 + 0.5;
    final subtitleColor = AppColorTokens.of(context).textSubtitle;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.show_chart, size: 14.0, color: subtitleColor),
            SizedBox(width: AppSpacing.space2),
            Flexible(
              child: Text(
                S.of(context).g_key_gas_price_trend,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.caption.copyWith(color: subtitleColor),
              ),
            ),
            const Spacer(),
            Text(
              '${history.last.toStringAsFixed(1)} Gwei',
              style: AppTypography.caption.copyWith(
                fontWeight: FontWeight.w600,
                color: _hueText(network.color),
              ),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.space2),
        SizedBox(
          height: 40.0,
          child: LineChart(
            LineChartData(
              minY: minY - padding,
              maxY: maxY + padding,
              gridData: const FlGridData(show: false),
              titlesData: const FlTitlesData(show: false),
              borderData: FlBorderData(show: false),
              lineTouchData: const LineTouchData(enabled: false),
              lineBarsData: [
                LineChartBarData(
                  spots: history
                      .asMap()
                      .entries
                      .map((e) => FlSpot(e.key.toDouble(), e.value))
                      .toList(),
                  isCurved: true,
                  curveSmoothness: 0.3,
                  color: network.color,
                  barWidth: 2,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(
                    show: true,
                    color: network.color.withAlpha(25),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget buildGasRow(String label, String value, Color color) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTypography.caption.copyWith(
              color: AppColorTokens.of(context).textSubtitle,
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space4,
              vertical: AppSpacing.space2,
            ),
            decoration: BoxDecoration(
              color: color.withAlpha(20),
              borderRadius: AppRadius.brSm,
            ),
            child: Text(
              value,
              style: AppTypography.caption.copyWith(
                fontWeight: FontWeight.w600,
                color: _hueText(color),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildNetworkStatus(double? gasPrice) {
    final c = AppColorTokens.of(context);
    final (statusText, statusColor) = switch (gasPrice) {
      null => ('...', c.textTertiary),
      < 20 => (S.of(context).g_key_gas_network_idle, c.success),
      < 50 => (S.of(context).g_key_gas_network_normal, c.warning),
      _ => (S.of(context).g_key_gas_network_busy, c.danger),
    };

    return Container(
      constraints: BoxConstraints(maxWidth: 70.0),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space4,
        vertical: AppSpacing.space2,
      ),
      decoration: BoxDecoration(
        color: statusColor.withAlpha(20),
        borderRadius: AppRadius.brMd,
      ),
      child: Text(
        statusText,
        style: AppTypography.caption.copyWith(
          fontWeight: FontWeight.w600,
          color: _hueText(statusColor),
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        textAlign: TextAlign.center,
      ),
    );
  }

  // ── Gas Prediction Card ──────────────────────────────────

  Widget buildGasPredictionCard() {
    final c = AppColorTokens.of(context);
    final textColor = c.textPrimary;

    return Container(
      padding: EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        color: c.bgSurface,
        borderRadius: BorderRadius.circular(AppSpacing.space4),
        border: Border.all(color: c.warning.withAlpha(50), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.auto_graph, size: 18.0, color: c.warning),
              SizedBox(width: AppSpacing.space2),
              Text(
                S.of(context).g_ui_gas_prediction,
                style: AppTypography.bodyStrong.copyWith(color: textColor),
              ),
            ],
          ),
          SizedBox(height: 6.0),
          ..._gasPredictions.entries.map((entry) {
            final symbol = entry.key;
            final pred = entry.value;
            return Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.space2),
              child: Row(
                children: [
                  Text(
                    symbol,
                    style: AppTypography.caption.copyWith(
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                  SizedBox(width: 6.0),
                  if (pred.low != null)
                    _predBadge(
                      S.of(context).g_key_gas_slow,
                      pred.low!,
                      c.success,
                    ),
                  SizedBox(width: AppSpacing.space2),
                  if (pred.medium != null)
                    _predBadge(
                      S.of(context).g_key_gas_standard,
                      pred.medium!,
                      c.warning,
                    ),
                  SizedBox(width: AppSpacing.space2),
                  if (pred.high != null)
                    _predBadge(
                      S.of(context).g_key_gas_fast,
                      pred.high!,
                      c.danger,
                    ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _predBadge(String label, double value, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space2,
        vertical: 2.0,
      ),
      decoration: BoxDecoration(
        color: color.withAlpha(20),
        borderRadius: BorderRadius.circular(AppSpacing.space2),
      ),
      child: Text(
        '$label: ${value.toStringAsFixed(1)}',
        style: AppTypography.captionSm.copyWith(
          fontWeight: FontWeight.w600,
          color: _hueText(color),
        ),
      ),
    );
  }

  // ── Mempool Indicator ──────────────────────────────────

  Widget buildMempoolIndicator(String symbol) {
    final data = _mempoolData[symbol];
    if (data == null) return const SizedBox.shrink();

    final subtitleColor = AppColorTokens.of(context).textSubtitle;

    return Padding(
      padding: EdgeInsets.only(top: AppSpacing.space2),
      child: Row(
        children: [
          Icon(Icons.pending_actions, size: 14.0, color: subtitleColor),
          SizedBox(width: AppSpacing.space2),
          Text(
            data.nodeOnly
                ? '${S.of(context).g_ui_mempool} · ${S.of(context).g_mining_key83}'
                : S.of(context).g_ui_mempool,
            style: AppTypography.caption.copyWith(color: subtitleColor),
          ),
          SizedBox(width: AppSpacing.space2),
          if (data.pendingCount != null)
            Text(
              '${_formatCount(data.pendingCount!)} ${S.of(context).g_key_t_2}',
              style: AppTypography.caption.copyWith(
                color: _hueText(data.congestionColor),
              ),
            ),
          const Spacer(),
          if (!data.nodeOnly)
            Container(
              width: 30.0,
              height: AppSpacing.space2,
              decoration: BoxDecoration(
                color: data.congestionColor.withAlpha(40),
                borderRadius: BorderRadius.circular(2.0),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: _congestionFraction(data.congestionLevel),
                child: Container(
                  decoration: BoxDecoration(
                    color: data.congestionColor,
                    borderRadius: BorderRadius.circular(2.0),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000) return '${(count / 1000).toStringAsFixed(1)}K';
    return count.toString();
  }

  double _congestionFraction(String? level) => switch (level) {
    'low' => 0.3,
    'medium' => 0.6,
    'high' => 1.0,
    _ => 0.1,
  };

  Widget buildFooter() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space2),
      child: Text(
        S.of(context).g_key_gas_footer,
        style: AppTypography.caption.copyWith(
          color: AppColorTokens.of(context).textSubtitle,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
