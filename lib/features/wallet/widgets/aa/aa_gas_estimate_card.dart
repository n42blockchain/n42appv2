// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/gas_sponsorship_badge.dart';
import 'package:n42_wallet/generated/l10n.dart';

class AAGasEstimateCard extends StatelessWidget {
  const AAGasEstimateCard({
    super.key,
    required this.isEstimating,
    required this.isSponsored,
    required this.cost,
    required this.title,
    this.icon,
  });

  final bool isEstimating;
  final bool isSponsored;
  final String? cost;
  final String title;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 20, color: c.textSecondary),
                SizedBox(width: AppSpacing.space4),
              ],
              Expanded(
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: AppSpacing.space8,
                  children: [
                    Text(
                      title,
                      style: AppTypography.subheadline.copyWith(
                        color: c.textSecondary,
                      ),
                    ),
                    _buildValue(context, c.textSecondary),
                  ],
                ),
              ),
            ],
          ),
          if (isSponsored && cost != null) ...[
            SizedBox(height: AppSpacing.space4),
            GasSponsorshipBadge(isSponsored: true, savedAmount: cost),
          ],
        ],
      ),
    );
  }

  Widget _buildValue(BuildContext context, Color subtitle) {
    if (isEstimating) {
      return const SizedBox.square(
        dimension: 20,
        child: CircularProgressIndicator(strokeWidth: 2),
      );
    }
    final value = cost;
    if (value == null) {
      return Text(
        '-',
        style: AppTypography.subheadline.copyWith(color: subtitle),
      );
    }
    final colors = AppColorTokens.of(context);
    return Text(
      isSponsored ? S.of(context).g_key_aa_free : value,
      textAlign: TextAlign.end,
      style: AppTypography.headline.copyWith(
        fontWeight: FontWeight.w600,
        color: isSponsored
            ? colors.textOnTintOf(colors.success, alpha: 0.12)
            : colors.textPrimary,
      ),
    );
  }
}
