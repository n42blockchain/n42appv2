part of 'wallet_chain_send_ton.dart';

/// UI widget build methods for [_WalletChainSendTonState].
///
/// Depends on [_TonSendLogicMixin] for all shared state and business methods.
mixin _TonSendWidgetsMixin on _TonSendLogicMixin {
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
    final coin = widget.coinModel.coin;
    if (coin['blockchainType'] != BlockchainType.Ethereum.name ||
        coin['isContract'] != false) {
      return const SizedBox.shrink();
    }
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
              '${noteTextEditingController.text.length}/100',
              style: AppTypography.captionSm.copyWith(
                color: AppColorTokens.of(context).textSubtitle,
              ),
            ),
            onEditingComplete: () {
              FocusScope.of(context).requestFocus(toNode);
            },
            onChanged: (String value) {
              noteErrorMessage = value.length > 100
                  ? S.of(context).nicknameMessage(100)
                  : '';
              setState(() {});
            },
            maxLines: 2,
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
    final coin = widget.coinModel.coin;
    final bool isContract = coin['isContract'] == true;
    final int decimals = isContract
        ? (chainModel?.coin['decimals'] ?? 0)
        : coin['decimals'] as int;
    final String title = coin['coinType']?.toString() ?? '';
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

  Widget errorMessageWidget() {
    return SendErrorWidget(
      message: errorMessage,
      onRetry: () async {
        if (mounted) setState(() => errorMessage = '');
        await initData();
      },
    );
  }
}
