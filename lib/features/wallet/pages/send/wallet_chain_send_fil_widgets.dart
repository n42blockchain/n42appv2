part of 'wallet_chain_send_fil.dart';

/// UI widget build methods for [_WalletChainSendFilState].
///
/// Depends on [_FilSendLogicMixin] for all shared state and business methods.
mixin _FilSendWidgetsMixin on _FilSendLogicMixin {
  /// Theme color shortcut

  EdgeInsets get _pageMargin => EdgeInsets.all(AppSpacing.space8);

  /// Pill-shaped action button (blue bg, white text, fully rounded)
  /// Visual pill used inside [AppFieldAction]; hit target comes from the field.
  Widget _pastePill(String label, AppColorTokens c) {
    return Padding(
      padding: EdgeInsets.only(left: AppSpacing.space2),
      child: Container(
        height: 30.0,
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
        decoration: BoxDecoration(
          color: c.brandFill,
          borderRadius: AppRadius.brPill,
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: AppTypography.bodySm.copyWith(color: c.onBrandFill),
        ),
      ),
    );
  }

  Widget toWidget() {
    final c = AppColorTokens.of(context);
    return Container(
      margin: _pageMargin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_wallet_receiver_address,
            style: AppTypography.body.copyWith(color: c.textPrimary),
          ),
          SizedBox(height: AppSpacing.space4),
          AppTextField(
            variant: AppTextFieldVariant.standard,
            hint: S.of(context).g_key_155,
            hintStyle: AppTypography.body.copyWith(color: c.textTertiary),
            errorMessage: toErrorMessage,
            controller: toTextEditingController,
            focusNode: toNode,
            textInputAction: TextInputAction.next,
            keyboardType: TextInputType.text,
            maxLines: 1,
            onEditingComplete: () {
              FocusScope.of(context).requestFocus(valueNode);
              toAddressCheck(toTextEditingController.text);
            },
            actions: [
              AppFieldAction(
                child: Image.asset(
                  'assets/wallet/scan.png',
                  width: AppSpacing.space6,
                  height: AppSpacing.space6,
                  color: c.brand,
                ),
                onTap: scanQR,
              ),
              AppFieldAction(
                child: _pastePill(S.of(context).g_key_166, c),
                onTap: () async {
                  final cd = await Clipboard.getData(Clipboard.kTextPlain);
                  if (!mounted) return;
                  if (cd?.text != null && cd!.text != 'null') {
                    toTextEditingController.text = cd.text ?? '';
                    setState(() {});
                    toAddressCheck(cd.text ?? '');
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget amountWidget() {
    final c = AppColorTokens.of(context);
    return Container(
      margin: _pageMargin,
      child: Column(
        children: [
          Row(
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 100.0),
                child: Text(
                  S.of(context).g_key_44,
                  style: AppTypography.body.copyWith(color: c.textPrimary),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(child: amountBalanceWidget()),
            ],
          ),
          SizedBox(height: AppSpacing.space4),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTextField(
                  variant: AppTextFieldVariant.standard,
                  hint: S.of(context).g_key_44,
                  hintStyle: AppTypography.displayLg.copyWith(
                    color: c.textTertiary,
                  ),
                  controller: valueTextEditingController,
                  focusNode: valueNode,
                  textInputAction: TextInputAction.next,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  maxLines: 1,
                  fontSize: AppTypography.displayLg.fontSize,
                  textAlignVertical: TextAlignVertical.center,
                  errorMessage: amountErrorMessage,
                  onChanged: (value) => amountCheck(value: value),
                  onEditingComplete: () {
                    amountCheck();
                    FocusScope.of(context).requestFocus(toNode);
                  },
                  actions: [
                    SendFormActions.max(context: context, onTap: maxTag),
                  ],
                ),
                Divider(
                  height: 0.5,
                  indent: AppSpacing.space4,
                  endIndent: AppSpacing.space4,
                ),
                ownerAddress(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget amountBalanceWidget() {
    final String unit = widget.coinModel.coin['unit'];
    return Text(
      '${widget.coinModel.balanceStringAll()} $unit',
      style: AppTypography.body.copyWith(
        color: AppColorTokens.of(context).textPrimary,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.right,
    );
  }

  Widget ownerAddress() {
    final vPad = 10.0;
    return Padding(
      padding: EdgeInsets.only(top: vPad, bottom: vPad, right: vPad),
      child: Text(
        widget.coinModel.address.toString(),
        style: AppTypography.body.copyWith(
          color: AppColorTokens.of(context).textSubtitle,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget minerFeeWidget() {
    final int decimals = widget.coinModel.coin['decimals'] as int;
    final String unit = widget.coinModel.coin['unit']?.toString() ?? '';
    final String feeText =
        '${dec.Decimal.parse(toEther(totalGasPrice.toString(), decimals).toString())} $unit';

    return NonEvmFeeCompact(feeText: feeText, onTap: null);
  }

  Widget errorMessageWidget() {
    if (errorMessage.isEmpty) return const SizedBox.shrink();
    return Container(
      margin: EdgeInsets.only(
        top: 10.0,
        left: AppSpacing.space8,
        right: AppSpacing.space8,
      ),
      padding: EdgeInsets.all(AppSpacing.space8),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: AppRadius.brSm,
        color: AppColorTokens.of(context).dangerBg,
      ),
      child: Text(
        errorMessage,
        style: AppTypography.body.copyWith(
          color: AppColorTokens.of(context).danger,
        ),
      ),
    );
  }

  Widget sendButtonWidget() {
    final bool isLoading = load == Load.loading;
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Column(
        children: [
          Divider(height: 0.5, indent: 0, endIndent: 0),
          Container(
            padding: EdgeInsets.all(AppSpacing.space8),
            // Grows past the design height so the 44pt button is never clipped.
            constraints: BoxConstraints(minHeight: 74.0),
            color: AppColorTokens.of(context).bgBase,
            child: AppButton(
              label: S.of(context).g_key_48,
              onPressed: sendTransaction,
              loading: isLoading,
            ),
          ),
        ],
      ),
    );
  }
}
