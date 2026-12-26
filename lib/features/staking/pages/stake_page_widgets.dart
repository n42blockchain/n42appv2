// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

// ignore_for_file: unused_element

part of 'stake_page.dart';

/// View mixin: top-level page structure (protocol card, tab bar, tab entries).
mixin _StakeViewsMixin
    on _StakeLogicMixin, _StakeFormsMixin, _StakeSectionsMixin {
  TabController get _tabController;

  // ── Protocol info card ──────────────────────────────────────────────────

  Widget _buildProtocolInfoCard(BuildContext context) {
    final s = S.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      child: StakingGroup(
        children: [
          StakingRow(
            leading: stakingLogo(context, widget.protocol),
            title: widget.protocol.name,
            subtitle: Text(
              widget.protocol.isLiquid
                  ? s.g_key_stake_liquid_staking_label
                  : s.g_key_stake_d_unbond(
                      widget.protocol.unbondingPeriodDays.toString(),
                    ),
              style: AppTypography.footnote.copyWith(
                color: AppColorTokens.of(context).textSecondary,
              ),
            ),
            trailing: ListenableBuilder(
              listenable: _provider,
              builder: (context, _) => _buildApy(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildApy(BuildContext context) {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    final live = _provider.apyIsLive;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          live ? '${_provider.currentApy.toStringAsFixed(1)}%' : '—',
          style: AppTypography.titleLg.copyWith(
            color: live ? c.textOnTintOf(c.success, alpha: 0) : c.textSecondary,
          ),
        ),
        Text(
          live
              ? s.g_key_stake_apy
              : _provider.state == StakingState.loading
              ? s.g_key_stake_updating
              : s.g_key_ens_unavailable,
          style: AppTypography.footnote.copyWith(color: c.textSecondary),
        ),
      ],
    );
  }

  // ── Tab bar ─────────────────────────────────────────────────────────────

  Widget _buildTabBar(BuildContext context) => stakingTabBar(
    context,
    _tabController,
    [S.of(context).g_key_stake_stake, S.of(context).g_key_stake_unstake],
  );

  /// Scrolling form with its action pinned below, above the safe area.
  Widget _buildForm(BuildContext context, List<Widget> fields, Widget action) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.all(AppSpacing.space8),
            children: fields,
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.space8,
            AppSpacing.space4,
            AppSpacing.space8,
            AppSpacing.space8,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_errorMessage.isNotEmpty) ...[
                _buildErrorBanner(context),
                SizedBox(height: AppSpacing.space6),
              ],
              action,
            ],
          ),
        ),
      ],
    );
  }

  // ── Stake tab ───────────────────────────────────────────────────────────

  Widget _buildStakeTab(BuildContext context) {
    return ListenableBuilder(
      listenable: _provider,
      builder: (context, _) {
        final provider = _provider;
        return _buildForm(context, [
          // Validator selector (if needed)
          if (_needsValidator()) ...[
            _buildSectionTitle(
              context,
              S.of(context).g_key_stake_select_validator,
            ),
            SizedBox(height: AppSpacing.space4),
            _buildValidatorSelector(context, provider),
            SizedBox(height: AppSpacing.space6),
          ],

          // Amount input (label and balance are rendered inside it)
          _buildAmountInput(context),
          SizedBox(height: AppSpacing.space4),
          _buildQuickAmountButtons(context),
          SizedBox(height: AppSpacing.space6),

          // Stake estimate
          _buildStakeEstimate(context, provider),
        ], _buildStakeButton(context, provider));
      },
    );
  }

  // ── Unstake tab ─────────────────────────────────────────────────────────

  Widget _buildUnstakeTab(BuildContext context) {
    return ListenableBuilder(
      listenable: _provider,
      builder: (context, _) {
        final provider = _provider;

        // Liquid staking (ETH Lido): redirect to DEX Swap
        if (widget.protocol.isLiquid) {
          return _buildLiquidUnstakeView(context);
        }

        // Non-liquid staking (SOL / ATOM): show positions + unstake actions
        return _buildForm(context, [
          // Unbonding warning
          _buildUnbondingWarning(context),

          SizedBox(height: AppSpacing.space6),

          // Active positions list
          _buildSectionTitle(
            context,
            S.of(context).g_key_stake_select_position,
          ),
          SizedBox(height: AppSpacing.space4),
          _buildPositionSelector(context),

          // Partial unbond amount input (ATOM only)
          if (_selectedPosition != null &&
              widget.protocol.chainType == StakingChainType.cosmos) ...[
            SizedBox(height: AppSpacing.space6),
            _buildSectionTitle(
              context,
              S.of(context).g_key_stake_amount_unstake,
            ),
            SizedBox(height: AppSpacing.space4),
            _buildUnstakeAmountInput(context),
            SizedBox(height: AppSpacing.space4),
            _buildQuickUnstakeButtons(context),
          ],
        ], _buildUnstakeButton(context, provider));
      },
    );
  }

  // ── Shared sub-widgets ──────────────────────────────────────────────────

  Widget _buildErrorBanner(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Container(
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        color: c.danger.withAlpha(20),
        borderRadius: AppRadius.brSm,
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline, color: c.danger, size: AppSpacing.space8),
          SizedBox(width: AppSpacing.space2),
          Expanded(
            child: Text(
              _errorMessage,
              style: AppTypography.footnote.copyWith(
                color: c.textOnTintOf(c.danger),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: AppTypography.body.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColorTokens.of(context).textPrimary,
      ),
    );
  }
}
