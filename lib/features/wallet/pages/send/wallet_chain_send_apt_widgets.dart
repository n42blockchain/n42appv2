part of 'wallet_chain_send_apt.dart';

/// UI widget mixin for [_WalletChainSendAptState].
///
/// Renders the recipient address input, amount field, fee display,
/// error banner, and send button.
///
/// Depends on [_AptSendLogicMixin] for all shared state and business methods.
mixin _AptSendWidgetsMixin on _AptSendLogicMixin {
  Widget toWidget() {
    return Container(
      margin: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_wallet_receiver_address,
            style: AppTypography.body.copyWith(
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.space4),
          AppTextField(
            variant: AppTextFieldVariant.standard,
            controller: toTextEditingController,
            focusNode: toNode,
            hint: S.of(context).g_key_155,
            onEditingComplete: () {
              FocusScope.of(context).requestFocus(valueNode);
              toAddressCheck(toTextEditingController.text.trim());
            },
            maxLines: 3,
            hintStyle: AppTypography.body.copyWith(
              color: AppColorTokens.of(context).textTertiary,
            ),
            minHeight: 96.0,
            errorMessage: toErrorMessage,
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
    );
  }

  Widget minerFeeWidget() {
    final isContract = widget.coinModel.config.isContract;
    final int decimals = isContract
        ? (chainModel?.coin['decimals'] ?? 0)
        : widget.coinModel.coin['decimals'] as int;
    final title = widget.coinModel.config.coinType;
    final feeText = '${toEther(totalGasPrice.toString(), decimals)} $title';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isContract)
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space8,
              vertical: AppSpacing.space2,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    S.of(context).g_key_29,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.body.copyWith(
                      color: AppColorTokens.of(context).textSubtitle,
                    ),
                  ),
                ),
                Text(
                  '${chainModel?.balanceDoubleAll() ?? 0} ${(chainModel?.coin['unit'] ?? '').toString().toUpperCase()}',
                  style: AppTypography.body.copyWith(
                    color: AppColorTokens.of(context).brandFill,
                  ),
                ),
              ],
            ),
          ),
        NonEvmFeeCompact(feeText: feeText, onTap: null),
      ],
    );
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
              onPressed:
                  _checkingPending ||
                      _pendingLoadError ||
                      _pendingSubmission != null ||
                      _acceptedHash != null
                  ? null
                  : sendTransaction,
              loading: isLoading,
            ),
          ),
        ],
      ),
    );
  }
}
