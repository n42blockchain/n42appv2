// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import 'package:n42_wallet/generated/l10n.dart';

/// Gas 代付标识
///
/// 显示交易是否由 Paymaster 赞助 Gas
class GasSponsorshipBadge extends StatelessWidget {
  final bool isSponsored;
  final String? sponsorName;
  final String? savedAmount;

  const GasSponsorshipBadge({
    super.key,
    required this.isSponsored,
    this.sponsorName,
    this.savedAmount,
  });

  @override
  Widget build(BuildContext context) {
    if (!isSponsored) return const SizedBox.shrink();

    final c = AppColorTokens.of(context);
    final detail = sponsorName != null
        ? '${S.of(context).g_key_aa_by} $sponsorName'
        : savedAmount != null
        ? '${S.of(context).g_key_aa_saved} $savedAmount'
        : null;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppBadge(
          label: S.of(context).g_key_aa_gas_sponsored,
          tone: AppBadgeTone.success,
          icon: Icons.card_giftcard,
        ),
        if (detail != null) ...[
          SizedBox(width: AppSpacing.space2),
          Expanded(
            child: Text(
              detail,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.captionSm.copyWith(
                color: c.textOnTintOf(c.success, alpha: 0.12),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// 简化版 Gas 代付标识 (仅图标)
class GasSponsoredIcon extends StatelessWidget {
  final bool isSponsored;
  final double size;

  const GasSponsoredIcon({
    super.key,
    required this.isSponsored,
    this.size = 20,
  });

  @override
  Widget build(BuildContext context) {
    if (!isSponsored) return const SizedBox.shrink();

    final success = AppColorTokens.of(context).success;
    return Container(
      padding: EdgeInsets.all(AppSpacing.space2),
      decoration: BoxDecoration(
        color: success.withAlpha(30),
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.card_giftcard, size: (size) * 0.5, color: success),
    );
  }
}
