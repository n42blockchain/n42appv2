// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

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
    final isExpiringSoon = ownedEns.isExpiringSoon;
    final isExpired = ownedEns.isExpired;

    return AppCard(
      onTap: onTap,
      padding: EdgeInsets.all(AppSpacing.space4),
      child: Row(
        children: [
          // 头像
          _buildAvatar(context),
          SizedBox(width: AppSpacing.space4),

          // 域名信息
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      ownedEns.name,
                      style: AppTypography.body.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColorTokens.of(context).textPrimary,
                      ),
                    ),
                    if (ownedEns.isPrimary) ...[
                      SizedBox(width: AppSpacing.space2),
                      AppBadge(
                        label: S.of(context).g_key_ens_primary,
                        tone: AppBadgeTone.success,
                      ),
                    ],
                  ],
                ),
                SizedBox(height: AppSpacing.space2),
                Row(
                  children: [
                    Icon(
                      isExpired
                          ? Icons.error_outline
                          : isExpiringSoon
                          ? Icons.warning_amber
                          : Icons.access_time,
                      size: AppSpacing.space4,
                      color: isExpired
                          ? AppColorTokens.of(context).danger
                          : isExpiringSoon
                          ? AppColorTokens.of(context).warning
                          : AppColorTokens.of(context).textSubtitle,
                    ),
                    SizedBox(width: AppSpacing.space2),
                    Flexible(
                      child: Text(
                        isExpired
                            ? S.of(context).g_key_ens_expired
                            : isExpiringSoon
                            ? '${ownedEns.daysUntilExpiry} ${S.of(context).g_key_ens_days_left}'
                            : ownedEns.formattedExpiresAt,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.caption.copyWith(
                          color: isExpired
                              ? AppColorTokens.of(context).danger
                              : isExpiringSoon
                              ? AppColorTokens.of(context).warning
                              : AppColorTokens.of(context).textSubtitle,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // 箭头
          Icon(
            Icons.chevron_right,
            size: 14.0,
            color: AppColorTokens.of(context).textSubtitle,
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar(BuildContext context) {
    if (ownedEns.avatar != null) {
      return ClipRRect(
        borderRadius: AppRadius.brLg,
        child: Image.network(
          ownedEns.avatar!,
          width: AppSpacing.space12,
          height: AppSpacing.space12,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => _buildDefaultAvatar(context),
        ),
      );
    }
    return _buildDefaultAvatar(context);
  }

  Widget _buildDefaultAvatar(BuildContext context) {
    return Container(
      width: AppSpacing.space12,
      height: AppSpacing.space12,
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).brand.withAlpha(30),
        borderRadius: AppRadius.brLg,
      ),
      child: Center(
        child: Text(
          ownedEns.name.isNotEmpty ? ownedEns.name[0].toUpperCase() : 'E',
          style: AppTypography.caption.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColorTokens.of(context).brand,
          ),
        ),
      ),
    );
  }
}
