part of 'wallet_chain_send_dot.dart';

/// UI widget build methods for [_WalletChainSendDotState].
///
/// Depends on [_DotSendLogicMixin] for all shared state and business methods.
mixin _DotSendWidgetsMixin on _DotSendLogicMixin {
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

  Widget noteWidget() {
    if (widget.coinModel.config.blockchainType ==
            BlockchainType.Ethereum.name &&
        widget.coinModel.coin['isContract'] == false) {
      return Container(
        margin: EdgeInsets.all(AppSpacing.space8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).g_key_wallet_k58,
              style: AppTypography.body.copyWith(
                color: AppColorTokens.of(context).textPrimary,
              ),
            ),
            SizedBox(height: AppSpacing.space4),
            AppTextField(
              variant: AppTextFieldVariant.standard,
              controller: noteTextEditingController,
              focusNode: noteNode,
              hint: S.of(context).nicknameMessage(100),
              errorMessage: noteErrorMessage,
              suffix: Text(
                "${noteTextEditingController.text.length}/100",
                style: AppTypography.captionSm.copyWith(
                  color: AppColorTokens.of(context).textSubtitle,
                ),
              ),
              onEditingComplete: () {
                FocusScope.of(context).requestFocus(toNode);
              },
              onChanged: (String value) {
                if (value.length > 100) {
                  noteErrorMessage = S.of(context).nicknameMessage(100);
                } else {
                  noteErrorMessage = "";
                }
                setState(() {});
              },
              maxLines: 2,
            ),
          ],
        ),
      );
    }
    return const SizedBox();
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
    final bool isContract = widget.coinModel.config.isContract;
    final int decimals = isContract
        ? (chainModel?.coin['decimals'] ?? 0)
        : widget.coinModel.coin['decimals'] as int;
    final String title = widget.coinModel.config.coinType;
    final String feeText =
        '${toEther(totalGasPrice.toString(), decimals)} $title';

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
}
