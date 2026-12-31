import 'package:flutter/material.dart';

import 'package:n42_wallet/features/wallet/models/dex/dex_quote_model.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

/// Displays a fetched DEX quote with route, price-impact, gas, min-received,
/// a countdown until the quote expires, optional high-impact warning, and an
/// ERC-20 approval notice with unlimited/exact toggle.
class DexQuoteCard extends StatelessWidget {
  const DexQuoteCard({
    super.key,
    required this.quote,
    required this.secsLeft,
    required this.needsApproval,
    required this.exactApprove,
    required this.tokenInSymbol,
    required this.onExactApproveChanged,
  });

  final DexQuoteModel quote;

  /// Seconds remaining before the quote is stale (0 = refresh in progress).
  final int secsLeft;

  /// Whether the token-in requires ERC-20 approval before swapping.
  final bool needsApproval;

  /// Whether exact-amount approval (vs. unlimited) is selected.
  final bool exactApprove;

  final String tokenInSymbol;

  /// Called when the user toggles between exact / unlimited approval.
  final ValueChanged<bool> onExactApproveChanged;

  // ── Derived values ──────────────────────────────────────────────────────

  Color _impactColor(BuildContext context) => switch (quote.priceImpactNum) {
    >= 3.0 => AppColorTokens.of(
      context,
    ).textOnTintOf(AppColorTokens.of(context).danger),
    >= 1.0 => AppColorTokens.of(
      context,
    ).textOnTintOf(AppColorTokens.of(context).warning),
    _ => AppColorTokens.of(context).textPrimary,
  };

  // ── Build ───────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final impactColor = _impactColor(context);

    return AppCard(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _rowWidget(
            context,
            s.g_key_dex_best_route,
            quote.source,
            trailing: secsLeft > 0 ? _countdownText(context, s) : null,
          ),
          _rowWidget(
            context,
            s.g_key_dex_price_impact,
            quote.priceImpact.isEmpty ? '—' : quote.priceImpact,
            valueColor: impactColor,
          ),
          _rowWidget(
            context,
            s.g_key_dex_gas_estimate,
            quote.gasEstimate.isEmpty ? '—' : quote.gasEstimate,
          ),
          _rowWidget(
            context,
            s.g_key_dex_min_received,
            '${quote.minAmountOut} ${quote.tokenOutSymbol}',
          ),
          if (quote.priceImpactNum >= 3.0) ...[
            SizedBox(height: AppSpacing.space2),
            _highImpactBanner(context, s),
          ],
          if (needsApproval) ...[
            SizedBox(height: AppSpacing.space2),
            _approvalBanner(context, s),
          ],
        ],
      ),
    );
  }

  // ── Sub-widgets ─────────────────────────────────────────────────────────

  Widget _countdownText(BuildContext context, S s) {
    return Text(
      s.g_key_dex_quote_expires(secsLeft.toString()),
      style: AppTypography.footnote.copyWith(
        color: AppColorTokens.of(context).textSecondary,
        fontWeight: secsLeft <= 10 ? FontWeight.w600 : null,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
  }

  Widget _highImpactBanner(BuildContext context, S s) {
    final c = AppColorTokens.of(context);
    final dangerColor = c.textOnTintOf(c.danger);
    return Container(
      padding: EdgeInsets.all(AppSpacing.space6),
      decoration: BoxDecoration(
        color: c.dangerBg,
        borderRadius: AppRadius.brLg,
      ),
      child: Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: dangerColor, size: 18.0),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              s.g_key_dex_price_impact_high(quote.priceImpact),
              style: AppTypography.footnote.copyWith(color: dangerColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _approvalBanner(BuildContext context, S s) {
    final c = AppColorTokens.of(context);
    final warningColor = c.textOnTintOf(c.warning);
    return Container(
      padding: EdgeInsets.all(AppSpacing.space6),
      decoration: BoxDecoration(
        color: c.warning.withValues(alpha: 0.12),
        borderRadius: AppRadius.brLg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lock_outline, color: warningColor, size: 18.0),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Text(
                  s.g_key_dex_approve_required(tokenInSymbol),
                  style: AppTypography.footnote.copyWith(color: warningColor),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space2),
          Wrap(
            spacing: AppSpacing.space2,
            runSpacing: AppSpacing.space2,
            children: [
              _approveChip(
                context,
                label: s.g_key_dex_approve_unlimited,
                selected: !exactApprove,
                onTap: () => onExactApproveChanged(false),
              ),
              _approveChip(
                context,
                label: s.g_key_dex_approve_exact,
                selected: exactApprove,
                onTap: () => onExactApproveChanged(true),
              ),
            ],
          ),
          if (!exactApprove) ...[
            SizedBox(height: AppSpacing.space2),
            Text(
              s.g_key_dex_approve_unlimited_info,
              style: AppTypography.footnote.copyWith(color: warningColor),
            ),
          ],
        ],
      ),
    );
  }

  Widget _approveChip(
    BuildContext context, {
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final c = AppColorTokens.of(context);
    final mainText = c.textPrimary;
    final warningColor = c.warning;
    // Orange on its own 20% tint is ~2:1; use a 4.5:1 shade for the label.
    final warningText = AppContrast.textOnTint(
      warningColor,
      [c.bgBase, c.bgSurface, c.bgElevated],
      dark: Theme.of(context).brightness == Brightness.dark,
      alpha: 0.2,
    );
    return AppTapArea(
      onTap: onTap,
      borderRadius: AppRadius.brMd,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space2,
        ),
        // V3 filter-chip language: no outline, filled pill. Contrast-safe
        // warning tint keeps meaning without a stroke.
        decoration: BoxDecoration(
          color: selected ? warningColor.withValues(alpha: 0.2) : c.bgSurface,
          borderRadius: AppRadius.brPill,
        ),
        child: Text(
          label,
          style: AppTypography.footnote.copyWith(
            color: selected ? warningText : mainText,
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _rowWidget(
    BuildContext context,
    String label,
    String value, {
    Color? valueColor,
    Widget? trailing,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTypography.bodySm.copyWith(
                    color: AppColorTokens.of(context).textSecondary,
                  ),
                ),
                ?trailing,
              ],
            ),
          ),
          SizedBox(width: AppSpacing.space2),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: AppTypography.bodySm.copyWith(
                color: valueColor ?? AppColorTokens.of(context).textPrimary,
                fontWeight: valueColor != null
                    ? FontWeight.w600
                    : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Placeholder with the height of a plain quote while one is loading.
class DexQuoteSkeleton extends StatelessWidget {
  const DexQuoteSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    Widget bar(double width) => Container(
      width: width,
      height: 14,
      decoration: BoxDecoration(
        color: c.disabledBg,
        borderRadius: AppRadius.brSm,
      ),
    );
    return Semantics(
      label: S.of(context).g_key_106,
      liveRegion: true,
      child: AppCard(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space8,
          vertical: AppSpacing.space6,
        ),
        child: Column(
          children: [
            for (final width in const [110.0, 64.0, 96.0, 140.0])
              Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.space2 + 3),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [bar(72), bar(width)],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
