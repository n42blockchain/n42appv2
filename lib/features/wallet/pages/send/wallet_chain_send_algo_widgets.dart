part of 'wallet_chain_send_algo.dart';

/// UI widget build methods for [_WalletChainSendAlgoState].
///
/// Depends on [_AlgoSendLogicMixin] for all shared state and business methods.
mixin _AlgoSendWidgetsMixin on _AlgoSendLogicMixin {
  Widget algoAddToken() {
    final String contract = widget.coinModel.isTest
        ? widget.coinModel.config.contractTest
        : widget.coinModel.config.contract;
    return Container(
      margin: EdgeInsets.only(bottom: AppSpacing.space8),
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

  String _formatAlgo(double value, String unit) =>
      '${regular.formartNumDouble(value, 14, isCrop: true, isFill0: false)} $unit';

  /// Balance, protocol reserve and what is left to spend.
  ({double minimum, double available}) _reserve(CoinModel? model) {
    final BigInt reserve = model?.other is AlgoModel
        ? (model!.other as AlgoModel).minBalance
        : BigInt.from(AlgoModel.defaultMinBalance);
    final double minimum = toEther(
      reserve.toString(),
      model?.config.decimals ?? 6,
    ).toDouble();
    // A freshly created / emptied account can be below the protocol reserve.
    // Never show a negative "available" balance.
    return (
      minimum: minimum,
      available: ((model?.balanceDoubleAll() ?? 0) - minimum)
          .clamp(0.0, double.infinity)
          .toDouble(),
    );
  }

  List<String> balanceLines() {
    final s = S.of(context);
    final unit = widget.coinModel.config.unit;
    final balance = s.g_ui_balance_value(
      '${widget.coinModel.balanceStringAll()} $unit',
    );
    // With no ALGO at all, minimum/available rows only explain a negative
    // number the user cannot act on. Hide them until balance is positive.
    if (widget.coinModel.config.isContract ||
        widget.coinModel.balance <= BigInt.zero) {
      return [balance];
    }
    final reserve = _reserve(widget.coinModel);
    return [
      balance,
      s.g_ui_min_balance_value(_formatAlgo(reserve.minimum, unit)),
      '${s.g_key_43}: ${_formatAlgo(reserve.available, unit)}',
    ];
  }

  Widget costCard() {
    final s = S.of(context);
    final chain = chainModel;
    // The fee is always paid in ALGO (6 decimals), independent of an ASA's
    // own decimals. Fall back to 6 when the native chain model is missing.
    final payer = feeCoinOf(widget.coinModel, chain);
    final int decimals = payer?.config.decimals ?? 6;
    final feeText = totalGasPrice == BigInt.zero
        ? '—'
        : '${toEther(totalGasPrice.toString(), decimals)} ${widget.coinModel.config.coinType}';
    final showReserve =
        widget.coinModel.config.isContract &&
        chain != null &&
        chain.balance > BigInt.zero;
    final reserve = _reserve(chain);
    return SendCostCard(
      coinModel: widget.coinModel,
      chainModel: chain,
      fee: NonEvmFeeCompact(
        feeText: feeText,
        fiatText: sendFeeFiat(widget.coinModel, chain, totalGasPrice),
      ),
      rows: [
        // Same rule as the main balance block: no need to explain a negative
        // available balance when the native account holds no ALGO.
        if (showReserve) ...[
          InfoRow(
            label: s.g_ui3_min_balance,
            value: _formatAlgo(reserve.minimum, chain.config.unit),
          ),
          InfoRow(
            label: s.g_key_43,
            value: _formatAlgo(reserve.available, chain.config.unit),
          ),
        ],
      ],
    );
  }
}
