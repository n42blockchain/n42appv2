// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/earn/provider/earn_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;
import 'package:n42_wallet/features/earn/pages/earn_page.dart';

/// Building blocks of the earn page: the leading amount, shortcuts and tools.
mixin EarnPageWidgetsMixin on ConsumerState<EarnPage> {
  /// Total staked value. A total that cannot be computed is "—" plus the
  /// reason, never $0.00.
  Widget buildEarningsCard(
    BuildContext context,
    EarnState earnState, {
    VoidCallback? onRetry,
  }) {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    final loading = earnState.positionsLoading;
    final staked = loading ? null : earnState.stakedUsd;
    final rewards = loading ? null : earnState.pendingRewardsUsd;
    final note = AppTypography.footnote.copyWith(color: c.textSecondary);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      child: Column(
        children: [
          Text(s.g_key_stake_staked, style: note),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              staked == null ? '—' : '\$${staked.toStringAsFixed(2)}',
              style: AppTypography.hero.copyWith(color: c.textPrimary),
            ),
          ),
          if (loading)
            Text(s.g_key_stake_updating, style: note)
          else if (earnState.positionsIncomplete)
            AppTapArea(
              onTap: onRetry,
              child: Text(
                s.g_audit_defi_error,
                textAlign: TextAlign.center,
                style: note,
              ),
            )
          else if (staked == null)
            Text(s.g_wallet_prices_unavailable, style: note)
          else if (rewards != null && rewards > 0)
            Text(
              '${s.g_key_stake_rewards} \$${rewards.toStringAsFixed(2)}',
              style: note,
            ),
        ],
      ),
    );
  }

  /// Round shortcut with its name below; only the main action is filled.
  Widget buildFeatureCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    bool primary = false,
    VoidCallback? onTap,
  }) {
    final c = AppColorTokens.of(context);
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.brXl,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: primary ? c.brandFill : c.brandSubtle,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 24,
                  color: primary ? c.onBrandFill : c.brandOnTint,
                ),
              ),
              SizedBox(height: AppSpacing.space2),
              Text(
                title,
                textAlign: TextAlign.center,
                style: AppTypography.footnote.copyWith(
                  color: c.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildToolItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    VoidCallback? onTap,
  }) {
    final c = AppColorTokens.of(context);
    return Expanded(
      child: AppTapArea(
        onTap: onTap,
        borderRadius: AppRadius.brMd,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: c.textSecondary, size: 24),
              SizedBox(height: AppSpacing.space4),
              Text(
                label,
                style: AppTypography.footnote.copyWith(color: c.textPrimary),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
