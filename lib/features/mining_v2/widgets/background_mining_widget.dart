// Copyright 2021-2026 N42 Inc. All rights reserved.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/mining_v2/pages/mining_background.dart';
import 'package:n42_wallet/features/mining_v2/provider/mining_v2_provider.dart';

/// Background Mining Widget
///
/// Shows background mining status and launch button.
/// Only visible when deposits are enabled.
class BackgroundMiningWidget extends StatelessWidget {
  final MiningV2Provider mpValue;

  const BackgroundMiningWidget({super.key, required this.mpValue});

  @override
  Widget build(BuildContext context) {
    if (mpValue.depositsEnable == false) {
      return const SizedBox.shrink();
    }

    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final isEnabled = mpValue.depositsEnable == true;

    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  s.g_mining_key_9,
                  style: AppTypography.body.copyWith(color: c.textPrimary),
                ),
                const SizedBox(height: 2),
                Text(
                  isEnabled
                      ? s.g_key_mining_available
                      : s.g_key_mining_requires_staking,
                  style: AppTypography.footnote.copyWith(
                    color: c.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: AppSpacing.space4),
          AppButton(
            label: s.g_key_wallet_c4,
            variant: AppButtonVariant.secondary,
            expand: false,
            onPressed: isEnabled
                ? () => MiningBackground().backgroundStart()
                : null,
          ),
        ],
      ),
    );
  }
}
