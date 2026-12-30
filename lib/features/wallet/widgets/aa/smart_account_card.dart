// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/aa/core/aa_config.dart';
import 'package:n42_wallet/features/wallet/aa/models/smart_account.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/deployment_status_indicator.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

/// One icon per account type; the color stays the brand tint everywhere.
IconData smartAccountTypeIcon(SmartAccountType type) => switch (type) {
  SmartAccountType.simpleAccount => Icons.account_balance_wallet_outlined,
  SmartAccountType.simple7702Account => Icons.flash_on_outlined,
  SmartAccountType.safe => Icons.shield_outlined,
  SmartAccountType.kernel => Icons.memory,
  SmartAccountType.biconomy => Icons.auto_awesome_outlined,
  SmartAccountType.custom => Icons.code,
};

/// Name, network, short address and deployment state of a smart account.
///
/// Draws no card of its own: place it in a [SectionGroup].
class SmartAccountCard extends StatelessWidget {
  final SmartAccount account;
  final VoidCallback? onTap;
  final bool showDetails;

  const SmartAccountCard({
    super.key,
    required this.account,
    this.onTap,
    this.showDetails = false,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.space8,
          10,
          AppSpacing.space4,
          10,
        ),
        child: Row(
          children: [
            SectionIcon(smartAccountTypeIcon(account.type)),
            SizedBox(width: AppSpacing.space6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    account.displayName,
                    style: AppTypography.headline.copyWith(
                      color: c.textPrimary,
                    ),
                  ),
                  Text(
                    '${account.shortAddress} · ${_network()}',
                    style: AppTypography.footnote.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
                  if (showDetails)
                    Text(
                      '${account.type.displayName}\n${_activity(s)}',
                      style: AppTypography.footnote.copyWith(
                        color: c.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
            SizedBox(width: AppSpacing.space4),
            DeploymentStatusIndicator(state: account.state),
            AppTapArea(
              tooltip: s.g_key_119,
              borderRadius: AppRadius.brPill,
              onTap: () {
                Clipboard.setData(ClipboardData(text: account.address));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(s.g_key_119),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
              child: Icon(Icons.copy, size: 18, color: c.textSecondary),
            ),
          ],
        ),
      ),
    );
  }

  String _network() {
    for (final entry in AAConfig.chainIds.entries) {
      if (entry.value == account.chainId) return entry.key;
    }
    return '#${account.chainId}';
  }

  String _activity(S s) => account.lastActivityAt == null
      ? '${s.g_key_aa_created} ${_formatDate(account.createdAt)}'
      : '${s.g_key_aa_last_activity} ${_formatDate(account.lastActivityAt!)}';

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
