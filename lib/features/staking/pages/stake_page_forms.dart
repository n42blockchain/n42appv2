// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

// ignore_for_file: unused_element

part of 'stake_page.dart';

/// Form widgets: validator selector, amount input, quick buttons,
/// stake estimate, and stake button.
mixin _StakeFormsMixin on _StakeLogicMixin {
  // ── Validator selector ──────────────────────────────────────────────────

  Widget _buildValidatorSelector(
    BuildContext context,
    StakingProvider provider,
  ) {
    final itemBg = AppColorTokens.of(context).bgSurface;
    final subtitleColor = AppColorTokens.of(context).textSubtitle;
    final mainText = AppColorTokens.of(context).textPrimary;
    final su = ScreenUtil();

    return Material(
      // Card fill on the Material so the ripple is not hidden under it.
      color: itemBg,
      borderRadius: BorderRadius.circular(su.setWidth(12)),
      child: InkWell(
        onTap: () => _navigateToValidatorList(context, provider),
        borderRadius: BorderRadius.circular(su.setWidth(12)),
        child: Container(
          padding: EdgeInsets.all(su.setWidth(20)),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(su.setWidth(12)),
            border: Border.all(color: itemBg),
          ),
          child: Row(
            children: [
              if (provider.selectedValidator != null) ...[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        provider.selectedValidator!.name,
                        style: AppTypography.bodyStrong.copyWith(
                          color: mainText,
                        ),
                      ),
                      SizedBox(height: su.setWidth(4)),
                      Text(
                        '${S.of(context).g_key_stake_commission}: ${provider.selectedValidator!.commission.toStringAsFixed(1)}% | ${S.of(context).g_key_stake_apy}: ${provider.selectedValidator!.apy.toStringAsFixed(1)}%',
                        style: AppTypography.caption.copyWith(
                          color: subtitleColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ] else ...[
                Icon(
                  Icons.account_balance,
                  color: subtitleColor,
                  size: su.setWidth(36),
                ),
                SizedBox(width: su.setWidth(12)),
                Expanded(
                  child: Text(
                    S.of(context).g_key_stake_select_a_validator,
                    style: AppTypography.body.copyWith(color: subtitleColor),
                  ),
                ),
              ],
              Icon(Icons.chevron_right, color: subtitleColor),
            ],
          ),
        ),
      ),
    );
  }

  // ── Amount input ────────────────────────────────────────────────────────

  Widget _buildAmountInput(BuildContext context) {
    final c = AppColorTokens.of(context);
    final mainText = c.textPrimary;
    final su = ScreenUtil();

    // Large amount entry on a single hairline instead of a boxed field: the
    // box used to read as a disabled control because the theme leaked an
    // outline border into it. Balance sits on the label row as a reference.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              S.of(context).g_key_stake_amount,
              style: AppTypography.body.copyWith(
                fontWeight: FontWeight.w600,
                color: mainText,
              ),
            ),
            Text(
              S
                  .of(context)
                  .g_pred_balance(
                    _formatBigInt(_balance),
                    widget.protocol.chainSymbol,
                  ),
              style: AppTypography.caption.copyWith(color: c.textSubtitle),
            ),
          ],
        ),
        SizedBox(height: su.setWidth(12)),
        Container(
          padding: EdgeInsets.symmetric(vertical: su.setWidth(4)),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: c.border, width: 1)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: TextField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                  ],
                  style: AppTypography.displayLg.copyWith(color: mainText),
                  decoration: _borderlessInputDecoration(
                    hintText: '0.0',
                    hintStyle: TextStyle(color: c.textTertiary),
                  ),
                  onChanged: (_) {
                    setState(() {
                      _errorMessage = '';
                    });
                  },
                ),
              ),
              SizedBox(width: su.setWidth(12)),
              Text(
                widget.protocol.chainSymbol,
                style: AppTypography.title.copyWith(color: mainText),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuickAmountButtons(BuildContext context) {
    final su = ScreenUtil();
    return Row(
      children: [
        _buildQuickAmountButton(context, '25%', 0.25),
        SizedBox(width: su.setWidth(12)),
        _buildQuickAmountButton(context, '50%', 0.5),
        SizedBox(width: su.setWidth(12)),
        _buildQuickAmountButton(context, '75%', 0.75),
        SizedBox(width: su.setWidth(12)),
        _buildQuickAmountButton(context, 'MAX', 1.0),
      ],
    );
  }

  Widget _buildQuickAmountButton(
    BuildContext context,
    String label,
    double percentage,
  ) {
    final c = AppColorTokens.of(context);
    final isMax = percentage >= 1.0;

    // Outlined chips read as secondary controls; MAX is the emphasized one.
    return Expanded(
      // 44pt hit area (with ripple) around the chip.
      child: AppTapArea(
        onTap: () => _setQuickAmount(percentage),
        borderRadius: AppRadius.brMd,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
          decoration: BoxDecoration(
            color: isMax ? c.brandSubtle : Colors.transparent,
            borderRadius: AppRadius.brMd,
            border: Border.all(
              color: isMax ? c.brand : c.border,
              width: isMax ? 1.5 : 1,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: AppTypography.caption.copyWith(
                fontWeight: FontWeight.w700,
                color: isMax ? c.brandOnTint : c.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Sets the amount controller to the given percentage of the balance.
  void _setQuickAmount(double percentage) {
    final decimals = _getDecimals();
    final scaledAmount =
        _balance *
        BigInt.from((percentage * 1000).round()) ~/
        BigInt.from(1000);
    final divisor = BigInt.from(10).pow(decimals);
    final intPart = scaledAmount ~/ divisor;
    final fracPart = scaledAmount.remainder(divisor).abs();
    final fracStr = fracPart.toString().padLeft(decimals, '0');
    final displayFrac = fracStr.length > 6 ? fracStr.substring(0, 6) : fracStr;
    _amountController.text = '$intPart.$displayFrac';
  }

  // ── Stake estimate ──────────────────────────────────────────────────────

  Widget _buildStakeEstimate(BuildContext context, StakingProvider provider) {
    final amountText = _amountController.text;
    final amount = double.tryParse(amountText) ?? 0;
    final yearlyReward = amount * provider.currentApy / 100;
    final dailyReward = yearlyReward / 365;
    final c = AppColorTokens.of(context);
    final symbol = widget.protocol.chainSymbol;

    return Container(
      padding: EdgeInsets.all(AppSpacing.space6),
      decoration: BoxDecoration(
        color: c.bgSurface,
        borderRadius: AppRadius.brMd,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Rewards as two side-by-side metrics: the number is the hero, the
          // caption underneath explains the period.
          Row(
            children: [
              Expanded(
                child: _buildRewardMetric(
                  context,
                  label: S.of(context).g_key_stake_estimated_daily,
                  value: dailyReward.toStringAsFixed(6),
                  unit: symbol,
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: _buildRewardMetric(
                  context,
                  label: S.of(context).g_key_stake_estimated_yearly,
                  value: yearlyReward.toStringAsFixed(4),
                  unit: symbol,
                ),
              ),
            ],
          ),
          if (widget.protocol.isLiquid) ...[
            SizedBox(height: AppSpacing.space6),
            Divider(color: c.border, height: 1),
            SizedBox(height: AppSpacing.space6),
            _buildEstimateRow(
              context,
              label: S.of(context).g_key_stake_you_receive,
              value: '≈ $amountText ${widget.protocol.liquidTokenSymbol}',
              valueColor: c.textPrimary,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRewardMetric(
    BuildContext context, {
    required String label,
    required String value,
    required String unit,
  }) {
    final c = AppColorTokens.of(context);
    return Container(
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(color: c.bgBase, borderRadius: AppRadius.brSm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: AppTypography.caption.copyWith(color: c.textSubtitle),
          ),
          SizedBox(height: AppSpacing.space2),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  value,
                  style: AppTypography.title.copyWith(
                    fontWeight: FontWeight.w700,
                    color: c.success,
                  ),
                ),
                SizedBox(width: AppSpacing.space2),
                Text(
                  unit,
                  style: AppTypography.caption.copyWith(color: c.textSubtitle),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEstimateRow(
    BuildContext context, {
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: AppTypography.bodySm.copyWith(
              color: AppColorTokens.of(context).textSubtitle,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: AppTypography.bodySm.copyWith(
              fontWeight: FontWeight.w600,
              color: valueColor ?? AppColorTokens.of(context).success,
            ),
          ),
        ),
      ],
    );
  }

  // ── Stake button ────────────────────────────────────────────────────────

  Widget _buildStakeButton(BuildContext context, StakingProvider provider) {
    final c = AppColorTokens.of(context);
    final isValidatorRequired =
        _needsValidator() && provider.selectedValidator == null;
    final hasAmount = _amountController.text.trim().isNotEmpty;
    final amount = double.tryParse(_amountController.text) ?? 0;
    final isAmountValid = amount >= widget.protocol.minStakeAmount;
    final isEnabled = !isValidatorRequired && isAmountValid && !_isLoading;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: double.infinity,
          child: AppButton(
            label: _stakeButtonLabel(context, isValidatorRequired, hasAmount),
            loading: _isLoading,
            onPressed: isEnabled
                ? () => _performStake(context, provider)
                : null,
          ),
        ),
        // Minimum constraint moves out of the button label into quiet helper
        // text, so an untouched form reads as an invitation, not a broken
        // disabled state.
        SizedBox(height: AppSpacing.space4),
        Text(
          '${S.of(context).g_key_stake_min_stake}: ${widget.protocol.minStakeAmount} ${widget.protocol.chainSymbol}',
          textAlign: TextAlign.center,
          style: AppTypography.caption.copyWith(color: c.textSubtitle),
        ),
      ],
    );
  }

  String _stakeButtonLabel(
    BuildContext context,
    bool isValidatorRequired,
    bool hasAmount,
  ) {
    if (isValidatorRequired) {
      return S.of(context).g_key_stake_select_a_validator;
    }
    if (!hasAmount) {
      return S.of(context).g_ui3_enter_amount;
    }
    return S.of(context).g_key_stake_stake;
  }
}
