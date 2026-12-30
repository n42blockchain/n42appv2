part of 'wallet_chain_send_memo.dart';

/// UI widget methods mixin for [_WalletChainSendMemoState].
///
/// Depends on [_MemoSendLogicMixin] for all shared state and business methods.
mixin _MemoSendWidgetsMixin on _MemoSendLogicMixin {
  Widget buildForm() {
    return Column(
      children: [
        RecentAddressBar(
          coinType: widget.coinModel.config.coinType,
          onSelected: (addr) {
            toCtrl.text = addr;
            toAddressCheck(addr);
          },
        ),
        buildToField(),
        buildAmountField(),
        buildMemoField(),
        buildFeeRow(),
        buildErrorMessage(),
        const SizedBox(height: 100),
      ],
    );
  }

  Widget buildToField() {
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
            controller: toCtrl,
            focusNode: toNode,
            hint: S.of(context).g_key_155,
            onEditingComplete: () {
              FocusScope.of(context).requestFocus(valueNode);
              toAddressCheck(toCtrl.text.trim());
            },
            maxLines: 3,
            height: 85.0,
            errorMessage: toError,
            bgColor: AppColorTokens.of(context).bgSurface,
            actions: [
              AppFieldAction(
                child: buildSendIconBtn(context, Icons.qr_code_scanner),
                onTap: scanQR,
              ),
              AppFieldAction(
                child: buildSendIconBtn(context, Icons.paste_outlined),
                onTap: pasteAddress,
              ),
              AppFieldAction(
                child: buildSendIconBtn(context, Icons.menu_book_outlined),
                onTap: showAddressPicker,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildAmountField() {
    final unit = (widget.coinModel.coin['unit'] as String? ?? '').toUpperCase();
    final balance = '${widget.coinModel.balanceStringAll()} $unit';
    final mainText = AppColorTokens.of(context).textPrimary;
    final itemBg = AppColorTokens.of(context).bgSurface;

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
                  style: AppTypography.body.copyWith(color: mainText),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: 10.0),
              Expanded(
                child: Text(
                  balance,
                  style: AppTypography.body.copyWith(color: mainText),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                ),
              ),
            ],
          ),
          Container(
            margin: EdgeInsets.only(top: 10.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(
                Radius.circular(AppSpacing.space4),
              ),
              color: itemBg,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF101828).withAlpha(13),
                  offset: const Offset(0, 1),
                  blurRadius: 2.0,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppTextField(
                  variant: AppTextFieldVariant.filled,
                  controller: valueCtrl,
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
                  onChanged: (v) => amountCheck(value: v),
                  onEditingComplete: () {
                    amountCheck();
                    FocusScope.of(context).requestFocus(toNode);
                  },
                  fontSize: AppTypography.displayXl.fontSize,
                  height: 60.0,
                  boxShadow: const BoxShadow(color: Colors.transparent),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(AppSpacing.space4),
                    topRight: Radius.circular(AppSpacing.space4),
                  ),
                  bgColor: itemBg,
                  errorMessage: amountError,
                  messageMargin: EdgeInsets.symmetric(
                    horizontal: AppSpacing.space8,
                  ),
                  actions: [
                    AppFieldAction(
                      child: Container(
                        margin: EdgeInsets.only(left: AppSpacing.space2),
                        height: 30.0,
                        padding: EdgeInsets.symmetric(horizontal: 10.0),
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
                Divider(height: 0.5, indent: 10.0, endIndent: 10.0),
                buildOwnerAddress(),
                buildUsdEquivalent(
                  context,
                  valueCtrl.text,
                  widget.coinModel.coinPrice,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildOwnerAddress() {
    final addr = dataUtils.addressFarmat(widget.coinModel.address.toString());
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 10.0,
        horizontal: AppSpacing.space8,
      ),
      child: Text(
        addr,
        style: AppTypography.headline.copyWith(
          color: AppColorTokens.of(context).textSubtitle,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget buildMemoField() {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_key_send_memo_label,
            style: AppTypography.body.copyWith(
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.space4),
          AppTextField(
            variant: AppTextFieldVariant.filled,
            controller: memoCtrl,
            focusNode: memoNode,
            hint: S.of(context).g_key_send_memo_hint,
            onEditingComplete: () => FocusScope.of(context).unfocus(),
            maxLines: 2,
            height: 60.0,
            bgColor: AppColorTokens.of(context).bgSurface,
          ),
        ],
      ),
    );
  }

  Widget buildFeeRow() {
    final coinType = widget.coinModel.config.coinType;
    final isContract = widget.coinModel.config.isContract;
    final int decimals = isContract
        ? (chainModel?.coin['decimals'] as int? ?? 0)
        : (widget.coinModel.coin['decimals'] as int? ?? 0);
    final feeText =
        (_isStellarNative && _currentStellarFunds == null) ||
            (_isCardanoNative && _currentCardanoPlan == null) ||
            (_isEgldNative && _currentEgldQuote == null) ||
            (_isNearNative && !_hasNearQuote)
        ? '—'
        : '${toEther(totalGasPrice.toString(), decimals)} $coinType';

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
                  '${chainModel?.balanceDoubleAll() ?? 0} '
                  '${(chainModel?.coin['unit'] ?? '').toString().toUpperCase()}',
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
        if (_isStellarNative)
          TextButton.icon(
            key: const ValueKey('stellar-refresh-quote'),
            onPressed: load == Load.loading ? null : loadBalance,
            icon: const Icon(Icons.refresh),
            label: Text(S.of(context).g_key_bridge_refresh),
          ),
      ],
    );
  }

  Widget buildErrorMessage() {
    if (errorMessage.isEmpty) return const SizedBox();
    return Container(
      margin: EdgeInsets.only(
        top: 10.0,
        left: AppSpacing.space8,
        right: AppSpacing.space8,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space8,
      ),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: AppRadius.brMd,
        color: AppColorTokens.resolve(context, AppThemeKeys.errorBgColor2.name),
      ),
      child: Text(
        errorMessage,
        style: AppTypography.body.copyWith(
          color: AppColorTokens.of(context).danger,
        ),
      ),
    );
  }

  Widget buildSendButton() {
    final isLoading = load == Load.loading;
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Column(
        children: [
          const Divider(height: 1, indent: 0, endIndent: 0),
          Container(
            padding: EdgeInsets.all(AppSpacing.space8),
            // Grows past the design height so the 44pt button is never clipped.
            constraints: BoxConstraints(minHeight: 74.0),
            color: AppColorTokens.of(context).bgBase,
            child: AppButton(
              label: S.of(context).g_key_48,
              onPressed: () => sendTransaction(),
              loading: isLoading,
            ),
          ),
        ],
      ),
    );
  }
}
