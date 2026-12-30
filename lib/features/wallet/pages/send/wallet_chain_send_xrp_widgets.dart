part of 'wallet_chain_send_xrp.dart';

/// UI widget build methods for [_WalletChainSendXrpState].
///
/// Depends on [_XrpSendLogicMixin] for all shared state and business methods.
mixin _XrpSendWidgetsMixin on _XrpSendLogicMixin {
  /// Shorthand for theme color lookup to reduce repetitive boilerplate.

  Widget destinationTagWidget() {
    final mainText = AppColorTokens.of(context).textPrimary;
    final subtitleText = AppColorTokens.of(context).textSubtitle;
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                S.of(context).g_ui_destination_tag,
                style: AppTypography.body.copyWith(color: mainText),
              ),
              SizedBox(width: AppSpacing.space2),
              Text(
                S.of(context).g_xrp_optional,
                style: AppTypography.caption.copyWith(color: subtitleText),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space4),
          AppTextField(
            variant: AppTextFieldVariant.standard,
            hint: S.of(context).g_xrp_dest_tag_hint,
            hintStyle: AppTypography.caption.copyWith(color: subtitleText),
            controller: destTagCtrl,
            focusNode: destTagNode,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            style: AppTypography.body.copyWith(color: mainText),
          ),
        ],
      ),
    );
  }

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
    final itemBgColor = AppColorTokens.of(context).bgSurface;
    return Container(
      margin: EdgeInsets.all(AppSpacing.space8),
      child: AppCard(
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
                color: itemBgColor,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTextField(
                    variant: AppTextFieldVariant.standard,
                    controller: valueTextEditingController,
                    focusNode: valueNode,
                    hint: S.of(context).g_key_44,
                    hintStyle: AppTypography.displayLg.copyWith(
                      color: AppColorTokens.of(context).textTertiary,
                    ),
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    onChanged: (value) {
                      amountCheck(value: value);
                    },
                    onEditingComplete: () {
                      amountCheck();
                      FocusScope.of(context).requestFocus(toNode);
                    },
                    fontSize: AppTypography.displayLg.fontSize,
                    textAlignVertical: TextAlignVertical.center,
                    errorMessage: amountErrorMessage,
                    actions: [
                      SendFormActions.max(context: context, onTap: maxTag),
                    ],
                  ),
                  Divider(height: 0.5, indent: 10.0, endIndent: 10.0),
                  ownerAddress(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _balanceLine(String label, String value, Color color) {
    return Text(
      '$label:$value',
      style: AppTypography.body.copyWith(color: color),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget amountBalanceWidget() {
    final String unit = widget.coinModel.coin['unit'];
    if (widget.coinModel.config.blockchainType != BlockchainType.Ripple.name) {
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

    final double tBalance = widget.coinModel.balanceDoubleAll();
    dec.Decimal uBalance = dec.Decimal.zero;
    if (tBalance > lockValue.toDouble()) {
      uBalance = dec.Decimal.parse(tBalance.toString()) - lockValue;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _balanceLine(
          S.of(context).g_key_29,
          '${dec.Decimal.parse(tBalance.toString())} $unit',
          AppColorTokens.of(context).brand,
        ),
        _balanceLine(
          S.of(context).g_key_xml_0,
          '$lockValue $unit',
          AppColorTokens.of(context).danger,
        ),
        _balanceLine(
          S.of(context).g_key_43,
          '${dec.Decimal.parse(uBalance.toString())} $unit',
          AppColorTokens.of(context).success,
        ),
      ],
    );
  }

  /// Returns the owner address row displayed below the amount input.
  Widget ownerAddress() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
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

  /// Displays the network fee for XRP / XRP token transfers.
  Widget minerFeeWidgetRippleXRP() {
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

  Widget toAddressAccount() {
    if (accountXrp['address'] == "") return const SizedBox.shrink();
    final buttonColor = AppColorTokens.of(context).brandFill;
    final whiteColor = AppColorTokens.of(context).onBrandFill;
    return Container(
      alignment: Alignment.center,
      margin: EdgeInsets.only(
        top: AppSpacing.space8,
        left: AppSpacing.space8,
        right: AppSpacing.space8,
      ),
      padding: EdgeInsets.all(AppSpacing.space8),
      decoration: BoxDecoration(
        borderRadius: AppRadius.brSm,
        color: AppColorTokens.of(context).bgSurface,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  S.of(context).g_key_t_46,
                  style: AppTypography.body.copyWith(color: buttonColor),
                ),
              ),
              // 44pt hit area around the 24pt pill; text-safe brand fill.
              // Flexible bounds the pill's width; without it the inner Row's
              // Flexible label threw "non-zero flex but unbounded width".
              Flexible(
                child: AppTapArea(
                  onTap: () {
                    if (accountXrp['load'] == Load.loading) return;
                    checkAccountXRP(toTextEditingController.text);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      vertical: AppSpacing.space2,
                      horizontal: AppSpacing.space4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColorTokens.of(context).brandFill,
                      borderRadius: const BorderRadius.all(
                        Radius.circular(10.0),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (accountXrp['load'] == Load.loading)
                          SizedBox(
                            height: AppSpacing.space8,
                            width: AppSpacing.space8,
                            child: CircularProgressIndicator(color: whiteColor),
                          ),
                        Flexible(
                          child: Text(
                            S.of(context).g_key_t_47,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.caption.copyWith(
                              color: whiteColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Text(
            S.of(context).g_key_t_46,
            style: AppTypography.caption.copyWith(
              color: AppColorTokens.of(context).textSubtitle,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
            child: Text(
              accountXrp['account'],
              style: AppTypography.caption.copyWith(color: buttonColor),
            ),
          ),
          Text(
            accountXrp['error'],
            style: AppTypography.caption.copyWith(
              color: AppColorTokens.of(context).danger,
            ),
          ),
        ],
      ),
    );
  }
}
