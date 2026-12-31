// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import 'package:n42_wallet/features/staking/models/staking_models.dart';
import 'package:n42_wallet/features/staking/pages/staking_home_page.dart';
import 'package:n42_wallet/features/staking/pages/staking_home_page_logic.dart';
import 'package:n42_wallet/features/staking/pages/staking_ui_helpers.dart';
import 'package:n42_wallet/features/staking/provider/staking_provider.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Widgets mixin for [StakingHomePage].
///
/// Contains all UI builder methods for tabs, cards, and list items.
mixin StakingHomePageWidgetsMixin
    on State<StakingHomePage>, StakingHomePageLogicMixin {
  // ── Tab bar ──────────────────────────────────────────────────────────────────

  Widget buildTabBar(BuildContext context) {
    return stakingTabBar(context, tabController, [
      S.of(context).g_key_stake_protocols,
      S.of(context).g_key_stake_positions,
    ]);
  }

  // ── Protocols tab ────────────────────────────────────────────────────────────

  /// 协议列表 Tab
  Widget buildProtocolsTab(BuildContext context) {
    // DOT staking is not yet implemented; hide until backend support is ready
    final protocols = StakingHomePageLogicMixin.dotStakingEnabled
        ? StakingProtocols.all
        : StakingProtocols.all
              .where((p) => p.chainType != StakingChainType.polkadot)
              .toList();

    return RefreshIndicator(
      onRefresh: loadLiveApys,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.all(AppSpacing.space8),
        children: [
          StakingGroup(
            children: [
              for (final protocol in protocols)
                StakingRow(
                  leading: stakingLogo(context, protocol),
                  title: protocol.name,
                  subtitle: _buildProtocolNotes(context, protocol),
                  trailing: _buildApyColumn(context, protocol),
                  onTap: () => navigateToStakePage(context, protocol),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProtocolNotes(BuildContext context, StakingProtocol protocol) {
    final s = S.of(context);
    return Text(
      [
        protocol.chainSymbol,
        if (protocol.isLiquid) s.g_key_stake_liquid_tag,
        protocol.unbondingPeriodDays > 0
            ? s.g_key_stake_d_unbond(protocol.unbondingPeriodDays.toString())
            : s.g_key_stake_no_lock,
      ].join(' · '),
      style: AppTypography.footnote.copyWith(
        color: AppColorTokens.of(context).textSecondary,
      ),
    );
  }

  /// Only a rate fetched just now is shown; otherwise "—".
  Widget _buildApyColumn(BuildContext context, StakingProtocol protocol) {
    final c = AppColorTokens.of(context);
    final apy = liveApys[protocol.id];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          apy == null ? '—' : '${apy.toStringAsFixed(1)}%',
          style: AppTypography.headline.copyWith(
            color: apy == null
                ? c.textSecondary
                : c.textOnTintOf(c.success, alpha: 0),
          ),
        ),
        Text(
          loadingApys
              ? S.of(context).g_key_stake_updating
              : apy == null
              ? S.of(context).g_key_ens_unavailable
              : S.of(context).g_key_stake_apy,
          style: AppTypography.footnote.copyWith(color: c.textSecondary),
        ),
      ],
    );
  }

  // ── Positions tab ────────────────────────────────────────────────────────────

  /// 用户仓位 Tab
  Widget buildPositionsTab(BuildContext context) {
    return ListenableBuilder(
      listenable: provider,
      builder: (context, _) {
        if (provider.state == StakingState.loading) {
          return ListView(
            padding: EdgeInsets.all(AppSpacing.space8),
            children: const [StakingSkeleton(rows: 3)],
          );
        }

        if (provider.positions.isEmpty && provider.positionsIncomplete) {
          return AppEmptyState(
            icon: Icons.cloud_off_outlined,
            title: S.of(context).g_key_5,
            action: AppButton(
              label: S.of(context).g_key_retry,
              expand: false,
              onPressed: () =>
                  provider.loadAllUserPositions(widget.userAddresses!),
            ),
          );
        }

        if (provider.positions.isEmpty) {
          return stakingEmptyPositions(
            context,
            onStartStaking: () => tabController.animateTo(0),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            if (widget.userAddresses != null) {
              await provider.loadAllUserPositions(widget.userAddresses!);
            }
          },
          child: ListView(
            padding: EdgeInsets.all(AppSpacing.space8),
            children: [
              stakingStatsCard(
                context,
                provider.activePositions.length,
                averageLiveApy,
              ),
              SizedBox(height: AppSpacing.space12),
              if (provider.activePositions.isNotEmpty) ...[
                stakingSectionHeader(
                  context,
                  S.of(context).g_key_stake_active_positions,
                ),
                StakingGroup(
                  children: [
                    for (final p in provider.activePositions)
                      _buildPosition(context, p),
                  ],
                ),
              ],
              if (provider.unbondingPositions.isNotEmpty) ...[
                SizedBox(height: AppSpacing.space12),
                stakingSectionHeader(
                  context,
                  S.of(context).g_key_stake_unbonding,
                ),
                StakingGroup(
                  children: [
                    for (final p in provider.unbondingPositions)
                      _buildPosition(context, p),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildPosition(BuildContext context, StakingPosition position) {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    final note = AppTypography.footnote.copyWith(color: c.textSecondary);
    final apy = liveApys[position.protocol.id];
    final isUnbonding = position.status == StakingPositionStatus.unbonding;
    final symbol = position.protocol.chainSymbol;
    return StakingRow(
      leading: stakingLogo(context, position.protocol),
      title: position.protocol.name,
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (position.validator != null)
            Text(position.validator!.name, style: note),
          if (isUnbonding)
            AppBadge(
              label: position.unbondingDaysLeft == null
                  ? s.g_key_stake_unbonding
                  : s.g_key_stake_days_remaining(
                      position.unbondingDaysLeft.toString(),
                    ),
              tone: AppBadgeTone.warning,
              icon: Icons.hourglass_bottom,
            )
          else if (position.pendingRewards > BigInt.zero)
            Text(
              '${s.g_key_stake_rewards} ${formatAmount(position.pendingRewards, symbol)}',
              style: note.copyWith(color: c.textOnTintOf(c.success, alpha: 0)),
            ),
        ],
      ),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            formatAmount(position.stakedAmount, symbol),
            style: AppTypography.headline.copyWith(color: c.textPrimary),
          ),
          if (!isUnbonding)
            Text(
              '${apy == null ? '—' : '${apy.toStringAsFixed(1)}%'} ${s.g_key_stake_apy}',
              style: note,
            ),
        ],
      ),
    );
  }
}
