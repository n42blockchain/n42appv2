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

/// 通用 UI 组件 mixin：收益卡片、功能卡片、工具项
mixin EarnPageWidgetsMixin on ConsumerState<EarnPage> {
  // ──────────────────────────────────────────────────────────────────────────
  //  总收益卡片（与 Mining V3 hero 同款品牌 overlay 渐变）
  // ──────────────────────────────────────────────────────────────────────────

  Widget buildEarningsCard(BuildContext context, EarnState earnState) {
    final maxApy = earnState.maxApy;
    final apyLabel = earnState.apyLoading
        ? S.of(context).g_key_earn_loading_apy
        : 'up to ${maxApy.toStringAsFixed(1)}% APY';
    final c = AppColorTokens.of(context);

    Color shade(Color color) => Color.alphaBlend(
      AppColorTokens.overlay.withValues(
        alpha: color.computeLuminance() > .25 ? .6 : .2,
      ),
      color,
    );

    return Padding(
      padding: EdgeInsets.all(AppSpacing.space6),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [shade(c.brand), shade(AppColorTokens.brandOnOverlay)],
          ),
          borderRadius: AppRadius.brXl,
        ),
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.space6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      S.of(context).g_key_earn_total_earnings,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.caption.copyWith(
                        color: AppColorTokens.onOverlaySecondary,
                      ),
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.space4,
                      vertical: AppSpacing.space2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColorTokens.overlay.withValues(alpha: 0.24),
                      borderRadius: AppRadius.brPill,
                    ),
                    child: earnState.apyLoading
                        ? SizedBox(
                            width: 30.0,
                            height: AppSpacing.space6,
                            child: LinearProgressIndicator(
                              backgroundColor: Colors.transparent,
                              color: AppColorTokens.onOverlayPrimary,
                            ),
                          )
                        : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.trending_up,
                                color: AppColorTokens.onOverlayPrimary,
                                size: 12.0,
                              ),
                              SizedBox(width: AppSpacing.space2),
                              Text(
                                apyLabel,
                                style: AppTypography.captionSm.copyWith(
                                  color: AppColorTokens.onOverlayPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                  ),
                ],
              ),
              SizedBox(height: AppSpacing.space4),
              Text(
                earnState.positionsLoading
                    ? '...'
                    : '\$${earnState.totalStakedUsd.toStringAsFixed(2)}',
                style: AppTypography.displayLg.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColorTokens.onOverlayPrimary,
                ),
              ),
              SizedBox(height: AppSpacing.space4),
              Row(
                children: [
                  _buildEarningsStat(
                    S.of(context).g_key_stake_title,
                    earnState.positionsLoading
                        ? '...'
                        : '\$${earnState.totalStakedUsd.toStringAsFixed(2)}',
                    Icons.account_balance,
                  ),
                  SizedBox(width: AppSpacing.space8),
                  _buildEarningsStat(
                    S.of(context).g_key_stake_rewards,
                    earnState.positionsLoading
                        ? '...'
                        : '\$${earnState.totalPendingRewardsUsd.toStringAsFixed(2)}',
                    Icons.stars,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEarningsStat(String label, String value, IconData icon) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, color: AppColorTokens.onOverlaySecondary, size: 14.0),
          SizedBox(width: AppSpacing.space2),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTypography.captionSm.copyWith(
                    color: AppColorTokens.onOverlaySecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  value,
                  style: AppTypography.caption.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColorTokens.onOverlayPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  //  功能卡片（横向滚动用）
  // ──────────────────────────────────────────────────────────────────────────

  Widget buildFeatureCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    String? badge,
    VoidCallback? onTap,
  }) {
    final c = AppColorTokens.of(context);
    return AppCard(
      onTap: onTap,
      padding: EdgeInsets.all(AppSpacing.space4),
      child: SizedBox(
        width: 115.0,
        height: 115.0,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: AppSpacing.space12,
                  height: AppSpacing.space12,
                  decoration: BoxDecoration(
                    color: c.brandSubtle,
                    borderRadius: AppRadius.brMd,
                  ),
                  child: Icon(icon, color: c.brandOnTint, size: 18.0),
                ),
                if (badge != null)
                  AppBadge(label: badge, tone: AppBadgeTone.brand),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.bodyStrong.copyWith(
                    color: c.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: AppSpacing.space2),
                Text(
                  subtitle,
                  style: AppTypography.captionSm.copyWith(
                    color: c.textSecondary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ──────────────────────────────────────────────────────────────────────────
  //  工具项（快捷工具区用）
  // ──────────────────────────────────────────────────────────────────────────

  Widget buildToolItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    VoidCallback? onTap,
  }) {
    return Expanded(
      child: AppTapArea(
        onTap: onTap,
        borderRadius: AppRadius.brMd,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36.0,
              height: 36.0,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: AppRadius.brMd,
              ),
              child: Icon(icon, color: color, size: AppSpacing.space8),
            ),
            SizedBox(height: AppSpacing.space2),
            Text(
              label,
              style: AppTypography.captionSm.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColorTokens.of(context).textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
