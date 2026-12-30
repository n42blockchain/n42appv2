part of 'wallet_chain_send_algo.dart';

/// UI widget build methods for [_WalletChainSendAlgoState].
///
/// Depends on [_AlgoSendLogicMixin] for all shared state and business methods.
mixin _AlgoSendWidgetsMixin on _AlgoSendLogicMixin {
  /// Theme color shortcut

  /// Standard page margin
  EdgeInsets get _pageMargin => EdgeInsets.all(AppSpacing.space8);

  /// Builds a pill-shaped action button (blue bg, white text, fully rounded)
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

  Widget algoAddToken() {
    final String contract = widget.coinModel.isTest
        ? widget.coinModel.config.contractTest
        : widget.coinModel.config.contract;
    return Container(
      margin: _pageMargin,
      alignment: Alignment.center,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            S
                .of(context)
                .g_ui_algo_asset_missing(
                  widget.coinModel.config.miniName,
                  contract,
                  widget.coinModel.address,
                ),
            style: AppTypography.bodySm.copyWith(
              // Plain orange text is ~2:1 on the page; keep the hue, fix L.
              color: AppContrast.ensure(AppColorTokens.of(context).warning, [
                AppColorTokens.of(context).bgBase,
              ], darken: Theme.of(context).brightness != Brightness.dark),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSpacing.space8),
          Text(
            S.of(context).g_ui_algo_asset_add_fee,
            style: AppTypography.bodySm.copyWith(
              color: AppColorTokens.of(context).textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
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
                    if (showMaxButton)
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

  Widget _balanceText(String text, Color color) {
    return Text(
      text,
      style: AppTypography.body.copyWith(color: color),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.right,
    );
  }

  Widget amountBalanceWidget() {
    final String unit = widget.coinModel.coin['unit'];
    final BigInt reserve = widget.coinModel.other is AlgoModel
        ? (widget.coinModel.other as AlgoModel).minBalance
        : BigInt.from(AlgoModel.defaultMinBalance);
    final double minBalance = toEther(
      reserve.toString(),
      widget.coinModel.coin['decimals'] ?? 6,
    ).toDouble();
    // A freshly created / emptied account can be below the protocol reserve.
    // Never show a negative "available" balance.
    final double availableBalance =
        (widget.coinModel.balanceDoubleAll() - minBalance)
            .clamp(0.0, double.infinity)
            .toDouble();

    if (widget.coinModel.config.isContract) {
      return _balanceText(
        '${widget.coinModel.balanceStringAll()} $unit',
        AppColorTokens.of(context).textPrimary,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _balanceText(
          S
              .of(context)
              .g_ui_balance_value(
                '${widget.coinModel.balanceStringAll()} $unit',
              ),
          AppColorTokens.of(context).brand,
        ),
        // With no ALGO at all, minimum/available rows only explain a negative
        // number the user cannot act on. Hide them until balance is positive.
        if (widget.coinModel.balance > BigInt.zero) ...[
          _balanceText(
            S
                .of(context)
                .g_ui_min_balance_value(
                  '${regular.formartNumDouble(minBalance, 14, isCrop: true, isFill0: false)} $unit',
                ),
            AppColorTokens.of(context).danger,
          ),
          _balanceText(
            '${S.of(context).g_key_43}: ${regular.formartNumDouble(availableBalance, 14, isCrop: true, isFill0: false)} $unit',
            AppColorTokens.of(context).success,
          ),
        ],
      ],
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
    final bool isContract = widget.coinModel.config.isContract;
    // The fee is always paid in ALGO (6 decimals), independent of an ASA's
    // own decimals. Fall back to 6 when the native chain model is missing.
    final int decimals = isContract
        ? (chainModel?.coin['decimals'] as int? ?? 6)
        : (widget.coinModel.coin['decimals'] as int? ?? 6);
    final String title = widget.coinModel.config.coinType;
    final String feeText =
        '${toEther(totalGasPrice.toString(), decimals)} $title';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isContract) minerFeeWidgetChainBalance(),
        NonEvmFeeCompact(feeText: feeText, onTap: null),
      ],
    );
  }

  Widget minerFeeWidgetChainBalance() {
    final String unit = chainModel?.coin['unit'] ?? "ALGO";
    final BigInt reserve = chainModel?.other is AlgoModel
        ? (chainModel!.other as AlgoModel).minBalance
        : BigInt.from(AlgoModel.defaultMinBalance);
    final double minBalance = toEther(
      reserve.toString(),
      chainModel?.coin['decimals'] ?? 6,
    ).toDouble();
    final double availableBalance =
        ((chainModel?.balanceDoubleAll() ?? 0) - minBalance)
            .clamp(0.0, double.infinity)
            .toDouble();

    final labelStyle = AppTypography.body.copyWith(
      color: AppColorTokens.of(context).textSubtitle,
    );

    Widget balanceRow(String label, String value, Color valueColor) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: labelStyle),
          const Spacer(),
          _balanceText(value, valueColor),
        ],
      );
    }

    return Container(
      alignment: Alignment.center,
      margin: EdgeInsets.only(bottom: AppSpacing.space8),
      child: Column(
        children: [
          balanceRow(
            S.of(context).g_key_29,
            '${chainModel?.balanceStringAll() ?? '0'} $unit',
            AppColorTokens.of(context).brand,
          ),
          // Same rule as the main balance block: no need to explain a negative
          // available balance when the native account holds no ALGO.
          if ((chainModel?.balance ?? BigInt.zero) > BigInt.zero) ...[
            balanceRow(
              S.of(context).g_ui3_min_balance,
              '${regular.formartNumDouble(minBalance, 14, isCrop: true, isFill0: false)} $unit',
              AppColorTokens.of(context).danger,
            ),
            balanceRow(
              S.of(context).g_key_43,
              '${regular.formartNumDouble(availableBalance, 14, isCrop: true, isFill0: false)} $unit',
              AppColorTokens.of(context).success,
            ),
          ],
        ],
      ),
    );
  }
}
