part of 'wallet_chain_send_btc.dart';

/// 费用行展示金额（satoshi）。输入金额前 `_fee.totalFees` 恒为 0，此时用费率
/// 模型的预估值兜底，避免刚进页面就显示 "0.0 DASH"。
int btcFeeDisplaySat(int totalFees, int estimatedFee) =>
    totalFees > 0 ? totalFees : estimatedFee;

/// UI widget build methods mixin for [_WalletChainSendBtcState].
///
/// Depends on [_BtcSendLogicMixin] for all shared state and business methods.
mixin _BtcSendWidgetsMixin on _BtcSendTxMixin {
  /// True while the send checks and the confirm page are in flight, so a
  /// second tap cannot open a second confirm page (double submit).
  bool _sendPreparing = false;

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
            enabled: toTextFieldEnabel,
            errorMessage: toErrorMessage,
            maxLines: 3,
            hintStyle: AppTypography.body.copyWith(
              color: AppColorTokens.of(context).textTertiary,
            ),
            minHeight: 96.0,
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
      balanceAmountText:
          '${dec.Decimal.parse(widget.coinModel.balanceDoubleAll().toString())} '
          '${widget.coinModel.coin['unit']}',
      enabled: toTextFieldEnabel,
      onChanged: (value) {
        // Perf#5: debounce to avoid triggering UTXO/native calls
        // on every keystroke.
        _amountDebounce?.cancel();
        _amountDebounce = Timer(
          const Duration(milliseconds: 300),
          () => amountCheck(value: value),
        );
      },
      onEditingComplete: () => amountCheck(),
      onMaxTap: toTextFieldEnabel ? maxTag : null,
    );
  }

  /// Compact fee display (replaces the old gasFeeWidgetPrice + gasFeeWidgetBtc).
  Widget buildBtcFeeCompact() {
    final coinType = widget.coinModel.coin['coinType']?.toString() ?? 'BTC';
    // totalFees is only computed once an amount is entered (calculateGasFee
    // returns early while price == 0). Before that, fall back to the fee
    // model's estimate so the row never displays a misleading "0.0 DASH".
    final estimatedFee = _btcFeeModel?.currentOption.fee.toInt() ?? 0;
    final fees = btcFeeDisplaySat(_fee.totalFees, estimatedFee);
    final feesBtc = _fee.loading
        ? '...'
        : '${flustars.NumUtil.divide(fees, 100000000)} $coinType';

    if (_btcFeeModel == null) {
      return NonEvmFeeCompact(feeText: feesBtc, hasError: false, onTap: null);
    }

    final option = _btcFeeModel!.currentOption;
    final totalSat = fees + price;
    final hasError =
        totalSat > 0 &&
        widget.coinModel.balanceDoubleAll() < totalSat / 100000000;

    return NonEvmFeeCompact(
      feeText: feesBtc,
      speedLabel: _btcSpeedLabel(_btcFeeModel!.selectedSpeed),
      estimatedTime: GasTrackerApi.formatEstimatedTime(option.estimatedSeconds),
      rateText: option.feeRate != null
          ? '${option.feeRate} ${option.feeRateUnit ?? "sat/byte"}'
          : null,
      hasError: hasError,
      onTap: _openBtcGasSettings,
    );
  }

  // Total amount display (transfer + fee). Shown in red when balance is insufficient.
  Widget totalPriceWidgegt() {
    final int gasFeesInt = _fee.totalFees + price;
    final double gasFees = gasFeesInt / 100000000;
    final Color textColor = widget.coinModel.balanceDoubleAll() < gasFees
        ? AppColorTokens.of(context).danger
        : AppColorTokens.of(context).brandFill;

    return Container(
      padding: EdgeInsets.all(AppSpacing.space2),
      margin: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              S.of(context).g_key_nft_141,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.body.copyWith(
                color: AppColorTokens.of(context).textPrimary,
              ),
            ),
          ),
          const Spacer(),
          Text(
            '$gasFees ${widget.coinModel.coin['unit']}',
            style: AppTypography.body.copyWith(color: textColor),
          ),
          if (utxoLoad == Load.loading)
            Container(
              height: 18.0,
              width: 18.0,
              margin: EdgeInsets.only(right: 10.0),
              child: const CircularProgressIndicator(),
            ),
        ],
      ),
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
              loading: load == Load.loading || _sendPreparing,
              onPressed: () async {
                if (_sendPreparing) return;
                setState(() => _sendPreparing = true);
                try {
                  closeKeyboard();
                  amountCheck();
                  if (amountErrorMessage != '') return;
                  await toAddressCheck(toTextEditingController.text.trim());
                  if (toErrorMessage != '') return;
                  if (widget.coinModel.balance == BigInt.zero) return;
                  if (errorMessage != '') return;
                  if (!mounted) return;

                  final trModel = BtcTransactionRecodeModel()
                    ..address = widget.coinModel.address
                    ..to1 = toTextEditingController.text.trim()
                    ..coin = widget.coinModel.coin
                    ..coinMiniName = widget.coinModel.config.coinType
                    ..walletIndex = ref.read(wapBridgeProvider).walletIndex
                    ..price = price
                    ..gasPrice = _fee.totalFees;

                  final check = await Navigator.push<bool>(
                    context,
                    MaterialPageRoute(
                      builder: (context) => WalletBaseSend(
                        null,
                        trModel,
                        widget.coinModel.coin['unit'],
                      ),
                    ),
                  );
                  if (!mounted) return;
                  if (check == true) signTx(trModel);
                } finally {
                  if (mounted) setState(() => _sendPreparing = false);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
