part of 'wallet_chain_send_fil.dart';

/// UI widget build methods for [_WalletChainSendFilState].
///
/// Depends on [_FilSendLogicMixin] for all shared state and business methods.
mixin _FilSendWidgetsMixin on _FilSendLogicMixin {
  /// Theme color shortcut

  EdgeInsets get _pageMargin => EdgeInsets.all(AppSpacing.space8);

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
            // Icon-only field action: the tooltip doubles as its spoken label.
            actions: [
              SendFormActions.addressBook(
                context: context,
                onTap: searchToAddressWidget,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget amountWidget() {
    return SendAmountField(
      coinModel: widget.coinModel,
      controller: valueTextEditingController,
      focusNode: valueNode,
      nextFocusNode: toNode,
      amountErrorMessage: amountErrorMessage,
      onChanged: (value) => amountCheck(value: value),
      onEditingComplete: () => amountCheck(),
      onMaxTap: maxTag,
      textInputAction: TextInputAction.next,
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
    return SendErrorWidget(
      message: errorMessage,
      onRetry: () async {
        if (mounted) setState(() => errorMessage = '');
        await initData();
      },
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
