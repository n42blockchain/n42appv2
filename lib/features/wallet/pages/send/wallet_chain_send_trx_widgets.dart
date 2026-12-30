part of 'wallet_chain_send_trx.dart';

/// UI widget build methods for [_WalletChainSendTrxState].
///
/// Depends on [_TrxSendLogicMixin] for all shared state and business methods.
mixin _TrxSendWidgetsMixin on _TrxSendLogicMixin {
  Color _themeColor(AppThemeKeys key) =>
      AppColorTokens.resolve(context, key.name);

  Widget toWidget() {
    return Container(
      margin: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_wallet_receiver_address,
            style: AppTypography.body.copyWith(
              color: _themeColor(AppThemeKeys.mainTextColor),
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
            bgColor: _themeColor(AppThemeKeys.itemBgColor),
            actions: [
              AppFieldAction(
                child: Tooltip(
                  message: S.of(context).g_key_108,
                  child: Container(
                    width: AppSpacing.space16,
                    height: AppSpacing.space16,
                    padding: EdgeInsets.all(AppSpacing.space2),
                    child: Icon(
                      Icons.add,
                      size: AppSpacing.space12,
                      color: _themeColor(AppThemeKeys.mainBlueColor),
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
    final isEthNonContract =
        widget.coinModel.config.blockchainType ==
            BlockchainType.Ethereum.name &&
        widget.coinModel.coin['isContract'] == false;
    if (!isEthNonContract) return const SizedBox();

    return Container(
      margin: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_key_wallet_k58,
            style: AppTypography.body.copyWith(
              color: _themeColor(AppThemeKeys.mainTextColor),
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
                color: _themeColor(AppThemeKeys.itemSubtitleTextColor),
              ),
            ),
            onEditingComplete: () {
              FocusScope.of(context).requestFocus(toNode);
            },
            onChanged: (String value) {
              noteErrorMessage = value.length > 100
                  ? S.of(context).nicknameMessage(100)
                  : "";
              setState(() {});
            },
            maxLines: 2,
            height: 54.0,
            bgColor: _themeColor(AppThemeKeys.itemBgColor),
          ),
        ],
      ),
    );
  }

  Widget amountWidget() {
    final radius16 = Radius.circular(AppSpacing.space4);
    return Container(
      margin: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        children: [
          Row(
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 100.0),
                child: Text(
                  S.of(context).g_key_44,
                  style: AppTypography.body.copyWith(
                    color: _themeColor(AppThemeKeys.mainTextColor),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(child: amountBalanceWidget()),
            ],
          ),
          Container(
            margin: EdgeInsets.only(top: AppSpacing.space4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(radius16),
              color: _themeColor(AppThemeKeys.itemBgColor),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF101828).withAlpha(13),
                  offset: const Offset(0, 1),
                  blurRadius: AppSpacing.space2,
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
                    color: _themeColor(AppThemeKeys.textFieldHintColor),
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (value) => amountCheck(value: value),
                  onEditingComplete: () {
                    amountCheck();
                    FocusScope.of(context).requestFocus(toNode);
                  },
                  fontSize: AppTypography.displayXl.fontSize,
                  height: 60.0,
                  boxShadow: const BoxShadow(color: Color(0x00000000)),
                  borderRadius: BorderRadius.only(
                    topLeft: radius16,
                    topRight: radius16,
                  ),
                  bgColor: _themeColor(AppThemeKeys.itemBgColor),
                  errorMessage: amountErrorMessage,
                  messageMargin: EdgeInsets.symmetric(
                    horizontal: AppSpacing.space8,
                  ),
                  actions: [
                    AppFieldAction(
                      child: Container(
                        margin: EdgeInsets.only(left: AppSpacing.space2),
                        height: AppSpacing.space16,
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.space4,
                        ),
                        decoration: BoxDecoration(
                          // Text-safe brand fill (white on plain brand ~4.0:1).
                          color: AppColorTokens.of(context).brandFill,
                          borderRadius: BorderRadius.all(
                            Radius.circular(AppSpacing.space16),
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          S.of(context).g_key_197,
                          style: AppTypography.bodySm.copyWith(
                            color: _themeColor(AppThemeKeys.mainWhiteColor),
                          ),
                        ),
                      ),
                      onTap: maxTag,
                    ),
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
    final unit = widget.coinModel.coin['unit'].toString().toUpperCase();
    return Text(
      '${widget.coinModel.balanceStringAll()} $unit',
      style: AppTypography.body.copyWith(
        color: _themeColor(AppThemeKeys.mainTextColor),
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.right,
    );
  }

  Widget ownerAddress() {
    final addr = dataUtils.addressFarmat(widget.coinModel.address.toString());

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: AppSpacing.space4,
        horizontal: AppSpacing.space8,
      ),
      child: Text(
        addr,
        style: AppTypography.body.copyWith(
          color: _themeColor(AppThemeKeys.itemSubtitleTextColor),
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget minerFeeWidget() {
    final isContract = widget.coinModel.config.isContract;
    final decimals = isContract
        ? (chainModel?.coin['decimals'] ?? 0) as int
        : widget.coinModel.coin['decimals'] as int;
    final coinType = widget.coinModel.config.coinType;
    final feeText = '${toEther(totalGasPrice.toString(), decimals)} $coinType';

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
                      color: _themeColor(AppThemeKeys.itemSubtitleTextColor),
                    ),
                  ),
                ),
                Text(
                  '${chainModel?.balanceDoubleAll() ?? 0} ${(chainModel?.coin['unit'] ?? '').toString().toUpperCase()}',
                  style: AppTypography.body.copyWith(
                    color: _themeColor(AppThemeKeys.mainButtonBgColor),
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
