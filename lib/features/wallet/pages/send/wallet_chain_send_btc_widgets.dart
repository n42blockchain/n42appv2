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

  Widget costCard() {
    final coinType = widget.coinModel.config.coinType;
    // totalFees is only computed once an amount is entered (calculateGasFee
    // returns early while price == 0). Before that, fall back to the fee
    // model's estimate so the row never displays a misleading "0.0 DASH".
    final estimatedFee = _btcFeeModel?.currentOption.fee.toInt() ?? 0;
    final fees = btcFeeDisplaySat(_fee.totalFees, estimatedFee);
    final feesBtc = _fee.loading
        ? '...'
        : fees == 0
        ? '—'
        : '${flustars.NumUtil.divide(fees, 100000000)} $coinType';
    final feeFiat = _fee.loading
        ? null
        : fiatText(fees / 100000000, widget.coinModel.coinPrice);

    // Total = transfer + fee; flagged when the balance cannot cover it.
    final total = (_fee.totalFees + price) / 100000000;
    final totalExceeds = widget.coinModel.balanceDoubleAll() < total;
    final option = _btcFeeModel?.currentOption;
    final totalSat = fees + price;

    return SendCostCard(
      coinModel: widget.coinModel,
      fee: option == null
          ? NonEvmFeeCompact(feeText: feesBtc, fiatText: feeFiat)
          : NonEvmFeeCompact(
              feeText: feesBtc,
              fiatText: feeFiat,
              speedLabel: _btcSpeedLabel(_btcFeeModel!.selectedSpeed),
              estimatedTime: GasTrackerApi.formatEstimatedTime(
                option.estimatedSeconds,
              ),
              rateText: option.feeRate != null
                  ? '${option.feeRate} ${option.feeRateUnit ?? "sat/byte"}'
                  : null,
              hasError:
                  totalSat > 0 &&
                  widget.coinModel.balanceDoubleAll() < totalSat / 100000000,
              onTap: _openBtcGasSettings,
            ),
      rows: [
        InfoRow(
          label: S.of(context).g_key_nft_141,
          value: '$total ${widget.coinModel.config.unit}',
          valueColor: totalExceeds ? AppColorTokens.of(context).danger : null,
          trailing: utxoLoad == Load.loading
              ? SizedBox.square(
                  dimension: AppSpacing.space8,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : null,
        ),
        if (totalExceeds)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
            child: SendErrorWidget(message: S.of(context).g_key_t_29(coinType)),
          ),
      ],
    );
  }

  Future<void> reviewTransaction() async {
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
          builder: (context) =>
              WalletBaseSend(null, trModel, widget.coinModel.config.unit),
        ),
      );
      if (!mounted) return;
      if (check == true) signTx(trModel);
    } finally {
      if (mounted) setState(() => _sendPreparing = false);
    }
  }
}
