// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/features/widgets/section_parts.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/services/ens_registration_service.dart';

/// ENS 价格显示卡片
class EnsPriceCard extends StatelessWidget {
  final EnsPrice price;

  const EnsPriceCard({super.key, required this.price});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final note = AppTypography.subheadline.copyWith(color: c.textSecondary);
    return AppCard(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.g_key_ens_total, style: note),
                Text(
                  price.formattedTotalPrice,
                  style: AppTypography.displayLg.copyWith(color: c.textPrimary),
                ),
                if (price.usdPrice != null)
                  Text(
                    '≈ \$${price.usdPrice!.toStringAsFixed(2)}',
                    style: note,
                  ),
                // 名称长度定价提示
                if (price.nameLength <= 4) ...[
                  SizedBox(height: AppSpacing.space4),
                  AppBadge(
                    label: price.nameLength == 3
                        ? s.g_key_ens_premium_name
                        : s.g_key_ens_standard_name,
                    tone: AppBadgeTone.warning,
                    icon: Icons.info_outline,
                  ),
                ],
              ],
            ),
          ),
          Divider(
            height: AppSpacing.space12,
            thickness: 0.5,
            indent: AppSpacing.space8,
            color: c.border,
          ),
          FactRow(
            label: s.g_key_ens_base_price,
            value: price.baseUnits != null
                ? EnsPrice.usdc(price.baseUnits!)
                : '${price.basePrice.toStringAsFixed(4)} ETH',
          ),
          if (price.premiumUnits != null) ...[
            if (price.premiumUnits! > 0)
              FactRow(label: '+', value: EnsPrice.usdc(price.premiumUnits!)),
          ] else
            FactRow(
              label: '${s.g_key_ens_annual_fee} x ${price.years}',
              value:
                  '${(price.annualPrice * price.years).toStringAsFixed(4)} ETH',
            ),
        ],
      ),
    );
  }
}
