import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:n42_wallet/features/wallet/pages/dex_swap/dex_swap_constants.dart';
import 'package:n42_wallet/features/widgets/line_chart.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';

// ── Shared theme helper ──────────────────────────────────────────────────

Color _dexColor(BuildContext context, AppThemeKeys key) =>
    AppThemeUtils.getColorByKey(context, key.name);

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
    final btnBg = AppColorTokens.of(context).brandFill;
    final itemBg = _dexColor(context, AppThemeKeys.itemBgColor);
    final btnText = _dexColor(context, AppThemeKeys.mainButtonTextColor);
    final mainText = _dexColor(context, AppThemeKeys.mainTextColor);

    // Single scrollable row: the old Wrap dropped the last chain (BASE) onto
    // a lonely second line. Horizontal scroll keeps every chain one-tap away.
    return SizedBox(
      height: AppTouch.target,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: kDexSupportedChains.length,
        separatorBuilder: (_, _) => SizedBox(width: ScreenUtil().setWidth(12)),
        itemBuilder: (context, i) {
          final c = kDexSupportedChains[i];
          final selected = c['value'] == selectedChain;
          return ChoiceChip(
            label: Text(c['label']!),
            selected: selected,
            selectedColor: btnBg,
            backgroundColor: itemBg,
            showCheckmark: false,
            labelStyle: AppTypography.caption.copyWith(
              color: selected ? btnText : mainText,
              fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
            ),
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
    final btnBg = AppColorTokens.of(context).brandFill;
    final itemBg = _dexColor(context, AppThemeKeys.itemBgColor);
    final btnText = _dexColor(context, AppThemeKeys.mainButtonTextColor);
    final mainText = _dexColor(context, AppThemeKeys.mainTextColor);
    final divider = _dexColor(context, AppThemeKeys.dividerColor);
    final subText = _dexColor(context, AppThemeKeys.itemSubtitleTextColor);

    return Row(
      children: [
        Flexible(
          child: Text(
            S.of(context).g_key_dex_slippage_label,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.caption.copyWith(color: subText),
          ),
        ),
        SizedBox(width: AppSpacing.space4),
        ...slippageOptions.map((bps) {
          final selected = selectedBps == bps;
          return AppTapArea(
            onTap: () => onChanged(bps),
            borderRadius: AppRadius.brSm,
            child: Container(
              margin: EdgeInsets.only(right: ScreenUtil().setWidth(8)),
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.space4,
                vertical: AppSpacing.space2,
              ),
              decoration: BoxDecoration(
                color: selected ? btnBg : itemBg,
                borderRadius: AppRadius.brSm,
                border: Border.all(color: selected ? btnBg : divider),
              ),
              child: Text(
                '${(bps / 100).toStringAsFixed(bps % 100 == 0 ? 0 : 1)}%',
                style: AppTypography.caption.copyWith(
                  color: selected ? btnText : mainText,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
          );
        }),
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
    return Center(
      child: AppTapArea(
        onTap: onTap,
        tooltip: S.of(context).g_a11y_reverse_tokens,
        customBorder: const CircleBorder(),
        child: Container(
          padding: EdgeInsets.all(AppSpacing.space4),
          decoration: BoxDecoration(
            color: AppColorTokens.of(context).brandFill,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.swap_vert,
            color: _dexColor(context, AppThemeKeys.mainButtonTextColor),
            size: ScreenUtil().setWidth(36),
          ),
        ),
      ),
    );
  }
}

// ── Error banner ───────────────────────────────────────────────────────────

/// Red error message container shown below the token rows.
class DexErrorBanner extends StatelessWidget {
  const DexErrorBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final errorColor = _dexColor(context, AppThemeKeys.errorTextColor);
    return Container(
      padding: EdgeInsets.all(AppSpacing.space6),
      decoration: BoxDecoration(
        color: _dexColor(context, AppThemeKeys.errorBgColor),
        borderRadius: AppRadius.brSm,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.error_outline,
            size: ScreenUtil().setWidth(32),
            color: errorColor,
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              message,
              style: AppTypography.bodySm.copyWith(color: errorColor),
            ),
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
    final blueColor = _dexColor(context, AppThemeKeys.mainBlueColor);
    final subText = _dexColor(context, AppThemeKeys.itemSubtitleTextColor);
    final mainText = _dexColor(context, AppThemeKeys.mainTextColor);

    return Container(
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        color: _dexColor(context, AppThemeKeys.itemBgColor4),
        borderRadius: AppRadius.brMd,
      ),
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
                  blueColor: blueColor,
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
    required Color blueColor,
    required Color subText,
  }) {
    final isSelected = selectedPeriodDays == days;
    return AppTapArea(
      onTap: () {
        if (selectedPeriodDays != days) onPeriodChanged(days);
      },
      borderRadius: AppRadius.brMd,
      child: Container(
        margin: EdgeInsets.only(left: ScreenUtil().setWidth(8)),
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space2,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? blueColor.withValues(alpha: 0.15)
              : Colors.transparent,
          borderRadius: AppRadius.brMd,
        ),
        child: Text(
          label,
          style: AppTypography.caption.copyWith(
            color: isSelected
                ? AppColorTokens.of(context).brandOnTint
                : subText,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _chartBody(BuildContext context, S s, Color subText) {
    if (chartLoading) {
      return SizedBox(
        height: ScreenUtil().setWidth(160),
        child: const Center(child: CircularProgressIndicator()),
      );
    }
    if (chartPrices.isEmpty) {
      return SizedBox(
        height: ScreenUtil().setWidth(100),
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
        LineChart(
          chartPrices,
          chartPrices.last >= chartPrices.first,
          ScreenUtil().setWidth(160),
          0,
        ),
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
    final blue = _dexColor(context, AppThemeKeys.mainBlueColor);
    final sub = _dexColor(context, AppThemeKeys.itemSubtitleTextColor);
    final iconSize = ScreenUtil().setWidth(48);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppTapArea(
          onTap: onToggleChart,
          tooltip: S.of(context).g_key_dex_price_chart,
          child: Container(
            margin: EdgeInsets.only(right: ScreenUtil().setWidth(16)),
            child: Icon(
              Icons.show_chart_rounded,
              color: showChart ? blue : sub,
              size: iconSize,
            ),
          ),
        ),
        AppTapArea(
          onTap: onOpenHistory,
          tooltip: S.of(context).g_browser_key18,
          child: Container(
            margin: EdgeInsets.only(right: ScreenUtil().setWidth(30)),
            child: Icon(Icons.history, color: blue, size: iconSize),
          ),
        ),
      ],
    );
  }
}
