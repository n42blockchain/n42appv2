// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/features/widgets/section_parts.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/services/ens_registration_service.dart';

/// 已拥有 ENS 列表项
class EnsOwnedListItem extends StatelessWidget {
  final OwnedEns ownedEns;
  final VoidCallback? onTap;

  const EnsOwnedListItem({super.key, required this.ownedEns, this.onTap});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final (icon, tone, text) = ownedEns.isExpired
        ? (Icons.error_outline, c.danger, s.g_key_ens_expired)
        : ownedEns.isExpiringSoon
        ? (
            Icons.warning_amber,
            c.warning,
            '${ownedEns.daysUntilExpiry} ${s.g_key_ens_days_left}',
          )
        : (
            Icons.access_time,
            c.textSecondary,
            '${s.g_key_ens_expires}: ${ownedEns.formattedExpiresAt}',
          );
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space8,
          vertical: AppSpacing.space6,
        ),
        child: Row(
          children: [
            _buildAvatar(context),
            SizedBox(width: AppSpacing.space6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: AppSpacing.space4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        ownedEns.name,
                        style: AppTypography.headline.copyWith(
                          color: c.textPrimary,
                        ),
                      ),
                      if (ownedEns.isPrimary)
                        AppBadge(
                          label: s.g_key_ens_primary,
                          tone: AppBadgeTone.success,
                        ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.space2),
                  Row(
                    children: [
                      Icon(icon, size: 16, color: tone),
                      SizedBox(width: AppSpacing.space2),
                      Expanded(
                        child: Text(
                          text,
                          style: AppTypography.footnote.copyWith(
                            color: ownedEns.isExpired || ownedEns.isExpiringSoon
                                ? c.textPrimary
                                : c.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, size: 20, color: c.textTertiary),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(BuildContext context) {
    final fallback = SectionIcon(Icons.language);
    if (ownedEns.avatar == null) return fallback;
    return ClipOval(
      child: Image.network(
        ownedEns.avatar!,
        width: 40,
        height: 40,
        cacheWidth: (40 * MediaQuery.devicePixelRatioOf(context)).round(),
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback,
      ),
    );
  }
}
