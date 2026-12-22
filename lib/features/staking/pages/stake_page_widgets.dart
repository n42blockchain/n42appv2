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
    return ListenableBuilder(
      listenable: _provider,
      builder: (context, _) {
        final provider = _provider;
        final c = AppColorTokens.of(context);
        Color shade(Color color) => Color.alphaBlend(
          AppColorTokens.overlay.withValues(
            alpha: color.computeLuminance() > .25 ? .6 : .2,
          ),
          color,
        );
        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.space8,
            vertical: AppSpacing.space4,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [shade(c.brand), shade(AppColorTokens.brandOnOverlay)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: AppRadius.brXl,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.space6,
                vertical: AppSpacing.space6,
              ),
              child: Row(
                children: [
                  // Logo
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14.0),
                    child: widget.protocol.logoUri.isNotEmpty
                        ? Image.network(
                            widget.protocol.logoUri,
                            width: 28.0,
                            height: 28.0,
                            errorBuilder: (context, error, stackTrace) =>
                                _buildDefaultLogo(),
                          )
                        : _buildDefaultLogo(),
                  ),
                  SizedBox(width: AppSpacing.space4),

                  // Protocol info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                widget.protocol.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.headline.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppColorTokens.onOverlayPrimary,
                                ),
                              ),
                            ),
                            if (widget.protocol.isLiquid) ...[
                              SizedBox(width: AppSpacing.space2),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppSpacing.space2,
                                  vertical: AppSpacing.space2,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColorTokens.overlay.withValues(
                                    alpha: 0.24,
                                  ),
                                  borderRadius: AppRadius.brPill,
                                ),
                                child: Text(
                                  S.of(context).g_key_stake_liquid_tag,
                                  style: AppTypography.captionSm.copyWith(
                                    color: AppColorTokens.onOverlayPrimary,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        SizedBox(height: AppSpacing.space2),
                        Text(
                          widget.protocol.isLiquid
                              ? S.of(context).g_key_stake_liquid_staking_label
                              : S
                                    .of(context)
                                    .g_key_stake_d_unbond(
                                      widget.protocol.unbondingPeriodDays
                                          .toString(),
                                    ),
                          style: AppTypography.caption.copyWith(
                            color: AppColorTokens.onOverlaySecondary,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // APY — the headline number, wrapped in a soft chip so it reads
                  // as the key selling point at a glance.
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.space4,
                      vertical: AppSpacing.space2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColorTokens.overlay.withValues(alpha: 0.24),
                      borderRadius: AppRadius.brMd,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${provider.currentApy.toStringAsFixed(1)}%',
                          style: AppTypography.displayLg.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColorTokens.onOverlayPrimary,
                          ),
                        ),
                        Text(
                          S.of(context).g_key_stake_apy,
                          style: AppTypography.caption.copyWith(
                            color: AppColorTokens.onOverlaySecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildDefaultLogo() {
    return Container(
      width: 28.0,
      height: 28.0,
      decoration: BoxDecoration(
        color: AppColorTokens.overlay.withValues(alpha: 0.24),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          widget.protocol.chainSymbol.substring(0, 1),
          style: AppTypography.bodyStrong.copyWith(
            color: AppColorTokens.onOverlayPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // ── Tab bar ─────────────────────────────────────────────────────────────

  Widget _buildTabBar(BuildContext context) {
    final c = AppColorTokens.of(context);
    // Segmented capsule instead of a full-width underline tab bar. It stays
    // in sync with the TabController (including swipes) via ListenableBuilder,
    // so TabBarView and the selector never disagree.
    return Padding(
      padding: AppSpacing.pageHorizontal,
      child: ListenableBuilder(
        listenable: _tabController,
        builder: (context, _) {
          return SegmentedButton<int>(
            segments: [
              ButtonSegment(
                value: 0,
                label: Text(S.of(context).g_key_stake_stake),
              ),
              ButtonSegment(
                value: 1,
                label: Text(S.of(context).g_key_stake_unstake),
              ),
            ],
            selected: {_tabController.index},
            showSelectedIcon: false,
            onSelectionChanged: (selection) {
              _tabController.animateTo(selection.first);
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
                AppTypography.body.copyWith(fontWeight: FontWeight.w600),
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

  // ── Stake tab ───────────────────────────────────────────────────────────

  Widget _buildStakeTab(BuildContext context) {
    return ListenableBuilder(
      listenable: _provider,
      builder: (context, _) {
        final provider = _provider;
        return SingleChildScrollView(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
              SizedBox(height: AppSpacing.space6),

              // Error message
              if (_errorMessage.isNotEmpty) ...[
                _buildErrorBanner(context),
                SizedBox(height: AppSpacing.space6),
              ],

              // Stake button
              _buildStakeButton(context, provider),
            ],
          ),
        );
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
        return SingleChildScrollView(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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

              SizedBox(height: AppSpacing.space6),

              // Error message
              if (_errorMessage.isNotEmpty) ...[
                _buildErrorBanner(context),
                SizedBox(height: AppSpacing.space6),
              ],

              // Unstake button
              _buildUnstakeButton(context, provider),
            ],
          ),
        );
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
              style: AppTypography.caption.copyWith(color: c.danger),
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
