part of 'wallet_chain_send_algo.dart';

/// UI widget build methods for [_WalletChainSendAlgoState].
///
/// Depends on [_AlgoSendLogicMixin] for all shared state and business methods.
mixin _AlgoSendWidgetsMixin on _AlgoSendLogicMixin {
  /// Theme color shortcut
  Color _tc(String key) => AppThemeUtils.getColorByKey(context, key);

  /// Standard page margin
  EdgeInsets get _pageMargin => EdgeInsets.all(AppSpacing.space8);

  /// Builds a pill-shaped action button (blue bg, white text, fully rounded)
  Widget _pillButton({required String label, required VoidCallback onTap}) {
    // 44pt hit area around the unchanged 30pt pill; fill is text-safe brand.
    return AppTapArea(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(left: ScreenUtil().setWidth(10.0)),
        height: ScreenUtil().setWidth(60.0),
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
        decoration: BoxDecoration(
          color: AppColorTokens.of(context).brandFill,
          borderRadius: BorderRadius.all(
            Radius.circular(ScreenUtil().setWidth(60.0)),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: AppTypography.bodySm.copyWith(
            color: _tc(AppThemeKeys.mainWhiteColor.name),
          ),
        ),
      ),
    );
  }

  /// Builds inline error text below input fields
  Widget _errorText(String message) {
    if (message.isEmpty) return const SizedBox.shrink();
    return Container(
      alignment: Alignment.centerLeft,
      child: Text(
        message,
        style: AppTypography.caption.copyWith(
          color: _tc(AppThemeKeys.errorTextColor.name),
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
              color: AppContrast.ensure(
                _tc(AppThemeKeys.textColorOrange.name),
                [_tc(AppThemeKeys.backGroundColor.name)],
                darken: Theme.of(context).brightness != Brightness.dark,
              ),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSpacing.space8),
          Text(
            S.of(context).g_ui_algo_asset_add_fee,
            style: AppTypography.bodySm.copyWith(
              color: _tc(AppThemeKeys.mainTextColor.name),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget toWidget() {
    final mainText = _tc(AppThemeKeys.mainTextColor.name);
    final itemBg = _tc(AppThemeKeys.itemBgColor.name);

    return Container(
      margin: _pageMargin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_wallet_receiver_address,
            style: AppTypography.body.copyWith(color: mainText),
          ),
          Container(
            alignment: Alignment.center,
            padding: EdgeInsets.only(
              left: ScreenUtil().setWidth(30.0),
              right: ScreenUtil().setWidth(10.0),
            ),
            margin: EdgeInsets.only(top: ScreenUtil().setWidth(20.0)),
            decoration: BoxDecoration(
              borderRadius: AppRadius.brSm,
              color: itemBg,
            ),
            height: AppTouch.target,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: TextField(
                    // Keep a plain TextStyle (no `height`): the 22/17 leading
                    // in AppTypography.headline shifts the hint upward.
                    style: TextStyle(
                      color: mainText,
                      fontSize: AppTypography.headline.fontSize,
                      fontWeight: FontWeight.w400,
                    ),
                    // Counter-intuitive but required for a non-outline,
                    // non-dense InputDecorator: its interactiveAdjustment
                    // already centers short text; passing `center` here would
                    // add another half of the free space and push text down.
                    textAlignVertical: TextAlignVertical.top,
                    controller: toTextEditingController,
                    focusNode: toNode,
                    textInputAction: TextInputAction.next,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      hintText: S.of(context).g_key_155,
                      hintStyle: TextStyle(
                        color: _tc(AppThemeKeys.textFieldHintColor.name),
                        fontSize: AppTypography.headline.fontSize,
                        fontWeight: FontWeight.w400,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      // Do NOT collapse the decorator. A collapsed field
                      // shrinks to the text line height; the Row then centers
                      // that short box while InputDecorator paints the hint
                      // at its top, so the hint looks higher than the icons.
                      // Keep the default (non-dense) decorator: its 48pt
                      // minimum gives InputDecorator the interactiveAdjustment
                      // that centers short text inside the 44pt row. isDense
                      // would drop that minimum to the text height and pin
                      // the hint to the top again.
                      isDense: false,
                      contentPadding: EdgeInsets.zero,
                    ),
                    maxLines: 1,
                    onEditingComplete: () {
                      FocusScope.of(context).requestFocus(valueNode);
                      toAddressCheck(toTextEditingController.text);
                    },
                  ),
                ),
                AppTapArea(
                  onTap: scanQR,
                  tooltip: S.of(context).g_key_4,
                  child: Container(
                    width: ScreenUtil().setWidth(60.0),
                    height: ScreenUtil().setWidth(60.0),
                    padding: EdgeInsets.all(AppSpacing.space2),
                    child: Image.asset(
                      "assets/wallet/scan.png",
                      color: _tc(AppThemeKeys.mainBlueColor.name),
                    ),
                  ),
                ),
                _pillButton(
                  label: S.of(context).g_key_166,
                  onTap: () async {
                    final cd = await Clipboard.getData(Clipboard.kTextPlain);
                    if (!mounted) return;
                    if (cd?.text != null && cd!.text != "null") {
                      toTextEditingController.text = cd.text ?? "";
                      setState(() {});
                      toAddressCheck(cd.text ?? "");
                    }
                  },
                ),
              ],
            ),
          ),
          _errorText(toErrorMessage),
        ],
      ),
    );
  }

  Widget amountWidget() {
    final mainText = _tc(AppThemeKeys.mainTextColor.name);
    final itemBg = _tc(AppThemeKeys.itemBgColor.name);
    final amountFontSize = AppTypography.displayXl.fontSize!;

    return Container(
      margin: _pageMargin,
      child: Column(
        children: [
          Row(
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: ScreenUtil().setWidth(200),
                ),
                child: Text(
                  S.of(context).g_key_44,
                  style: AppTypography.body.copyWith(color: mainText),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(child: amountBalanceWidget()),
            ],
          ),
          Container(
            alignment: Alignment.center,
            padding: EdgeInsets.only(
              left: ScreenUtil().setWidth(30.0),
              right: ScreenUtil().setWidth(10.0),
            ),
            margin: EdgeInsets.symmetric(vertical: AppSpacing.space4),
            decoration: BoxDecoration(
              borderRadius: AppRadius.brSm,
              color: itemBg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: TextField(
                        style: TextStyle(
                          color: mainText,
                          fontSize: amountFontSize,
                        ),
                        controller: valueTextEditingController,
                        focusNode: valueNode,
                        textInputAction: TextInputAction.next,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: InputDecoration(
                          hintText: S.of(context).g_key_44,
                          hintStyle: TextStyle(
                            fontSize: amountFontSize,
                            color: _tc(AppThemeKeys.textFieldHintColor.name),
                          ),
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          focusedErrorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          isCollapsed: true,
                          contentPadding: const EdgeInsets.all(10.0),
                        ),
                        maxLines: 1,
                        onChanged: (value) => amountCheck(value: value),
                        onEditingComplete: () {
                          amountCheck();
                          FocusScope.of(context).requestFocus(toNode);
                        },
                      ),
                    ),
                    if (showMaxButton)
                      _pillButton(
                        label: S.of(context).g_key_197,
                        onTap: maxTag,
                      ),
                  ],
                ),
                _errorText(amountErrorMessage),
                Divider(
                  height: ScreenUtil().setWidth(1.0),
                  indent: 0,
                  endIndent: ScreenUtil().setWidth(20.0),
                ),
                ownerAddress(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Single-line balance text aligned right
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
        (widget.coinModel.balanceDoubleAll() - minBalance).clamp(
          0.0,
          double.infinity,
        ).toDouble();

    if (widget.coinModel.config.isContract) {
      return _balanceText(
        '${widget.coinModel.balanceStringAll()} $unit',
        _tc(AppThemeKeys.mainTextColor.name),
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
          _tc(AppThemeKeys.mainBlueColor.name),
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
            _tc(AppThemeKeys.errorTextColor.name),
          ),
          _balanceText(
            '${S.of(context).g_key_43}: ${regular.formartNumDouble(availableBalance, 14, isCrop: true, isFill0: false)} $unit',
            _tc(AppThemeKeys.rightTextColor.name),
          ),
        ],
      ],
    );
  }

  Widget ownerAddress() {
    final vPad = ScreenUtil().setWidth(20.0);
    return Padding(
      padding: EdgeInsets.only(top: vPad, bottom: vPad, right: vPad),
      child: Text(
        widget.coinModel.address.toString(),
        style: AppTypography.body.copyWith(
          color: _tc(AppThemeKeys.itemSubtitleTextColor.name),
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
        ((chainModel?.balanceDoubleAll() ?? 0) - minBalance).clamp(
          0.0,
          double.infinity,
        ).toDouble();

    final labelStyle = AppTypography.body.copyWith(
      color: _tc(AppThemeKeys.itemSubtitleTextColor.name),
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
      margin: EdgeInsets.only(bottom: ScreenUtil().setWidth(32.0)),
      child: Column(
        children: [
          balanceRow(
            S.of(context).g_key_29,
            '${chainModel?.balanceStringAll() ?? '0'} $unit',
            _tc(AppThemeKeys.mainBlueColor.name),
          ),
          // Same rule as the main balance block: no need to explain a negative
          // available balance when the native account holds no ALGO.
          if ((chainModel?.balance ?? BigInt.zero) > BigInt.zero) ...[
            balanceRow(
              S.of(context).g_ui3_min_balance,
              '${regular.formartNumDouble(minBalance, 14, isCrop: true, isFill0: false)} $unit',
              _tc(AppThemeKeys.errorTextColor.name),
            ),
            balanceRow(
              S.of(context).g_key_43,
              '${regular.formartNumDouble(availableBalance, 14, isCrop: true, isFill0: false)} $unit',
              _tc(AppThemeKeys.rightTextColor.name),
            ),
          ],
        ],
      ),
    );
  }
}
