import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import 'package:n42_wallet/features/utils/regular.dart';
import 'package:n42_wallet/features/wallet/models/portfolio_trade.dart';
import 'package:n42_wallet/features/wallet/widgets/about_show_dialog.dart';
import 'package:n42_wallet/generated/l10n.dart';

import 'market_coin_info_helpers.dart';
import 'market_coin_info_widgets.dart';

Widget buildCoinInfoHeader(
  BuildContext context, {
  required Map<String, dynamic> coin,
  required int rank,
  String? updatedLabel,
  required bool alertActive,
  required bool inWatchlist,
  required VoidCallback onBack,
  required VoidCallback onAlertTap,
  required VoidCallback onWatchlistTap,
}) {
  final colors = AppColorTokens.of(context);
  final textColor = colors.textPrimary;
  final subColor = colors.textSecondary;
  // >=44.0（44dp 触控红线）
  final touchSize = AppTouch.target;
  final symbol = (coin['coin'] ?? '').toString().toUpperCase();
  final name = (coin['name'] ?? '').toString();
  final subtitle = <String>[if (rank > 0) '#$rank', ?updatedLabel].join(' · ');

  Widget circleButton({
    required String tooltip,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return AppTapArea(
      onTap: onTap,
      tooltip: tooltip,
      customBorder: const CircleBorder(),
      child: Icon(icon, size: 24, color: color),
    );
  }

  return ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 56),
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
      child: Row(
        children: [
          AppTapArea(
            onTap: onBack,
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: touchSize,
              height: touchSize,
              child: Icon(Icons.arrow_back_ios, color: textColor, size: 22),
            ),
          ),
          SizedBox(width: AppSpacing.space2),
          CoinInfoAvatar(
            imageUrl: coin['image']?.toString() ?? '',
            symbol: symbol,
            size: 32,
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        symbol,
                        style: AppTypography.headline.copyWith(
                          color: textColor,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (name.isNotEmpty) ...[
                      SizedBox(width: AppSpacing.space2),
                      Flexible(
                        child: Text(
                          name,
                          style: AppTypography.footnote.copyWith(
                            color: subColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ],
                ),
                if (subtitle.isNotEmpty)
                  Text(
                    subtitle,
                    style: AppTypography.footnote.copyWith(color: subColor),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          SizedBox(width: AppSpacing.space2),
          circleButton(
            tooltip: S.of(context).g_alert_set,
            icon: alertActive
                ? Icons.notifications_active_rounded
                : Icons.notifications_none_rounded,
            color: alertActive ? colors.brand : textColor,
            onTap: onAlertTap,
          ),
          SizedBox(width: AppSpacing.space2),
          circleButton(
            tooltip: S.of(context).g_market_watchlist,
            icon: inWatchlist ? Icons.star_rounded : Icons.star_outline_rounded,
            color: inWatchlist ? AppColorTokens.highlight : textColor,
            onTap: onWatchlistTap,
          ),
        ],
      ),
    ),
  );
}

// ─── price section ─────────────────────────────────────────────────────────

Widget buildCoinPriceSection(
  BuildContext context, {
  required Map<String, dynamic> coin,
  required double? priceChange24h,
  required double high24h,
  required double low24h,
  required Regular regular,
}) {
  final colors = AppColorTokens.of(context);
  final isUp = (priceChange24h ?? 0) >= 0;
  final price = toDouble(coin['price']);
  final pctColor = priceChange24h == null
      ? colors.textSecondary
      : (isUp ? colors.success : colors.danger);
  final rangeStyle = AppTypography.footnote.copyWith(
    color: colors.textSecondary,
  );
  // Without a price the marker would claim the coin trades at its low.
  final hasRange = price > 0 && high24h > 0 && low24h > 0 && high24h >= low24h;
  final progress = hasRange
      ? ((price - low24h) / (high24h - low24h)).clamp(0.0, 1.0)
      : 0.0;

  return Padding(
    padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: AppSpacing.space6,
          children: [
            Text(
              price > 0 ? '\$${fmtPrice(price)}' : '—',
              style: AppTypography.displayXl.copyWith(
                color: colors.textPrimary,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            if (priceChange24h != null)
              AppBadge(
                label:
                    '${isUp ? '+' : ''}${regular.formartNum(priceChange24h, 2, isCrop: true)}%',
                tone: isUp ? AppBadgeTone.success : AppBadgeTone.danger,
              ),
          ],
        ),
        if (hasRange) ...[
          SizedBox(height: AppSpacing.space6),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: AppSpacing.space6,
            children: [
              Text(
                '${S.of(context).g_market_low_24h} \$${fmtPrice(low24h)}',
                style: rangeStyle,
              ),
              Text(
                '${S.of(context).g_market_high_24h} \$${fmtPrice(high24h)}',
                style: rangeStyle,
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space2),
          LayoutBuilder(
            builder: (context, constraints) {
              final maxLeft = (constraints.maxWidth - 10).clamp(0.0, 1.0e9);
              final left = (progress * maxLeft).toDouble();
              return SizedBox(
                height: 10,
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    Container(
                      height: 4,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: colors.disabledBg,
                        borderRadius: AppRadius.brPill,
                      ),
                    ),
                    Positioned(
                      left: left,
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: pctColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ],
    ),
  );
}

// ─── portfolio P&L card ────────────────────────────────────────────────────

Widget buildPnlCard(
  BuildContext context, {
  required List<PortfolioTrade> trades,
  required Map<String, dynamic> coin,
  required VoidCallback onAddTrade,
}) {
  final colors = AppColorTokens.of(context);
  final textColor = colors.textPrimary;
  final subColor = colors.textSecondary;
  final accentColor = colors.brandOnTint;
  final s = S.of(context);

  final summary = CoinPnlSummary(trades);
  final currentPrice = toDouble(coin['price']);
  final pnlUsd = summary.pnlUsd(currentPrice);
  final pnlPct = summary.pnlPct(currentPrice);
  // No market price: the result is unknown, not a total loss.
  final hasPrice = currentPrice > 0;
  final sign = pnlUsd >= 0 ? '+' : '-';
  final pnlColor = !hasPrice
      ? subColor
      : (pnlUsd >= 0 ? colors.success : colors.danger);

  return Padding(
    padding: EdgeInsets.fromLTRB(
      AppSpacing.space8,
      AppSpacing.space12,
      AppSpacing.space8,
      0,
    ),
    child: AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: coinInfoSectionTitle(context, s.g_pnl_cost_basis),
              ),
              AppTapArea(
                tooltip: S.of(context).g_key_159,
                onTap: onAddTrade,
                child: Icon(
                  Icons.add_circle_outline,
                  color: accentColor,
                  size: 24,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space4),
          // Cells wrap instead of cutting an amount off.
          Wrap(
            spacing: AppSpacing.space12,
            runSpacing: AppSpacing.space6,
            children: [
              pnlStat(
                s.g_pnl_avg_cost,
                '\$${fmtPrice(summary.avgCost)}',
                textColor,
                subColor,
              ),
              pnlStat(
                s.g_pnl_quantity,
                fmtQty(summary.totalQty),
                textColor,
                subColor,
              ),
              pnlStat(
                s.g_pnl_unrealized,
                hasPrice
                    ? '$sign\$${fmtPrice(pnlUsd.abs())}  ${fmtPct(pnlPct)}'
                    : '— ${s.g_wallet_prices_unavailable}',
                pnlColor,
                subColor,
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

// ─── period selector ───────────────────────────────────────────────────────

Widget buildPeriodSelector(
  BuildContext context, {
  required int selectedIndex,
  required ValueChanged<int> onChanged,
}) {
  return Padding(
    padding: EdgeInsets.fromLTRB(
      AppSpacing.space8,
      AppSpacing.space6,
      AppSpacing.space8,
      0,
    ),
    child: CoinInfoSegments(
      expand: true,
      labels: periodLabels,
      itemKeys: [
        for (final label in periodLabels)
          ValueKey<String>('coin_period_$label'),
      ],
      selectedIndex: selectedIndex,
      onChanged: onChanged,
    ),
  );
}

// ─── market stats card ─────────────────────────────────────────────────────

Widget buildMarketStatsCard(
  BuildContext context, {
  required Map<String, dynamic> coin,
  required double fdv,
  required int rank,
  required double pct7d,
  required double pct30d,
  required Regular regular,
}) {
  final s = S.of(context);
  final symbol = (coin['coin'] ?? '').toString().toUpperCase();
  final marketCap = toDouble(coin['market_cap']);
  final volume24h = toDouble(coin['volume_24h']);
  final totalSup = toDouble(coin['total_supply']);
  final circSup = toDouble(coin['circulating_supply']);

  final totalText = totalSup > 0
      ? '${regular.getMoneyAbbreviation(totalSup)} $symbol'
      : '—';
  final circRatio = totalSup > 0 ? (circSup / totalSup).clamp(0.0, 1.0) : null;
  final perf = <String>[
    if (pct7d != 0) '7D ${fmtPct(pct7d)}',
    if (pct30d != 0) '30D ${fmtPct(pct30d)}',
  ];
  final fdvCaption = <String>[if (rank > 0) '#$rank', ...perf].join(' · ');

  return coinInfoCard(
    context,
    child: Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: coinInfoMetricCard(
                context,
                label: s.g_key_m_2,
                value: marketCap > 0
                    ? '\$${regular.getMoneyAbbreviation(marketCap)}'
                    : '—',
              ),
            ),
            SizedBox(width: AppSpacing.space4),
            Expanded(
              child: coinInfoMetricCard(
                context,
                label: s.g_key_m_3,
                value: volume24h > 0
                    ? '\$${regular.getMoneyAbbreviation(volume24h)}'
                    : '—',
              ),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.space8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: coinInfoMetricCard(
                context,
                label: s.g_key_m_5,
                value: circSup > 0
                    ? '${regular.getMoneyAbbreviation(circSup)} $symbol'
                    : '—',
                caption: circSup > 0 ? '/ $totalText' : null,
                progress: circSup > 0 ? circRatio : null,
              ),
            ),
            SizedBox(width: AppSpacing.space4),
            Expanded(
              child: coinInfoMetricCard(
                context,
                label: s.g_market_fdv,
                value: fdv > 0 ? '\$${regular.getMoneyAbbreviation(fdv)}' : '—',
                caption: fdvCaption.isEmpty ? null : fdvCaption,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

// ─── depth / liquidity card ────────────────────────────────────────────────

Widget buildDepthDataCard(
  BuildContext context, {
  required double ath,
  required double atl,
  required double liquidityScore,
  required double pct7d,
  required double pct30d,
  required Regular regular,
}) {
  final s = S.of(context);
  final rows = <Widget>[
    if (ath > 0)
      coinInfoStatRow(
        context,
        s.g_market_ath,
        '\$${regular.formartNum(ath, 6, isCrop: true)}',
      ),
    if (atl > 0)
      coinInfoStatRow(
        context,
        s.g_market_atl,
        '\$${regular.formartNum(atl, 6, isCrop: true)}',
      ),
    if (liquidityScore > 0)
      coinInfoStatRow(
        context,
        s.g_market_liquidity_score,
        liquidityScore.toStringAsFixed(1),
      ),
    if (pct7d != 0)
      coinInfoStatRowColored(context, s.g_market_7d_change, pct7d),
    if (pct30d != 0)
      coinInfoStatRowColored(context, s.g_market_30d_change, pct30d),
  ];

  if (rows.isEmpty) return const SizedBox.shrink();

  return coinInfoCard(
    context,
    title: s.g_market_depth,
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: rows),
  );
}

// ─── about section ─────────────────────────────────────────────────────────

Widget buildAboutSection(
  BuildContext context, {
  required Map<String, dynamic>? coinInfo,
  required String lang,
}) {
  final descMap = coinInfo?['description'];
  final desc = (descMap is Map ? descMap[lang]?.toString() : null) ?? '';
  if (desc.isEmpty) return const SizedBox.shrink();

  final s = S.of(context);
  final hPad = AppSpacing.space8;
  final colors = AppColorTokens.of(context);

  return Container(
    margin: EdgeInsets.only(top: AppSpacing.space12, left: hPad, right: hPad),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        coinInfoSectionTitle(context, s.g_key_m_6),
        SizedBox(height: AppSpacing.space4),
        AppCard(
          padding: EdgeInsets.only(
            left: hPad,
            right: hPad,
            top: AppSpacing.space6,
          ),
          child: Column(
            children: [
              Text(
                desc,
                style: AppTypography.subheadline.copyWith(
                  color: colors.textSecondary,
                  overflow: TextOverflow.ellipsis,
                ),
                maxLines: 6,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: AppTapArea(
                  onTap: () => aboutShowDialog(context, desc, s.g_key_m_6),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      vertical: AppSpacing.space4,
                      horizontal: hPad,
                    ),
                    margin: EdgeInsets.symmetric(vertical: AppSpacing.space2),
                    child: Text(
                      s.g_key_m_7,
                      // Text-safe brand shade (system blue is 4.0:1).
                      style: AppTypography.subheadline.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColorTokens.of(context).brandOnTint,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

// ─── bottom action bar ─────────────────────────────────────────────────────

Widget buildCoinInfoActionBar(
  BuildContext context, {
  required bool canTrade,
  required VoidCallback onTrade,
}) {
  final s = S.of(context);
  return Padding(
    padding: EdgeInsets.fromLTRB(
      AppSpacing.space8,
      AppSpacing.space4,
      AppSpacing.space8,
      AppSpacing.space8,
    ),
    child: AppButton(
      label: s.g_pnl_add_trade,
      icon: Icons.add_rounded,
      onPressed: canTrade ? onTrade : null,
    ),
  );
}
