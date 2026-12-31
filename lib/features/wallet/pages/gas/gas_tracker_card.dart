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

  /// Names what the numbers are; when nothing loaded, says so and retries.
  Widget buildHeader() {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    if (!_isLoading && _gasData.isEmpty) {
      return AppCard(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.space8,
          AppSpacing.space2,
          AppSpacing.space4,
          AppSpacing.space2,
        ),
        child: Row(
          children: [
            Icon(Icons.cloud_off_outlined, color: c.textSecondary),
            SizedBox(width: AppSpacing.space6),
            Expanded(
              child: Text(
                s.g_key_5,
                style: AppTypography.subheadline.copyWith(color: c.textPrimary),
              ),
            ),
            TextButton(onPressed: _fetchAllGasData, child: Text(s.g_key_retry)),
          ],
        ),
      );
    }
    return Text(
      s.g_key_gas_auto_refresh('15'),
      style: AppTypography.footnote.copyWith(color: c.textSecondary),
    );
  }

  Widget buildNetworkCard(NetworkConfig network) {
    final data = _gasData[network.symbol];
    final history = _history[network.symbol] ?? const [];
    final hasAlert = _alertConfigs[network.symbol]?.enabled ?? false;
    final c = AppColorTokens.of(context);
    final footnote = AppTypography.footnote.copyWith(color: c.textSecondary);
    final details = [
      if (data?.baseFee != null)
        '${S.of(context).g_key_gas_base_fee} ${data!.baseFee!.toStringAsFixed(2)}',
      if (data?.priorityFee != null)
        '${S.of(context).g_key_gas_priority_fee} ${data!.priorityFee!.toStringAsFixed(2)}',
    ];

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space6),
      child: AppCard(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.space8,
          AppSpacing.space6,
          AppSpacing.space4,
          AppSpacing.space6,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _NetworkIcon(network: network, size: 72, iconSize: 40),
                SizedBox(width: AppSpacing.space6),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        network.name,
                        style: AppTypography.headline.copyWith(
                          color: c.textPrimary,
                        ),
                      ),
                      buildNetworkStatus(data?.gasPrice),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                if (data != null)
                  Text(
                    '${data.gasPrice.toStringAsFixed(2)} Gwei',
                    style: AppTypography.headline.copyWith(
                      color: c.textPrimary,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  )
                else if (_isLoading)
                  _skeletonBar(AppTouch.target * 2, AppSpacing.space8)
                else
                  Text(
                    '—',
                    style: AppTypography.headline.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
                AppTapArea(
                  onTap: () => _showAlertSheet(network),
                  tooltip: S.of(context).g_key_gas_alert,
                  child: Icon(
                    hasAlert
                        ? Icons.notifications_active
                        : Icons.notifications_none,
                    size: 20.0,
                    color: hasAlert ? c.brand : c.textSecondary,
                  ),
                ),
              ],
            ),
            if (details.isNotEmpty)
              Padding(
                padding: EdgeInsets.only(top: AppSpacing.space4),
                child: Wrap(
                  spacing: AppSpacing.space6,
                  children: [
                    for (final detail in details) Text(detail, style: footnote),
                  ],
                ),
              ),
            if (history.length >= 3) ...[
              SizedBox(height: AppSpacing.space4),
              buildSparkline(history),
            ],
            buildMempoolIndicator(network.symbol),
          ],
        ),
      ),
    );
  }

  Widget _skeletonBar(double width, double height) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: AppColorTokens.of(context).disabledBg,
      borderRadius: AppRadius.brSm,
    ),
  );

  Widget buildSparkline(List<double> history) {
    final minY = history.reduce((a, b) => a < b ? a : b);
    final maxY = history.reduce((a, b) => a > b ? a : b);
    final padding = (maxY - minY) * 0.1 + 0.5;
    final brand = AppColorTokens.of(context).brand;

    return Semantics(
      label: S.of(context).g_key_gas_price_trend,
      child: SizedBox(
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
                spots: [
                  for (final (i, value) in history.indexed)
                    FlSpot(i.toDouble(), value),
                ],
                isCurved: true,
                curveSmoothness: 0.3,
                color: brand,
                barWidth: 2,
                dotData: const FlDotData(show: false),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// The word carries the state; the dot only repeats it.
  Widget buildNetworkStatus(double? gasPrice) {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    if (gasPrice == null && _isLoading) {
      return Padding(
        padding: EdgeInsets.only(top: AppSpacing.space2),
        child: _skeletonBar(AppTouch.target, AppSpacing.space6),
      );
    }
    final (text, color) = switch (gasPrice) {
      null => (s.g_key_ens_unavailable, c.textTertiary),
      < 20 => (s.g_key_gas_network_idle, c.success),
      < 50 => (s.g_key_gas_network_normal, c.warning),
      _ => (s.g_key_gas_network_busy, c.danger),
    };
    return Row(
      children: [
        Icon(Icons.circle, size: AppSpacing.space4, color: color),
        SizedBox(width: AppSpacing.space2),
        Flexible(
          child: Text(
            text,
            style: AppTypography.footnote.copyWith(color: c.textSecondary),
          ),
        ),
      ],
    );
  }

  // ── Gas Prediction Card ──────────────────────────────────

  Widget buildGasPredictionCard() {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    final label = AppTypography.footnote.copyWith(color: c.textSecondary);
    Widget cell(String name, double? value) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(name, style: label),
          Text(
            value?.toStringAsFixed(1) ?? '—',
            style: AppTypography.subheadline.copyWith(color: c.textPrimary),
          ),
        ],
      ),
    );

    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${s.g_ui_gas_prediction} (Gwei)',
            style: AppTypography.headline.copyWith(color: c.textPrimary),
          ),
          for (final MapEntry(key: symbol, value: pred)
              in _gasPredictions.entries)
            Padding(
              padding: EdgeInsets.only(top: AppSpacing.space6),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      symbol,
                      style: AppTypography.subheadline.copyWith(
                        color: c.textPrimary,
                      ),
                    ),
                  ),
                  cell(s.g_key_gas_slow, pred.low),
                  cell(s.g_key_gas_standard, pred.medium),
                  cell(s.g_key_gas_fast, pred.high),
                ],
              ),
            ),
        ],
      ),
    );
  }

  // ── Mempool Indicator ──────────────────────────────────

  Widget buildMempoolIndicator(String symbol) {
    final data = _mempoolData[symbol];
    if (data == null) return const SizedBox.shrink();

    final subtitleColor = AppColorTokens.of(context).textSecondary;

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
            style: AppTypography.footnote.copyWith(color: subtitleColor),
          ),
          SizedBox(width: AppSpacing.space2),
          if (data.pendingCount != null)
            Text(
              '${_formatCount(data.pendingCount!)} ${S.of(context).g_key_t_2}',
              style: AppTypography.footnote.copyWith(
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
        style: AppTypography.footnote.copyWith(
          color: AppColorTokens.of(context).textSecondary,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
