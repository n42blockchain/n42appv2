// Copyright 2021-2026 N42 Inc. All rights reserved.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/features/mining_v2/pages/mining_node_detail_page.dart';
import 'package:n42_wallet/features/mining_v2/provider/mining_v2_provider.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_board.dart'
    show heroGradient;

/// The one hero panel of the mining page: status, balance and, for a staked
/// wallet, pause / start and the node details.
class MiningStatusWidget extends StatelessWidget {
  final MiningV2Provider mpValue;

  const MiningStatusWidget({super.key, required this.mpValue});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final isActive = mpValue.miningStatus;
    final staked = mpValue.depositsEnable == true;
    const primary = AppColorTokens.onOverlayPrimary;
    const secondary = AppColorTokens.onOverlaySecondary;
    final balance = staked
        ? (mpValue.beaconUnknown ? '—' : '${mpValue.balanceInBeacon}')
        : mpValue.walletNBalance?.toStringAsFixed(2) ?? '—';

    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: heroGradient(c),
        ),
        borderRadius: AppRadius.brXl,
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.space8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  isActive
                      ? Icons.verified_outlined
                      : Icons.pause_circle_outline,
                  size: 22,
                  color: primary,
                ),
                SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: Text(
                    isActive ? s.g_key_193 : s.g_mining_key_47,
                    style: AppTypography.bodyStrong.copyWith(color: primary),
                  ),
                ),
                if (mpValue.wsConnected)
                  Text(
                    s.g_mining_node_key3,
                    style: AppTypography.footnote.copyWith(color: secondary),
                  ),
                if (staked)
                  AppTapArea(
                    tooltip: s.g_key_aa_details,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const MiningNodeDetailPage(),
                      ),
                    ),
                    child: const Icon(
                      Icons.arrow_forward_ios,
                      size: 20,
                      color: secondary,
                    ),
                  ),
              ],
            ),
            SizedBox(height: AppSpacing.space8),
            Text(
              s.g_key_29,
              style: AppTypography.footnote.copyWith(color: secondary),
            ),
            SizedBox(height: AppSpacing.space2),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    balance,
                    style: AppTypography.hero.copyWith(color: primary),
                  ),
                  SizedBox(width: AppSpacing.space4),
                  Text(
                    CoinType.N.name,
                    style: AppTypography.titleLg.copyWith(color: secondary),
                  ),
                ],
              ),
            ),
            if (staked) ...[
              SizedBox(height: AppSpacing.space12),
              Theme(
                data: Theme.of(context).copyWith(
                  filledButtonTheme: FilledButtonThemeData(
                    style: FilledButton.styleFrom(
                      backgroundColor: primary,
                      foregroundColor: c.brandFill,
                    ),
                  ),
                ),
                child: AppButton(
                  label: isActive ? s.miningV3Pause : s.g_key_wallet_c4,
                  icon: isActive
                      ? Icons.pause_circle_outline
                      : Icons.play_circle_outline,
                  onPressed: () {
                    if (isActive) {
                      mpValue.disconnectWebSocket();
                    } else {
                      mpValue.checkAddressMiningStatus();
                    }
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
