part of 'wallet_chain_send_memo.dart';

/// UI widget methods mixin for [_WalletChainSendMemoState].
///
/// Depends on [_MemoSendLogicMixin] for all shared state and business methods.
mixin _MemoSendWidgetsMixin on _MemoSendLogicMixin {
  Widget costCard() {
    final unknown =
        (_isStellarNative && _currentStellarFunds == null) ||
        (_isCardanoNative && _currentCardanoPlan == null) ||
        (_isEgldNative && _currentEgldQuote == null) ||
        (_isNearNative && !_hasNearQuote);
    return SendCostCard(
      coinModel: widget.coinModel,
      chainModel: chainModel,
      fee: NonEvmFeeCompact(
        feeText: unknown
            ? '—'
            : sendFeeText(widget.coinModel, chainModel, totalGasPrice),
        fiatText: unknown
            ? null
            : sendFeeFiat(widget.coinModel, chainModel, totalGasPrice),
      ),
      rows: [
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
}
