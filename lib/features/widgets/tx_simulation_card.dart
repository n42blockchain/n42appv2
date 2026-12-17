// Copyright 2021-2026 N42 Inc. All rights reserved.

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:n42_wallet/core/security/tx_simulation_result.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Compact card showing the result of an on-chain transaction simulation.
///
/// Visual states (mirrors Rabby / OKX style):
/// - [TxSimStatus.simulating]  — grey animated progress bar
/// - [TxSimStatus.success]     — green; shows gas estimate when available
/// - [TxSimStatus.reverted]    — red; shows full, selectable revert reason
/// - [TxSimStatus.unavailable] — orange; non-blocking, user may still proceed
class TxSimulationCard extends StatelessWidget {
  final TxSimulationResult result;

  const TxSimulationCard({required this.result, super.key});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return switch (result.status) {
      TxSimStatus.simulating => _SimulatingCard(label: s.g_key_sim_simulating),
      TxSimStatus.success => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StatusCard(
            icon: Icons.check_circle_outline,
            color: AppColorTokens.of(context).success,
            label: s.g_key_sim_success,
            // Show gas estimate when available — helps users judge tx complexity
            detail: result.gasEstimate != null
                ? s.g_key_sim_gas_estimate(_formatGas(result.gasEstimate!))
                : null,
            detailSelectable: false,
          ),
          if (result.assetChanges.isNotEmpty)
            _AssetChangesCard(changes: result.assetChanges),
        ],
      ),
      TxSimStatus.reverted => _StatusCard(
        icon: Icons.cancel_outlined,
        color: AppColorTokens.of(context).danger,
        label: s.g_key_sim_reverted,
        // Full revert reason — no truncation; selectable so users can copy
        detail: result.revertReason != null
            ? s.g_key_sim_reverted_reason(result.revertReason!)
            : null,
        detailSelectable: true,
      ),
      TxSimStatus.unavailable => _StatusCard(
        icon: Icons.info_outline,
        color: AppColorTokens.of(context).warning,
        label: s.g_key_sim_unavailable,
      ),
    };
  }

  /// Format gas units for display: 21000 → "21,000", 1234567 → "1.23M"
  static String _formatGas(BigInt gas) {
    final v = gas.isValidInt ? gas.toInt() : 0x7FFFFFFF;
    if (v >= 1000000) {
      return '${(v / 1000000).toStringAsFixed(2)}M';
    }
    if (v >= 1000) {
      // Insert comma separator
      final s = v.toString();
      return '${s.substring(0, s.length - 3)},${s.substring(s.length - 3)}';
    }
    return v.toString();
  }
}

/// Text for one balance change, e.g. "-0.5 USDC" or "+1 BAYC #42".
String formatAssetChange(AssetChange change) {
  final sign = change.amount.isNegative ? '-' : '+';
  if (change.isNft) return '${sign}1 ${change.symbol} #${change.tokenId}';
  final value = _units(change.amount.abs(), change.decimals);
  return '$sign$value ${change.symbol}';
}

/// Exact base-unit → decimal string (no floating point), trailing zeros cut.
String _units(BigInt value, int decimals) {
  if (decimals <= 0) return value.toString();
  final s = value.toString().padLeft(decimals + 1, '0');
  final whole = s.substring(0, s.length - decimals);
  final frac = s
      .substring(s.length - decimals)
      .replaceFirst(RegExp(r'0+$'), '');
  return frac.isEmpty ? whole : '$whole.$frac';
}

// ── Internal widgets ──────────────────────────────────────────────────────────

class _AssetChangesCard extends StatelessWidget {
  const _AssetChangesCard({required this.changes});

  final List<AssetChange> changes;

  @override
  Widget build(BuildContext context) {
    final colors = AppColorTokens.of(context);
    final surface = [colors.bgSurface];
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space2,
      ),
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        color: colors.bgSurface,
        borderRadius: AppRadius.brMd,
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_key_sim_balance_changes,
            style: AppTypography.caption.copyWith(
              fontWeight: FontWeight.w600,
              color: colors.textSubtitle,
            ),
          ),
          SizedBox(height: AppSpacing.space2),
          for (final c in changes)
            Text(
              formatAssetChange(c),
              style: AppTypography.body.copyWith(
                color: AppContrast.ensure(
                  c.amount.isNegative ? colors.danger : colors.success,
                  surface,
                  darken: !dark,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SimulatingCard extends StatelessWidget {
  final String label;
  const _SimulatingCard({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space2,
      ),
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).bgSurface,
        borderRadius: AppRadius.brMd,
        border: Border.all(color: AppColorTokens.of(context).border, width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Indeterminate progress bar along the top edge
          LinearProgressIndicator(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(ScreenUtil().setWidth(12)),
            ),
            minHeight: ScreenUtil().setWidth(3),
            backgroundColor: Colors.transparent,
            valueColor: AlwaysStoppedAnimation<Color>(
              AppColorTokens.of(context).textTertiary,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space4,
              vertical: AppSpacing.space4,
            ),
            child: Row(
              children: [
                SizedBox(
                  width: ScreenUtil().setWidth(26),
                  height: ScreenUtil().setWidth(26),
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColorTokens.of(context).textTertiary,
                    ),
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: Text(
                    label,
                    style: AppTypography.caption.copyWith(
                      color: AppColorTokens.of(context).textSecondary,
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
}

class _StatusCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String label;
  final String? detail;

  /// When true, [detail] text is rendered as [SelectableText] so users
  /// can copy the revert reason to investigate.
  final bool detailSelectable;

  const _StatusCard({
    required this.icon,
    required this.color,
    required this.label,
    this.detail,
    this.detailSelectable = false,
  });

  @override
  Widget build(BuildContext context) {
    // Status green / orange / red as small text: shifted to 4.5:1 on the card.
    final textColor = AppContrast.ensure(color, [
      AppColorTokens.of(context).bgSurface,
    ], darken: Theme.of(context).brightness != Brightness.dark);
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space2,
      ),
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).bgSurface,
        borderRadius: AppRadius.brMd,
        border: Border.all(color: color.withAlpha(80), width: 1),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space4,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Status row ────────────────────────────────────────────────
            Row(
              children: [
                Icon(icon, size: ScreenUtil().setWidth(32), color: color),
                SizedBox(width: AppSpacing.space2),
                Expanded(
                  child: Text(
                    label,
                    style: AppTypography.caption.copyWith(
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                ),
              ],
            ),

            // ── Detail row (gas estimate / revert reason) ─────────────────
            if (detail != null) ...[
              SizedBox(height: AppSpacing.space2),
              Padding(
                padding: EdgeInsets.only(left: ScreenUtil().setWidth(42)),
                child: detailSelectable
                    // SelectableText lets users long-press and copy the reason
                    ? SelectableText(
                        detail!,
                        style: AppTypography.caption.copyWith(
                          color: textColor,
                          height: 1.45,
                        ),
                      )
                    : Text(
                        detail!,
                        style: AppTypography.caption.copyWith(
                          color: AppColorTokens.of(context).textSecondary,
                          height: 1.45,
                        ),
                      ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
