// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/pages/portfolio/portfolio_models.dart';
import 'package:n42_wallet/features/widgets/image_network.dart'
    show ImageNetWork;
import 'package:n42_wallet/generated/l10n.dart';

// ─── Summary ──────────────────────────────────────────────────────────────────

/// Total value and its 24h change. [change] is null while nothing is priced.
class PortfolioSummary extends StatelessWidget {
  const PortfolioSummary({
    super.key,
    required this.totalValue,
    required this.change,
    required this.changePercent,
    required this.unpriced,
  });

  final double totalValue;
  final double? change;
  final double changePercent;

  /// Holdings without a price, which [totalValue] cannot include.
  final int unpriced;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    final change = this.change;
    final note = AppTypography.footnote.copyWith(color: c.textSecondary);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(s.g_portfolio_total, style: note),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            change == null ? '—' : fmtUsd(totalValue),
            style: AppTypography.hero.copyWith(
              color: c.textPrimary,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
        if (change != null)
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.space4,
            children: [
              Text(
                fmtPnl(change),
                style: AppTypography.headline.copyWith(color: c.textPrimary),
              ),
              AppBadge(
                label: fmtPercent(changePercent),
                tone: change >= 0 ? AppBadgeTone.success : AppBadgeTone.danger,
              ),
              Text(s.g_portfolio_24h, style: note),
            ],
          ),
        if (unpriced > 0)
          Padding(
            padding: EdgeInsets.only(top: AppSpacing.space4),
            child: Text(
              change == null
                  ? s.g_wallet_prices_unavailable
                  : s.g_wallet_prices_partial,
              style: note,
            ),
          ),
      ],
    );
  }
}

// ─── Allocation ───────────────────────────────────────────────────────────────

/// Donut and legend. Keeps the touched slice to itself, so a finger moving
/// over the chart never rebuilds the page.
class PortfolioAllocation extends StatefulWidget {
  const PortfolioAllocation({
    super.key,
    required this.records,
    required this.totalValue,
  });

  final List<CoinRecord> records;
  final double totalValue;

  @override
  State<PortfolioAllocation> createState() => _PortfolioAllocationState();
}

class _PortfolioAllocationState extends State<PortfolioAllocation> {
  static const _maxSlices = 8;
  int _touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final records = widget.records;
    final slices = [
      for (final (i, r) in records.take(_maxSlices).indexed)
        (r.symbol.toUpperCase(), r.value, portfolioSliceColors[i]),
      if (records.length > _maxSlices)
        (
          S.of(context).g_portfolio_others,
          records.skip(_maxSlices).fold(0.0, (sum, r) => sum + r.value),
          portfolioSliceColors.last,
        ),
    ];
    double share(double value) => value / widget.totalValue * 100;
    final touched = _touchedIndex >= 0 && _touchedIndex < slices.length
        ? slices[_touchedIndex]
        : null;

    return Column(
      children: [
        SizedBox(
          height: 208,
          child: Stack(
            alignment: Alignment.center,
            children: [
              RepaintBoundary(
                child: PieChart(
                  PieChartData(
                    sections: [
                      for (final (i, slice) in slices.indexed)
                        PieChartSectionData(
                          value: share(slice.$2),
                          color: slice.$3,
                          radius: i == _touchedIndex ? 28 : 22,
                          showTitle: false,
                        ),
                    ],
                    centerSpaceRadius: 74,
                    sectionsSpace: 2,
                    pieTouchData: PieTouchData(
                      touchCallback: (event, response) {
                        final index = event.isInterestedForInteractions
                            ? response?.touchedSection?.touchedSectionIndex ??
                                  -1
                            : -1;
                        if (index == _touchedIndex) return;
                        setState(() => _touchedIndex = index);
                      },
                    ),
                  ),
                ),
              ),
              // The label must not swallow touches meant for the donut.
              IgnorePointer(
                child: SizedBox(
                  width: 128,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Column(
                      children: [
                        Text(
                          touched?.$1 ?? S.of(context).g_portfolio_pie_total,
                          style: AppTypography.footnote.copyWith(
                            color: c.textSecondary,
                          ),
                        ),
                        Text(
                          fmtUsd(touched?.$2 ?? widget.totalValue),
                          style: AppTypography.headline.copyWith(
                            color: c.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: AppSpacing.space8),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: AppSpacing.space8,
          runSpacing: AppSpacing.space4,
          children: [
            for (final (i, slice) in slices.indexed)
              LegendItem(
                color: slice.$3,
                symbol: slice.$1,
                pct: share(slice.$2),
                isActive: i == _touchedIndex,
              ),
          ],
        ),
      ],
    );
  }
}

class LegendItem extends StatelessWidget {
  const LegendItem({
    super.key,
    required this.color,
    required this.symbol,
    required this.pct,
    required this.isActive,
  });

  final Color color;
  final String symbol;
  final double pct;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Text.rich(
      TextSpan(
        children: [
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Container(
              width: 8,
              height: 8,
              margin: EdgeInsetsDirectional.only(end: AppSpacing.space2),
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
          ),
          TextSpan(text: '$symbol ${pct.toStringAsFixed(1)}%'),
        ],
      ),
      style: AppTypography.footnote.copyWith(
        color: isActive ? c.textPrimary : c.textSecondary,
        fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
      ),
    );
  }
}

// ─── Coin logo ────────────────────────────────────────────────────────────────

class CoinLogo extends StatelessWidget {
  const CoinLogo({super.key, required this.url, required this.symbol});

  final String url;
  final String symbol;

  @override
  Widget build(BuildContext context) {
    const size = 40.0;
    final c = AppColorTokens.of(context);
    if (url.isEmpty) {
      return CircleAvatar(
        radius: size / 2,
        backgroundColor: c.disabledBg,
        child: Text(
          symbol.isEmpty ? '?' : symbol[0].toUpperCase(),
          textScaler: TextScaler.noScaling,
          style: AppTypography.headline.copyWith(color: c.textSecondary),
        ),
      );
    }
    return ClipOval(
      child: ImageNetWork(imageUrl: url, width: size, height: size),
    );
  }
}
