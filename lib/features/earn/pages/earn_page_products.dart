// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/earn/provider/earn_provider.dart';
import 'package:n42_wallet/features/staking/models/staking_models.dart';
import 'package:n42_wallet/features/staking/pages/staking_home_page.dart';
import 'package:n42_wallet/features/staking/pages/staking_ui_helpers.dart';
import 'package:n42_wallet/features/earn/pages/earn_page.dart';
import 'package:n42_wallet/features/earn/pages/earn_page_logic.dart';
import 'package:n42_wallet/features/earn/pages/stablecoin_earn_page.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;

/// 产品区域 mixin：活跃产品列表、推荐产品列表
mixin EarnPageProductsMixin on ConsumerState<EarnPage>, EarnPageLogicMixin {
  void _pushStaking(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const StakingHomePage()),
    );
  }

  TextStyle _note(BuildContext context) => AppTypography.footnote.copyWith(
    color: AppColorTokens.of(context).textSecondary,
  );

  /// Staked positions; when there are none, a hint and the way to start.
  Widget buildActiveProducts(
    BuildContext context,
    EarnState earnState, {
    VoidCallback? onRetry,
  }) {
    final s = S.of(context);
    final active = earnState.onlyActive;
    final unbonding = earnState.unbondingPositions;
    final Widget body;
    if (earnState.positionsLoading) {
      body = const StakingSkeleton();
    } else if (active.isEmpty && unbonding.isEmpty) {
      body = AppCard(
        child: SizedBox(
          width: double.infinity,
          // A failed lookup must not read as "nothing staked".
          child: earnState.positionsIncomplete
              ? AppEmptyState(
                  icon: Icons.cloud_off_outlined,
                  title: s.g_key_5,
                  action: AppButton(
                    label: s.g_key_retry,
                    variant: AppButtonVariant.secondary,
                    expand: false,
                    onPressed: onRetry,
                  ),
                )
              : AppEmptyState(
                  icon: Icons.account_balance_wallet_outlined,
                  title: s.g_key_earn_no_positions,
                  action: AppButton(
                    label: s.g_key_earn_go_staking,
                    variant: AppButtonVariant.text,
                    expand: false,
                    onPressed: () => _pushStaking(context),
                  ),
                ),
        ),
      );
    } else {
      body = StakingGroup(
        children: [
          for (final p in [...active, ...unbonding])
            _buildPosition(context, earnState, p),
        ],
      );
    }

    return Padding(
      padding: AppSpacing.pageHorizontal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: stakingSectionHeader(
                  context,
                  s.g_key_earn_active_products,
                ),
              ),
              AppButton(
                label: s.g_key_earn_view_all,
                variant: AppButtonVariant.text,
                expand: false,
                onPressed: () => _pushStaking(context),
              ),
            ],
          ),
          body,
        ],
      ),
    );
  }

  Widget _buildPosition(
    BuildContext context,
    EarnState earnState,
    StakingPosition position,
  ) {
    final c = AppColorTokens.of(context);
    final protocol = position.protocol;
    final isUnbonding = position.status == StakingPositionStatus.unbonding;
    final apy = earnState.liveApy(protocol.chainType);

    return StakingRow(
      leading: stakingDefaultLogo(context, protocol),
      title: protocol.name,
      subtitle: isUnbonding
          ? AppBadge(
              label: S.of(context).g_key_stake_unbonding,
              tone: AppBadgeTone.warning,
            )
          : position.pendingRewards > BigInt.zero
          ? Text(
              '+${formatBigIntForChain(position.pendingRewards, protocol.chainType, protocol.chainSymbol)}',
              style: _note(context)
                  .copyWith(color: c.textOnTintOf(c.success, alpha: 0)),
            )
          : null,
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            formatBigIntForChain(
              position.stakedAmount,
              protocol.chainType,
              protocol.chainSymbol,
            ),
            style: AppTypography.headline.copyWith(color: c.textPrimary),
          ),
          if (!isUnbonding)
            Text(
              apy == null ? 'APY —' : '${apy.toStringAsFixed(1)}% APY',
              style: _note(context),
            ),
        ],
      ),
    );
  }

  /// Products with the rate fetched from the chain or protocol. A rate that
  /// is not available is "—"; no built-in figure is shown in its place.
  Widget buildRecommendedProducts(BuildContext context, EarnState earnState) {
    final s = S.of(context);
    Widget apy(StakingChainType chain) {
      final c = AppColorTokens.of(context);
      final value = earnState.liveApy(chain);
      return Text(
        earnState.apyLoading
            ? '...'
            : value == null
            ? '— ${s.g_key_stake_apy}'
            : '~${value.toStringAsFixed(1)}% ${s.g_key_stake_apy}',
        style: AppTypography.subheadline.copyWith(
          fontWeight: FontWeight.w600,
          color: value == null || earnState.apyLoading
              ? c.textSecondary
              : c.textOnTintOf(c.success, alpha: 0),
        ),
      );
    }

    return Padding(
      padding: AppSpacing.pageHorizontal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          stakingSectionHeader(context, s.g_key_earn_recommended),
          StakingGroup(
            children: [
              StakingRow(
                icon: Icons.attach_money_rounded,
                title: s.g_key_earn_stablecoin_title,
                subtitle: Text(
                  s.g_key_earn_stablecoin_desc,
                  style: _note(context),
                ),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        StablecoinEarnPage(walletAddress: walletAddress),
                  ),
                ),
              ),
              StakingRow(
                leading: stakingDefaultLogo(context, StakingProtocols.ethLido),
                title: 'ETH ${s.g_key_stake_title}',
                subtitle: Text(
                  s.g_key_earn_stake_eth_lido,
                  style: _note(context),
                ),
                trailing: apy(StakingChainType.ethereum),
                onTap: () => _pushStaking(context),
              ),
              StakingRow(
                leading: stakingDefaultLogo(
                  context,
                  StakingProtocols.solNative,
                ),
                title: 'SOL ${s.g_key_stake_title}',
                subtitle: Text(s.g_key_earn_native_sol, style: _note(context)),
                trailing: apy(StakingChainType.solana),
                onTap: () => _pushStaking(context),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
