// Copyright 2021-2026 N42 Inc. All rights reserved.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/mining_v2/provider/mining_v2_provider.dart';

/// Inactivity risk of a staked validator: level, score and what it means.
class MiningRiskCard extends StatelessWidget {
  final MiningV2Provider mpValue;

  const MiningRiskCard({super.key, required this.mpValue});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final unknown = mpValue.inactivityTitle.isEmpty;
    final score = double.tryParse(mpValue.inactivityScorePercentage) ?? 0.0;
    final (color, tone) = score <= kLowRiskThreshold
        ? (c.success, AppBadgeTone.success)
        : score <= kModerateRiskThreshold
        ? (c.warning, AppBadgeTone.warning)
        : (c.danger, AppBadgeTone.danger);

    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  s.g_mining_key_76,
                  style: AppTypography.footnote.copyWith(
                    color: c.textSecondary,
                  ),
                ),
              ),
              if (!unknown)
                AppBadge(label: mpValue.inactivityTitle, tone: tone, dot: true),
            ],
          ),
          SizedBox(height: AppSpacing.space2),
          Text(
            unknown ? '—' : '${mpValue.inactivityScorePercentage}%',
            style: AppTypography.titleLg.copyWith(color: c.textPrimary),
          ),
          SizedBox(height: AppSpacing.space6),
          Row(
            children: [
              for (final (i, value) in mpValue.inactivityScore.indexed) ...[
                if (i > 0) SizedBox(width: AppSpacing.space2),
                Expanded(child: _segment(c, value, color)),
              ],
            ],
          ),
          SizedBox(height: AppSpacing.space6),
          Text(
            s.g_mining_key_75,
            style: AppTypography.footnote.copyWith(color: c.textSecondary),
          ),
          if (!mpValue.beaconUnknown && mpValue.balanceInBeacon < 32) ...[
            SizedBox(height: AppSpacing.space6),
            Row(
              children: [
                Icon(Icons.warning_rounded, size: 18, color: c.warning),
                SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: Text(
                    s.g_mining_key_116(32),
                    style: AppTypography.footnote.copyWith(
                      color: c.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _segment(AppColorTokens c, double value, Color color) {
    return ClipRRect(
      borderRadius: AppRadius.brPill,
      child: ColoredBox(
        color: c.disabledBg,
        child: FractionallySizedBox(
          alignment: AlignmentDirectional.centerStart,
          widthFactor: value.clamp(0.0, 1.0),
          child: ColoredBox(color: color, child: const SizedBox(height: 6)),
        ),
      ),
    );
  }
}
