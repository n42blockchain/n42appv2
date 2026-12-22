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
    final c = AppColorTokens.of(context);
    // Segmented capsule, matching the stake detail page. ListenableBuilder
    // keeps it in sync with TabBarView on both tap and swipe.
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      child: ListenableBuilder(
        listenable: tabController,
        builder: (context, _) {
          return SegmentedButton<int>(
            segments: [
              ButtonSegment(
                value: 0,
                label: Text(S.of(context).g_key_stake_protocols),
              ),
              ButtonSegment(
                value: 1,
                label: Text(S.of(context).g_key_stake_positions),
              ),
            ],
            selected: {tabController.index},
            showSelectedIcon: false,
            onSelectionChanged: (selection) {
              tabController.animateTo(selection.first);
            },
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.resolveWith((states) {
                return states.contains(WidgetState.selected)
                    ? c.brandFill
                    : c.bgSurface;
              }),
              foregroundColor: WidgetStateProperty.resolveWith((states) {
                return states.contains(WidgetState.selected)
                    ? c.onBrandFill
                    : c.textSecondary;
              }),
              textStyle: WidgetStateProperty.all(
                AppTypography.bodySm.copyWith(fontWeight: FontWeight.w600),
              ),
              side: WidgetStateProperty.all(BorderSide.none),
              padding: WidgetStateProperty.all(
                EdgeInsets.symmetric(
                  horizontal: AppSpacing.space8,
                  vertical: AppSpacing.space4,
                ),
              ),
            ),
          );
        },
      ),
    );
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

    return ListView.builder(
      padding: EdgeInsets.all(AppSpacing.space8),
      itemCount: protocols.length,
      itemBuilder: (context, index) {
        final protocol = protocols[index];
        return _buildProtocolCard(context, protocol);
      },
    );
  }

  Widget _buildProtocolCard(BuildContext context, StakingProtocol protocol) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      child: AppCard(
        onTap: () => navigateToStakePage(context, protocol),
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space6,
          vertical: AppSpacing.space6,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 协议 Logo — circular avatar to match the detail page.
            ClipRRect(
              borderRadius: AppRadius.brPill,
              child: protocol.logoUri.isNotEmpty
                  ? Image.network(
                      protocol.logoUri,
                      width: 28.0,
                      height: 28.0,
                      errorBuilder: (ctx, error, stackTrace) =>
                          stakingDefaultLogo(context, protocol),
                    )
                  : stakingDefaultLogo(context, protocol),
            ),
            SizedBox(width: AppSpacing.space4),
            // 协议信息
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildProtocolTags(context, protocol),
                  SizedBox(height: AppSpacing.space2),
                  Text(
                    protocol.description,
                    style: AppTypography.bodySm.copyWith(
                      color: c.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            SizedBox(width: AppSpacing.space4),
            // APY 和解绑期
            _buildApyColumn(context, protocol),
            SizedBox(width: AppSpacing.space2),
            Icon(Icons.chevron_right, color: c.textSecondary),
          ],
        ),
      ),
    );
  }

  Widget _buildProtocolTags(BuildContext context, StakingProtocol protocol) {
    final c = AppColorTokens.of(context);
    return Wrap(
      spacing: AppSpacing.space2,
      runSpacing: AppSpacing.space2,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          protocol.name,
          style: AppTypography.headline.copyWith(
            fontWeight: FontWeight.w600,
            color: c.textPrimary,
          ),
        ),
        stakingTag(
          context: context,
          label: protocol.chainSymbol,
          tone: AppBadgeTone.brand,
        ),
        if (protocol.isLiquid)
          stakingTag(
            context: context,
            label: S.of(context).g_key_stake_liquid_tag,
            tone: AppBadgeTone.success,
          ),
      ],
    );
  }

  Widget _buildApyColumn(BuildContext context, StakingProtocol protocol) {
    final isApyLoading = loadingApys && !liveApys.containsKey(protocol.id);
    final c = AppColorTokens.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        isApyLoading
            ? SizedBox(
                width: 10.0,
                height: 10.0,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(c.success),
                ),
              )
            : FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  '${(liveApys[protocol.id] ?? protocol.apy).toStringAsFixed(1)}%',
                  style: AppTypography.titleLg.copyWith(
                    fontWeight: FontWeight.w700,
                    color: c.success,
                  ),
                ),
              ),
        Text(
          isApyLoading
              ? S.of(context).g_key_stake_updating
              : S.of(context).g_key_stake_apy,
          style: AppTypography.caption.copyWith(color: c.textSubtitle),
        ),
        SizedBox(height: AppSpacing.space2),
        // Unbonding period as a quiet caption so it doesn't compete with APY.
        Text(
          protocol.unbondingPeriodDays > 0
              ? S
                    .of(context)
                    .g_key_stake_d_unbond(
                      protocol.unbondingPeriodDays.toString(),
                    )
              : S.of(context).g_key_stake_no_lock,
          style: AppTypography.caption.copyWith(color: c.textTertiary),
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
          return const Center(child: CircularProgressIndicator());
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
              stakingStatsCard(context, provider),
              SizedBox(height: AppSpacing.space6),
              if (provider.activePositions.isNotEmpty) ...[
                stakingSectionHeader(
                  context,
                  S.of(context).g_key_stake_active_positions,
                ),
                ...provider.activePositions.map(
                  (p) => _buildPositionCard(context, p),
                ),
              ],
              if (provider.unbondingPositions.isNotEmpty) ...[
                SizedBox(height: AppSpacing.space4),
                stakingSectionHeader(
                  context,
                  S.of(context).g_key_stake_unbonding,
                ),
                ...provider.unbondingPositions.map(
                  (p) => _buildPositionCard(context, p),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildPositionCard(BuildContext context, StakingPosition position) {
    final isUnbonding = position.status == StakingPositionStatus.unbonding;

    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space2),
      child: AppCard(
        padding: EdgeInsets.all(AppSpacing.space4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPositionHeader(context, position, isUnbonding),
            if (position.validator != null) ...[
              SizedBox(height: AppSpacing.space2),
              Text(
                '${S.of(context).g_key_stake_validator}: ${position.validator!.name}',
                style: AppTypography.caption.copyWith(color: c.textSecondary),
              ),
            ],
            SizedBox(height: AppSpacing.space4),
            _buildPositionAmounts(context, position),
            if (isUnbonding && position.unbondingDaysLeft != null) ...[
              SizedBox(height: AppSpacing.space4),
              _buildUnbondingBadge(context, position),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPositionHeader(
    BuildContext context,
    StakingPosition position,
    bool isUnbonding,
  ) {
    final c = AppColorTokens.of(context);
    return Row(
      children: [
        Flexible(
          child: Text(
            position.protocol.name,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.body.copyWith(
              fontWeight: FontWeight.w600,
              color: c.textPrimary,
            ),
          ),
        ),
        SizedBox(width: AppSpacing.space2),
        stakingTag(
          context: context,
          label: isUnbonding
              ? S.of(context).g_key_stake_unbonding
              : S.of(context).g_key_stake_active,
          tone: isUnbonding ? AppBadgeTone.warning : AppBadgeTone.success,
        ),
        const Spacer(),
        Flexible(
          child: Text(
            '${(liveApys[position.protocol.id] ?? position.protocol.apy).toStringAsFixed(1)}% ${S.of(context).g_key_stake_apy}',
            overflow: TextOverflow.ellipsis,
            style: AppTypography.bodySm.copyWith(color: c.success),
          ),
        ),
      ],
    );
  }

  Widget _buildPositionAmounts(BuildContext context, StakingPosition position) {
    final c = AppColorTokens.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).g_key_stake_staked,
              style: AppTypography.caption.copyWith(color: c.textSecondary),
            ),
            Text(
              formatAmount(
                position.stakedAmount,
                position.protocol.chainSymbol,
              ),
              style: AppTypography.body.copyWith(
                fontWeight: FontWeight.w600,
                color: c.textPrimary,
              ),
            ),
          ],
        ),
        if (position.pendingRewards > BigInt.zero)
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                S.of(context).g_key_stake_rewards,
                style: AppTypography.caption.copyWith(color: c.textSecondary),
              ),
              Text(
                formatAmount(
                  position.pendingRewards,
                  position.protocol.chainSymbol,
                ),
                style: AppTypography.body.copyWith(
                  fontWeight: FontWeight.w600,
                  color: c.success,
                ),
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildUnbondingBadge(BuildContext context, StakingPosition position) {
    return AppBadge(
      label: S
          .of(context)
          .g_key_stake_days_remaining(position.unbondingDaysLeft.toString()),
      tone: AppBadgeTone.warning,
      icon: Icons.hourglass_bottom,
    );
  }
}
