// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/features/staking/models/staking_models.dart';
import 'package:n42_wallet/features/staking/provider/staking_provider.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

/// Stateless UI helpers shared across staking home page views.

Widget stakingDefaultLogo(BuildContext context, StakingProtocol protocol) {
  return Container(
    width: 28.0,
    height: 28.0,
    decoration: BoxDecoration(
      color: AppColorTokens.of(context).brandFill,
      shape: BoxShape.circle,
    ),
    child: Center(
      child: Text(
        protocol.chainSymbol.substring(0, 1),
        style: AppTypography.bodyStrong.copyWith(
          color: AppColorTokens.of(context).onBrandFill,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}

Widget stakingTag({
  required BuildContext context,
  required String label,
  AppBadgeTone tone = AppBadgeTone.neutral,
}) {
  return AppBadge(label: label, tone: tone);
}

Widget stakingStatsCard(BuildContext context, StakingProvider provider) {
  final stats = provider.getStats();
  final c = AppColorTokens.of(context);
  Color shade(Color color) => Color.alphaBlend(
    AppColorTokens.overlay.withValues(
      alpha: color.computeLuminance() > .25 ? .6 : .2,
    ),
    color,
  );

  return DecoratedBox(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [shade(c.brand), shade(AppColorTokens.brandOnOverlay)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: AppRadius.brXl,
    ),
    child: Padding(
      padding: EdgeInsets.all(AppSpacing.space6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_key_stake_overview,
            style: AppTypography.bodySm.copyWith(
              color: AppColorTokens.onOverlaySecondary,
            ),
          ),
          SizedBox(height: AppSpacing.space4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _stakingStatItem(
                S.of(context).g_key_stake_active_positions,
                stats.activePositions.toString(),
              ),
              _stakingStatItem(
                S.of(context).g_key_stake_avg_apy,
                '${stats.averageApy.toStringAsFixed(1)}%',
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget _stakingStatItem(String label, String value) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        value,
        style: AppTypography.title.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColorTokens.onOverlayPrimary,
        ),
      ),
      Text(
        label,
        style: AppTypography.caption.copyWith(
          color: AppColorTokens.onOverlaySecondary,
        ),
      ),
    ],
  );
}

Widget stakingEmptyPositions(
  BuildContext context, {
  required VoidCallback onStartStaking,
}) {
  return AppEmptyState(
    icon: Icons.savings_outlined,
    title: S.of(context).g_key_stake_no_positions_yet,
    action: AppButton(
      label: S.of(context).g_key_stake_start_staking,
      onPressed: onStartStaking,
      expand: false,
    ),
  );
}

Widget stakingSectionHeader(BuildContext context, String title) {
  return Padding(
    padding: EdgeInsets.only(bottom: AppSpacing.space2),
    child: Text(
      title,
      style: AppTypography.body.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColorTokens.of(context).textPrimary,
      ),
    ),
  );
}
