part of 'wallet_chain_send_sui.dart';

/// UI widget build methods for [_WalletChainSendSuiState].
///
/// Depends on [_SuiSendLogicMixin] for all shared state and business methods.
mixin _SuiSendWidgetsMixin on _SuiSendLogicMixin {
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
            variant: AppTextFieldVariant.filled,
            controller: toTextEditingController,
            focusNode: toNode,
            hint: S.of(context).g_key_155,
            onEditingComplete: () {
              FocusScope.of(context).requestFocus(valueNode);
              toAddressCheck(toTextEditingController.text.trim());
            },
            maxLines: 3,
            height: 85.0,
            errorMessage: toErrorMessage,
            // Icon-only field action: the tooltip doubles as its spoken label.
            bgColor: AppColorTokens.of(context).bgSurface,
            actions: [
              AppFieldAction(
                child: Tooltip(
                  message: S.of(context).g_key_108,
                  child: Container(
                    width: 30.0,
                    height: 30.0,
                    padding: EdgeInsets.all(AppSpacing.space2),
                    child: Icon(
                      Icons.add,
                      size: AppSpacing.space12,
                      color: AppColorTokens.of(context).brand,
                    ),
                  ),
                ),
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
              variant: AppTextFieldVariant.filled,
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
              height: 54.0,
              bgColor: AppColorTokens.of(context).bgSurface,
            ),
          ],
        ),
      );
    }
    return const SizedBox();
  }

  Widget amountWidget() {
    return containerStyle1(
      context,
      margin: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: AppSpacing.space8,
              right: AppSpacing.space8,
              top: AppSpacing.space8,
            ),
            child: Row(
              children: [
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 100.0),
                  child: Text(
                    S.of(context).g_key_44,
                    style: AppTypography.body.copyWith(
                      color: AppColorTokens.of(context).textPrimary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                Expanded(child: amountBalanceWidget()),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.only(top: 10.0),
            decoration: BoxDecoration(
              borderRadius: AppRadius.brMd,
              color: AppColorTokens.of(context).bgSurface,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF101828).withAlpha(0),
                  offset: const Offset(0, 1),
                  blurRadius: 2.0,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTextField(
                  variant: AppTextFieldVariant.filled,
                  controller: valueTextEditingController,
                  focusNode: valueNode,
                  hint: S.of(context).g_key_44,
                  hintStyle: AppTypography.displayLg.copyWith(
                    color: AppColorTokens.resolve(
                      context,
                      AppThemeKeys.textFieldHintColor.name,
                    ),
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (value) {
                    amountCheck(value: value);
                  },
                  onEditingComplete: () {
                    amountCheck();
                    FocusScope.of(context).requestFocus(toNode);
                  },
                  fontSize: AppTypography.displayXl.fontSize,
                  height: 60.0,
                  boxShadow: BoxShadow(
                    color: const Color(0xFF101828).withAlpha(0),
                    offset: const Offset(0, 0),
                    blurRadius: 0.0,
                    spreadRadius: 0,
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(AppSpacing.space4),
                    topRight: Radius.circular(AppSpacing.space4),
                  ),
                  bgColor: AppColorTokens.of(context).bgSurface,
                  errorMessage: amountErrorMessage,
                  messageMargin: EdgeInsets.symmetric(
                    horizontal: AppSpacing.space8,
                  ),
                  actions: [
                    AppFieldAction(
                      child: Container(
                        margin: EdgeInsets.only(left: AppSpacing.space2),
                        height: 30.0,
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.space4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColorTokens.of(context).brandFill,
                          borderRadius: BorderRadius.all(Radius.circular(30.0)),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          S.of(context).g_key_197,
                          style: AppTypography.bodySm.copyWith(
                            color: AppColorTokens.resolve(
                              context,
                              AppThemeKeys.mainWhiteColor.name,
                            ),
                          ),
                        ),
                      ),
                      onTap: maxTag,
                    ),
                  ],
                ),
                Divider(
                  height: 0.5,
                  indent: AppSpacing.space8,
                  endIndent: AppSpacing.space8,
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
    final String unit = widget.coinModel.coin['unit'].toString().toUpperCase();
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
    final String addr = dataUtils.addressFarmat(
      widget.coinModel.address.toString(),
    );
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: AppSpacing.space4,
        horizontal: AppSpacing.space8,
      ),
      child: Text(
        addr,
        style: AppTypography.body.copyWith(
          color: AppColorTokens.of(context).textSubtitle,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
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
                    color: AppColorTokens.resolve(
                      context,
                      AppThemeKeys.mainButtonBgColor.name,
                    ),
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
