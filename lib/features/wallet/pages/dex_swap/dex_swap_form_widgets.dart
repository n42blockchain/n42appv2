import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import 'package:n42_wallet/features/wallet/pages/dex_swap/dex_swap_constants.dart';
import 'package:n42_wallet/features/widgets/line_chart.dart';
import 'package:n42_wallet/generated/l10n.dart';

// ── Chain selector ─────────────────────────────────────────────────────────

/// Horizontal chip row for selecting the active DEX chain.
class DexChainChips extends StatelessWidget {
  const DexChainChips({
    super.key,
    required this.selectedChain,
    required this.onChainChanged,
  });

  final String selectedChain;
  final ValueChanged<String> onChainChanged;

  @override
  Widget build(BuildContext context) {
    // Single scrollable row: the old Wrap dropped the last chain (BASE) onto
    // a lonely second line. Horizontal scroll keeps every chain one-tap away.
    return SizedBox(
      height: AppTouch.target,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: kDexSupportedChains.length,
        separatorBuilder: (_, _) => SizedBox(width: 6.0),
        itemBuilder: (context, i) {
          final c = kDexSupportedChains[i];
          final selected = c['value'] == selectedChain;
          return AppFilterChip(
            label: c['label']!,
            selected: selected,
            onSelected: (_) {
              if (!selected) onChainChanged(c['value']!);
            },
          );
        },
      ),
    );
  }
}

// ── Slippage selector ──────────────────────────────────────────────────────

/// A row of slippage-tolerance chips (0.1%, 0.5%, 1%, 2%).
class DexSlippageRow extends StatelessWidget {
  const DexSlippageRow({
    super.key,
    required this.slippageOptions,
    required this.selectedBps,
    required this.onChanged,
  });

  final List<int> slippageOptions;
  final int selectedBps;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);

    // Wraps below its label when large text leaves no room on one line.
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          S.of(context).g_key_dex_slippage_label,
          style: AppTypography.bodySm.copyWith(color: c.textSecondary),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...slippageOptions.map((bps) {
              final selected = selectedBps == bps;
              // Kept compact (not the 72pt AppFilterChip) so four options and the
              // label still fit one line.
              return AppTapArea(
                onTap: () => onChanged(bps),
                minSize: AppTouch.minTarget,
                borderRadius: AppRadius.brPill,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.space4,
                    vertical: AppSpacing.space2,
                  ),
                  decoration: BoxDecoration(
                    color: selected ? c.brandSubtle : null,
                    borderRadius: AppRadius.brPill,
                  ),
                  child: Text(
                    '${(bps / 100).toStringAsFixed(bps % 100 == 0 ? 0 : 1)}%',
                    style: AppTypography.footnote.copyWith(
                      color: selected ? c.brandOnTint : c.textSecondary,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ],
    );
  }
}

// ── Swap direction arrow ───────────────────────────────────────────────────

/// Circular swap-direction button between the two token rows.
class DexSwapArrow extends StatelessWidget {
  const DexSwapArrow({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Center(
      child: AppTapArea(
        onTap: onTap,
        tooltip: S.of(context).g_a11y_reverse_tokens,
        customBorder: const CircleBorder(),
        child: Container(
          padding: EdgeInsets.all(AppSpacing.space4),
          decoration: BoxDecoration(
            color: c.brandSubtle,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.swap_vert, color: c.brandOnTint, size: 20.0),
        ),
      ),
    );
  }
}

/// Hairline between the pay and get rows with the flip button centred on it.
class DexDirectionDivider extends StatelessWidget {
  const DexDirectionDivider({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final line = Expanded(
      child: Divider(
        height: 1,
        thickness: 0.5,
        color: AppColorTokens.of(context).border,
      ),
    );
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      child: Row(
        children: [
          line,
          SizedBox(width: AppSpacing.space4),
          DexSwapArrow(onTap: onTap),
          SizedBox(width: AppSpacing.space4),
          line,
        ],
      ),
    );
  }
}

// ── Error banner ───────────────────────────────────────────────────────────

/// Red error message container shown below the token rows.
class DexErrorBanner extends StatelessWidget {
  const DexErrorBanner({super.key, required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final errorColor = c.textOnTintOf(c.danger);
    return Container(
      padding: EdgeInsets.all(AppSpacing.space6),
      decoration: BoxDecoration(
        color: c.dangerBg,
        borderRadius: AppRadius.brLg,
      ),
      child: Row(
        crossAxisAlignment: onRetry == null
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: AppSpacing.space8, color: errorColor),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              message,
              style: AppTypography.bodySm.copyWith(color: errorColor),
            ),
          ),
          if (onRetry != null)
            AppButton(
              label: S.of(context).g_key_retry,
              variant: AppButtonVariant.text,
              expand: false,
              onPressed: onRetry,
            ),
        ],
      ),
    );
  }
}

