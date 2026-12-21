part of 'aa_send_page.dart';

/// Widget builder mixin for [_AASendPageState].
///
/// Builds all UI sections for the send page.
/// Requires [_AASendLogicMixin] to be applied first so that
/// state fields and logic methods are accessible.
mixin _AASendWidgetsMixin on _AASendLogicMixin {
  // ─── Theme helpers ──────────────────────────────────────────────────

  Color get _mainText => AppColorTokens.of(context).textPrimary;
  Color get _subText => AppColorTokens.of(context).textSubtitle;
  Color get _itemBg => AppColorTokens.of(context).bgSurface;

  TextStyle _sectionTitleStyle() => AppTypography.bodySm.copyWith(
    fontWeight: FontWeight.w600,
    color: _mainText,
  );

  // ─── From Section ───────────────────────────────────────────────────

  Widget buildFromSection() {
    final c = AppColorTokens.of(context);
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_wallet_sender_address,
            style: AppTypography.caption.copyWith(color: _subText),
          ),
          SizedBox(height: AppSpacing.space2),
          Row(
            children: [
              Container(
                width: 22.0,
                height: 22.0,
                decoration: BoxDecoration(
                  color: c.info.withAlpha(25),
                  borderRadius: AppRadius.brMd,
                ),
                child: Icon(
                  Icons.account_balance_wallet,
                  size: AppSpacing.space6,
                  color: c.info,
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.account.displayName,
                      style: AppTypography.bodySm.copyWith(
                        fontWeight: FontWeight.w600,
                        color: _mainText,
                      ),
                    ),
                    Text(
                      widget.account.shortAddress,
                      style: AppTypography.caption.copyWith(
                        fontFamily: 'monospace',
                        color: _subText,
                      ),
                    ),
                  ],
                ),
              ),
              const AppBadge(label: 'AA', tone: AppBadgeTone.success),
            ],
          ),
        ],
      ),
    );
  }

  // ─── To Section ─────────────────────────────────────────────────────

  Widget buildToSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).g_wallet_receiver_address,
          style: _sectionTitleStyle(),
        ),
        SizedBox(height: AppSpacing.space4),
        AppTextField(
          controller: toController,
          hint: S.of(context).g_key_41,
          onChanged: (_) => estimateGas(),
          suffix: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () {
                  // 扫码
                },
                tooltip: S.of(context).g_key_4,
                icon: const Icon(Icons.qr_code_scanner),
              ),
              IconButton(
                onPressed: () {
                  // 地址簿
                },
                tooltip: S.of(context).g_key_108,
                icon: const Icon(Icons.contacts_outlined),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ─── Amount Section ─────────────────────────────────────────────────

  Widget buildAmountSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                S.of(context).g_key_44,
                overflow: TextOverflow.ellipsis,
                style: _sectionTitleStyle(),
              ),
            ),
            Flexible(
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      '${S.of(context).g_key_43}: ${formatNativeBalance()} $selectedToken',
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.caption.copyWith(color: _subText),
                    ),
                  ),
                  AppButton(
                    label: S.of(context).g_key_197,
                    variant: AppButtonVariant.text,
                    expand: false,
                    onPressed: () async {
                      final bal = nativeBalance;
                      if (bal == null || bal == BigInt.zero) return;
                      // MAX 须预留 UserOp gas prefund——填满额会被 bundler
                      // 以 AA21 didn't pay prefund 拒绝(接线复审 P1-5)。
                      await estimateGas();
                      final gasWei =
                          (estimatedGas ?? BigInt.from(300000)) *
                          (maxFeePerGas ?? BigInt.from(2000000000));
                      // 1.5x 安全系数
                      final reserve = gasWei * BigInt.from(3) ~/ BigInt.two;
                      final usable = bal - reserve;
                      if (usable <= BigInt.zero) return;
                      amountController.text = formatWei(usable);
                      estimateGas();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.space4),
        Row(
          children: [
            Expanded(
              child: AppTextField(
                controller: amountController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                hint: '0.0',
                onChanged: (_) => estimateGas(),
              ),
            ),
            SizedBox(width: AppSpacing.space4),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.space4,
                vertical: AppSpacing.space4,
              ),
              decoration: BoxDecoration(
                color: _itemBg,
                borderRadius: AppRadius.brMd,
              ),
              child: Row(
                children: [
                  Text(
                    selectedToken,
                    style: AppTypography.body.copyWith(
                      fontWeight: FontWeight.w600,
                      color: _mainText,
                    ),
                  ),
                  Icon(Icons.arrow_drop_down, color: _subText),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ─── Paymaster Section ──────────────────────────────────────────────

  Widget buildPaymasterSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                S.of(context).g_key_aa_gas_payment,
                overflow: TextOverflow.ellipsis,
                style: _sectionTitleStyle(),
              ),
            ),
            AppButton(
              label: S.of(context).g_key_aa_change,
              variant: AppButtonVariant.text,
              expand: false,
              onPressed: selectPaymaster,
            ),
          ],
        ),
        SizedBox(height: AppSpacing.space4),
        PaymasterOptionCard(
          option: selectedPaymaster,
          isSelected: true,
          onTap: selectPaymaster,
        ),
      ],
    );
  }

  // ─── Gas Section ────────────────────────────────────────────────────

  Widget buildGasSection() {
    final isSponsored = selectedPaymaster.type == PaymasterType.sponsored;

    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space4),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Row(
                  children: [
                    Icon(
                      Icons.local_gas_station,
                      size: AppSpacing.space6,
                      color: _subText,
                    ),
                    SizedBox(width: AppSpacing.space2),
                    Flexible(
                      child: Text(
                        S.of(context).g_key_aa_estimated_gas,
                        style: AppTypography.caption.copyWith(color: _subText),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              _buildGasValue(isSponsored),
            ],
          ),
          if (isSponsored && estimatedGas != null) ...[
            SizedBox(height: AppSpacing.space2),
            GasSponsorshipBadge(
              isSponsored: true,
              savedAmount: formatGasCost(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildGasValue(bool isSponsored) {
    if (isEstimating) {
      return SizedBox(
        width: 10.0,
        height: 10.0,
        child: const CircularProgressIndicator(strokeWidth: 2),
      );
    }
    if (estimatedGas != null) {
      return Text(
        isSponsored ? S.of(context).g_key_aa_free : formatGasCost(),
        style: AppTypography.bodySm.copyWith(
          fontWeight: FontWeight.w600,
          color: isSponsored ? AppColorTokens.of(context).success : _mainText,
        ),
      );
    }
    return Text('-', style: AppTypography.bodySm.copyWith(color: _subText));
  }

  // ─── Send Button ────────────────────────────────────────────────────

  Widget buildSendButton() {
    final canSend =
        toController.text.isNotEmpty &&
        amountController.text.isNotEmpty &&
        estimatedGas != null &&
        !isEstimating &&
        !isSending;

    return AppButton(
      label: S.of(context).g_key_48,
      onPressed: canSend ? showTransactionPreview : null,
    );
  }
}
