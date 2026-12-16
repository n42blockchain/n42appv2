import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:n42_wallet/features/utils/regular.dart';
import 'package:n42_wallet/features/wallet/models/portfolio_trade.dart';
import 'package:n42_wallet/features/wallet/widgets/about_show_dialog.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';

import 'market_coin_info_helpers.dart';
import 'market_coin_info_widgets.dart';

/// Shorthand for theme color lookup used across all section builders.
Color _tc(BuildContext context, String key) =>
    AppThemeUtils.getColorByKey(context, key);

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
  final textColor = _tc(context, AppThemeKeys.mainTextColor.name);
  final subColor = _tc(context, AppThemeKeys.itemSubtitleTextColor.name);
  final iconSize = ScreenUtil().setWidth(44);
  // >=88.w（44dp 触控红线）
  final touchSize = AppTouch.target;
  // 头部次操作按钮：视觉略小，命中区仍由 AppTapArea 保证 >=44dp
  final actionSize = AppTouch.scaled(64);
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
      minSize: actionSize,
      customBorder: const CircleBorder(),
      child: Container(
        width: actionSize,
        height: actionSize,
        decoration: BoxDecoration(
          color: colors.bgBase,
          border: Border.all(color: colors.border.withAlpha(80), width: 0.5),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: iconSize * 0.8, color: color),
      ),
    );
  }

  return SizedBox(
    height: AppTouch.scaled(100),
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      child: Row(
        children: [
          AppTapArea(
            onTap: onBack,
            tooltip: MaterialLocalizations.of(context).backButtonTooltip,
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: touchSize,
              height: touchSize,
              child: Icon(
                Icons.arrow_back_ios,
                color: textColor,
                size: iconSize,
              ),
            ),
          ),
          SizedBox(width: AppSpacing.space2),
          CoinInfoAvatar(
            imageUrl: coin['image']?.toString() ?? '',
            symbol: symbol,
            size: touchSize - AppSpacing.space8,
          ),
          SizedBox(width: AppSpacing.space2),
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
                        style: AppTypography.title.copyWith(
                          color: textColor,
                          fontWeight: FontWeight.w600,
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
                          style: AppTypography.captionSm.copyWith(
                            color: subColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ],
                ),
                SizedBox(height: 2.h),
                Text(
                  subtitle,
                  style: AppTypography.captionSm.copyWith(color: subColor),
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
  required double priceChange24h,
  required double high24h,
  required double low24h,
  required Regular regular,
}) {
  final isUp = priceChange24h >= 0;
  final price = toDouble(coin['price']);
  final pctKey = isUp
      ? AppThemeKeys.rightTextColor.name
      : AppThemeKeys.errorTextColor.name;
  final pctColor = _tc(context, pctKey);
  final textColor = _tc(context, AppThemeKeys.mainTextColor.name);
  final subColor = _tc(context, AppThemeKeys.itemSubtitleTextColor.name);
  final hasRange = high24h > 0 && low24h > 0 && high24h >= low24h;
  final progress = hasRange
      ? ((price - low24h) / (high24h - low24h)).clamp(0.0, 1.0)
      : 0.0;

  return Padding(
    padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                price > 0 ? '\$${fmtPrice(price)}' : '—',
                style: AppTypography.displayLg.copyWith(
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
                maxLines: 2,
              ),
            ),
            SizedBox(width: AppSpacing.space4),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.space4,
                vertical: AppSpacing.space2,
              ),
              decoration: BoxDecoration(
                color: pctColor.withValues(alpha: 0.12),
                borderRadius: AppRadius.brSm,
              ),
              child: Text(
                '${isUp ? '+' : ''}${regular.formartNum(priceChange24h, 2, isCrop: true)}%',
                style: AppTypography.bodySm.copyWith(
                  fontWeight: FontWeight.w600,
                  color: pctColor,
                ),
              ),
            ),
          ],
        ),
        if (hasRange) ...[
          SizedBox(height: AppSpacing.space6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Low \$${fmtPrice(low24h)}',
                style: AppTypography.captionSm.copyWith(color: subColor),
              ),
              Text(
                'High \$${fmtPrice(high24h)}',
                style: AppTypography.captionSm.copyWith(color: subColor),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space2),
          LayoutBuilder(
            builder: (context, constraints) {
              final maxLeft = (constraints.maxWidth - 8).clamp(0.0, 1.0e9);
              final left = (progress * maxLeft).toDouble();
              return SizedBox(
                height: 8.h,
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    Container(
                      height: 3.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColorTokens.of(context).border.withAlpha(70),
                        borderRadius: BorderRadius.circular(2.r),
                      ),
                    ),
                    Positioned(
                      left: left,
                      child: Container(
                        width: 8.w,
                        height: 8.w,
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
  final textColor = _tc(context, AppThemeKeys.mainTextColor.name);
  final subColor = textColor.withAlpha(153);
  final cardBg = _tc(context, AppThemeKeys.itemBgColor.name);
  final accentColor = _tc(context, AppThemeKeys.mainBlueColor.name);
  final s = S.of(context);

  final summary = CoinPnlSummary(trades);
  final currentPrice = toDouble(coin['price']);
  final pnlUsd = summary.pnlUsd(currentPrice);
  final pnlPct = summary.pnlPct(currentPrice);
  final isProfit = pnlUsd >= 0;
  final pnlColor = isProfit
      ? AppColorTokens.of(context).success
      : AppColorTokens.of(context).danger;

  return Padding(
    padding: EdgeInsets.symmetric(
      horizontal: AppSpacing.space8,
      vertical: AppSpacing.space2,
    ),
    child: Container(
      padding: EdgeInsets.all(AppSpacing.space6),
      decoration: BoxDecoration(color: cardBg, borderRadius: AppRadius.brMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                s.g_pnl_cost_basis,
                style: AppTypography.bodySm.copyWith(
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ),
              const Spacer(),
              IconButton(
                tooltip: S.of(context).g_key_159,
                onPressed: onAddTrade,
                icon: Icon(
                  Icons.add_circle_outline,
                  color: accentColor,
                  size: ScreenUtil().setSp(32),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space4),
          Row(
            children: [
              pnlStat(
                s.g_pnl_avg_cost,
                '\$${fmtPrice(summary.avgCost)}',
                textColor,
                subColor,
              ),
              SizedBox(width: AppSpacing.space4),
              pnlStat(
                s.g_pnl_quantity,
                fmtQty(summary.totalQty),
                textColor,
                subColor,
              ),
              SizedBox(width: AppSpacing.space4),
              pnlStat(
                s.g_pnl_unrealized,
                '${isProfit ? '+' : ''}\$${fmtPrice(pnlUsd.abs())}  '
                '${isProfit ? '+' : ''}${pnlPct.toStringAsFixed(2)}%',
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
  final colors = AppColorTokens.of(context);
  final subColor = _tc(context, AppThemeKeys.itemSubtitleTextColor.name);

  return Padding(
    padding: EdgeInsets.symmetric(
      horizontal: AppSpacing.space8,
      vertical: AppSpacing.space4,
    ),
    child: SegmentedButton<int>(
      showSelectedIcon: false,
      segments: List<ButtonSegment<int>>.generate(periodLabels.length, (i) {
        return ButtonSegment<int>(
          value: i,
          label: Text(
            periodLabels[i],
            key: ValueKey<String>('coin_period_${periodLabels[i]}'),
          ),
        );
      }),
      selected: {selectedIndex},
      onSelectionChanged: (values) {
        if (values.isEmpty) return;
        onChanged(values.first);
      },
      style: ButtonStyle(
        visualDensity: VisualDensity.compact,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        minimumSize: WidgetStateProperty.all(Size.fromHeight(AppTouch.target)),
        padding: WidgetStateProperty.all(
          EdgeInsets.symmetric(horizontal: AppSpacing.space2),
        ),
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? colors.brandFill
              : colors.bgSurface;
        }),
        foregroundColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? Colors.white
              : subColor;
        }),
        side: WidgetStateProperty.all(
          BorderSide(color: colors.border.withAlpha(60), width: 0.5),
        ),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: AppRadius.brMd),
        ),
      ),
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
    child: Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      child: Column(
        children: [
          Row(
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
          SizedBox(height: AppSpacing.space4),
          Row(
            children: [
              Expanded(
                child: coinInfoMetricCard(
                  context,
                  label: s.g_key_m_5,
                  value: circSup > 0
                      ? '${regular.getMoneyAbbreviation(circSup)} $symbol'
                      : '—',
                  caption: circSup > 0 ? 'of $totalText' : null,
                  progress: circSup > 0 ? circRatio : null,
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: coinInfoMetricCard(
                  context,
                  label: s.g_market_fdv,
                  value: fdv > 0
                      ? '\$${regular.getMoneyAbbreviation(fdv)}'
                      : '—',
                  caption: fdvCaption.isEmpty ? null : fdvCaption,
                ),
              ),
            ],
          ),
        ],
      ),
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
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: withDividers(context, rows),
    ),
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
  final hPad = ScreenUtil().setWidth(30);
  final radius = ScreenUtil().setWidth(16);

  return Container(
    margin: EdgeInsets.only(
      top: ScreenUtil().setWidth(24),
      left: hPad,
      right: hPad,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        coinInfoSectionTitle(context, s.g_key_m_6),
        SizedBox(height: AppSpacing.space4),
        Container(
          padding: EdgeInsets.only(
            left: hPad,
            right: hPad,
            top: ScreenUtil().setWidth(24),
          ),
          decoration: BoxDecoration(
            color: _tc(context, AppThemeKeys.itemBgColor.name),
            borderRadius: BorderRadius.circular(radius),
          ),
          child: Column(
            children: [
              Text(
                desc,
                style: AppTypography.bodySm.copyWith(
                  color: _tc(context, AppThemeKeys.itemSubtitleTextColor.name),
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
                      vertical: ScreenUtil().setWidth(15),
                      horizontal: hPad,
                    ),
                    margin: EdgeInsets.symmetric(vertical: AppSpacing.space2),
                    child: Text(
                      s.g_key_m_7,
                      // Text-safe brand shade (system blue is 4.0:1).
                      style: AppTypography.body.copyWith(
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
  final colors = AppColorTokens.of(context);

  return Container(
    decoration: BoxDecoration(
      color: colors.bgSurface,
      border: Border(
        top: BorderSide(color: colors.border.withAlpha(60), width: 0.5),
      ),
    ),
    padding: EdgeInsets.symmetric(
      horizontal: AppSpacing.space8,
      vertical: AppSpacing.space4,
    ),
    child: SizedBox(
      width: double.infinity,
      height: AppTouch.target,
      child: FilledButton.icon(
        onPressed: canTrade ? onTrade : null,
        style: FilledButton.styleFrom(
          backgroundColor: colors.brandFill,
          foregroundColor: colors.onBrandFill,
          shape: RoundedRectangleBorder(borderRadius: AppRadius.brMd),
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
        ),
        icon: const Icon(Icons.add_rounded, size: 20),
        label: Text(
          s.g_pnl_add_trade,
          style: AppTypography.body.copyWith(fontWeight: FontWeight.w600),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    ),
  );
}