// ── Price chart section ────────────────────────────────────────────────────

/// Expandable price chart with period selector (1D / 7D / 1M).
class DexPriceChart extends StatelessWidget {
  const DexPriceChart({
    super.key,
    required this.tokenInSymbol,
    required this.chartPrices,
    required this.chartLoading,
    required this.selectedPeriodDays,
    required this.onPeriodChanged,
  });

  final String? tokenInSymbol;
  final List<double> chartPrices;
  final bool chartLoading;
  final int selectedPeriodDays;
  final ValueChanged<int> onPeriodChanged;

  static const _periods = [
    {'label': '1D', 'days': 1},
    {'label': '7D', 'days': 7},
    {'label': '1M', 'days': 30},
  ];

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final subText = c.textSubtitle;
    final mainText = c.textPrimary;

    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  tokenInSymbol != null
                      ? '$tokenInSymbol · ${s.g_key_dex_price_chart}'
                      : s.g_key_dex_price_chart,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodySm.copyWith(
                    color: mainText,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.space2),
              ..._periods.map(
                (p) => _periodChip(
                  context,
                  label: p['label'] as String,
                  days: p['days'] as int,
                  subText: subText,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space4),
          _chartBody(context, s, subText),
        ],
      ),
    );
  }

  Widget _periodChip(
    BuildContext context, {
    required String label,
    required int days,
    required Color subText,
  }) {
    final c = AppColorTokens.of(context);
    final isSelected = selectedPeriodDays == days;
    // Compact borderless pill (same fill language as AppFilterChip) so the
    // title + three periods still fit on a narrow screen.
    return AppTapArea(
      onTap: () {
        if (!isSelected) onPeriodChanged(days);
      },
      minSize: AppTouch.minTarget,
      borderRadius: AppRadius.brPill,
      child: Container(
        margin: EdgeInsets.only(left: AppSpacing.space2),
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space2,
        ),
        decoration: BoxDecoration(
          color: isSelected ? c.brandSubtle : null,
          borderRadius: AppRadius.brPill,
        ),
        child: Text(
          label,
          style: AppTypography.caption.copyWith(
            color: isSelected ? c.brandOnTint : subText,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _chartBody(BuildContext context, S s, Color subText) {
    if (chartLoading) {
      return SizedBox(
        height: 80.0,
        child: const Center(child: CircularProgressIndicator()),
      );
    }
    if (chartPrices.isEmpty) {
      return SizedBox(
        height: 50.0,
        child: Center(
          child: Text(
            tokenInSymbol == null ? s.g_key_dex_select_token : s.g_key_132,
            style: AppTypography.caption.copyWith(color: subText),
          ),
        ),
      );
    }
    return Column(
      children: [
        LineChart(chartPrices, chartPrices.last >= chartPrices.first, 80.0, 0),
        SizedBox(height: AppSpacing.space2),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '\$${chartPrices.reduce((a, b) => a < b ? a : b).toStringAsFixed(2)}',
              style: AppTypography.captionSm.copyWith(color: subText),
            ),
            Text(
              '\$${chartPrices.reduce((a, b) => a > b ? a : b).toStringAsFixed(2)}',
              style: AppTypography.captionSm.copyWith(color: subText),
            ),
          ],
        ),
      ],
    );
  }
}

// ── AppBar action icons ────────────────────────────────────────────────────

/// The two icon buttons in the DEX swap app-bar (chart toggle + history).
class DexAppBarActions extends StatelessWidget {
  const DexAppBarActions({
    super.key,
    required this.showChart,
    required this.onToggleChart,
    required this.onOpenHistory,
  });

  final bool showChart;
  final VoidCallback onToggleChart;
  final VoidCallback onOpenHistory;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final iconSize = AppSpacing.space12;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppTapArea(
          onTap: onToggleChart,
          tooltip: S.of(context).g_key_dex_price_chart,
          child: Container(
            margin: EdgeInsets.only(right: AppSpacing.space4),
            child: Icon(
              Icons.show_chart_rounded,
              color: showChart ? c.brand : c.textSecondary,
              size: iconSize,
            ),
          ),
        ),
        AppTapArea(
          onTap: onOpenHistory,
          tooltip: S.of(context).g_browser_key18,
          child: Container(
            margin: EdgeInsets.only(right: AppSpacing.space8),
            child: Icon(Icons.history, color: c.textSecondary, size: iconSize),
          ),
        ),
      ],
    );
  }
}
