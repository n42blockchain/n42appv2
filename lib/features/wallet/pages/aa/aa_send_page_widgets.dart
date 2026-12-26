part of 'aa_send_page.dart';

/// Widget builder mixin for [_AASendPageState].
///
/// Builds all UI sections for the send page.
/// Requires [_AASendLogicMixin] to be applied first so that
/// state fields and logic methods are accessible.
mixin _AASendWidgetsMixin on _AASendLogicMixin {
  // ─── From Section ───────────────────────────────────────────────────

  Widget buildFromSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(S.of(context).g_wallet_sender_address),
        SectionGroup(
          children: [
            SectionRow(
              icon: smartAccountTypeIcon(widget.account.type),
              title: widget.account.displayName,
              subtitle: widget.account.shortAddress,
              trailing: const AppBadge(label: 'AA', tone: AppBadgeTone.success),
            ),
          ],
        ),
      ],
    );
  }

  // ─── To Section ─────────────────────────────────────────────────────

  Widget buildToSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(S.of(context).g_wallet_receiver_address),
        AppTextField(
          controller: toController,
          hint: S.of(context).g_key_41,
          onChanged: (_) => onInputChanged(),
          suffix: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () => performScanQR(
                  context,
                  controller: toController,
                  onAddress: (_) => onInputChanged(),
                ),
                tooltip: S.of(context).g_key_4,
                icon: const Icon(Icons.qr_code_scanner),
              ),
              IconButton(
                onPressed: pickFromAddressBook,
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
        SectionTitle(
          S.of(context).g_key_44,
          trailing: AppButton(
            label: S.of(context).g_key_197,
            variant: AppButtonVariant.text,
            expand: false,
            onPressed: () async {
              final bal = nativeBalance;
              if (bal == null || bal == BigInt.zero) return;
              // MAX 须预留 UserOp gas prefund——填满额会被 bundler
              // 以 AA21 didn't pay prefund 拒绝(接线复审 P1-5)。
              await estimateGas();
              if (!mounted) return;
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
        ),
        AppTextField(
          controller: amountController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          hint: '0.0',
          onChanged: (_) => onInputChanged(),
          suffix: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space6),
            child: Center(
              widthFactor: 1,
              heightFactor: 1,
              child: Text(
                selectedToken,
                style: AppTypography.headline.copyWith(
                  color: AppColorTokens.of(context).textPrimary,
                ),
              ),
            ),
          ),
        ),
        SizedBox(height: AppSpacing.space4),
        Text(
          '${S.of(context).g_key_43}: ${formatNativeBalance()} $selectedToken',
          style: AppTypography.footnote.copyWith(
            color: AppColorTokens.of(context).textSecondary,
          ),
        ),
      ],
    );
  }

  // ─── Paymaster Section ──────────────────────────────────────────────

  Widget buildPaymasterSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          S.of(context).g_key_aa_gas_payment,
          trailing: AppButton(
            label: S.of(context).g_key_aa_change,
            variant: AppButtonVariant.text,
            expand: false,
            onPressed: selectPaymaster,
          ),
        ),
        SectionGroup(
          children: [
            PaymasterOptionCard(
              option: selectedPaymaster,
              isSelected: true,
              onTap: selectPaymaster,
            ),
          ],
        ),
      ],
    );
  }

  // ─── Gas Section ────────────────────────────────────────────────────

  Widget buildGasSection() {
    final isSponsored = selectedPaymaster.type == PaymasterType.sponsored;

    final cost = estimatedGas == null
        ? null
        : formatAaGasCost(estimatedGas, maxFeePerGas) ?? '-';

    return AAGasEstimateCard(
      title: S.of(context).g_key_aa_estimated_gas,
      icon: Icons.local_gas_station_outlined,
      isEstimating: isEstimating,
      isSponsored: isSponsored,
      cost: cost,
    );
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
