part of 'transaction_detail_eth.dart';

/// UI section widgets for [_TransactionDetailEthState].
extension _TransactionDetailEthSections on _TransactionDetailEthState {
  Widget buildTxDataWidget() {
    final s = S.of(context);
    if (load == Load.loading) return const TxDetailSkeleton();
    if (transactionInfo == null) {
      return AppEmptyState(
        icon: Icons.receipt_long_outlined,
        title: s.g_key_132,
      );
    }
    final coinType = widget.coinModel.config.coinType;
    final unknown =
        transactionInfoReceipt == null &&
        (_receiptLookupFailed || transactionInfo?['blockHash'] != null);

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      child: Column(
        children: [
          TxSummary(
            amount: value,
            status: unknown
                ? s.g_ui_unknown_status
                : txDisplayText(s, resultStr),
            outcome: unknown
                ? TxOutcome.unknown
                : switch (resultStr) {
                    'Success' => TxOutcome.success,
                    'Failed' => TxOutcome.failed,
                    _ => TxOutcome.pending,
                  },
            hint: txDisplayText(s, errorMessage),
          ),
          TxFactCard(
            rows: [
              txAddressFact(
                context,
                s.g_key_75,
                transactionInfo?['from'],
                coinType: coinType,
              ),
              txAddressFact(context, s.g_key_38, trm.to1, coinType: coinType),
              txFact(context, s.g_key_wallet_k58, trm.message),
            ],
          ),
          TxFactCard(
            rows: [
              txFact(context, s.g_key_t_15, gasPrice),
              txFact(context, s.g_key_101, gasLimit),
              txFact(context, s.g_key_wallet_k56, nonce),
            ],
          ),
          TxFactCard(
            rows: [
              txCopyFact(context, s.g_key_wallet_k37, transactionInfo?['hash']),
              txCopyFact(
                context,
                s.g_key_wallet_k54,
                transactionInfo?['blockHash'],
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space12),
        ],
      ),
    );
  }

  /// pending 交易的「加速 / 取消」操作区（replace-by-fee）。仅在 [_canReplace]
  /// 为真（自己发出、无回执、已拿到链上原交易）时展示。
  Widget buildReplaceActions() {
    final s = S.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      child: Row(
        children: [
          Expanded(
            child: AppButton(
              label: s.g_key_79,
              variant: AppButtonVariant.secondary,
              onPressed: _replacing ? null : () => _confirmReplace(true),
            ),
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: AppButton(
              label: s.g_key_wallet_tx_speedup,
              loading: _replacing,
              onPressed: _replacing ? null : () => _confirmReplace(false),
            ),
          ),
        ],
      ),
    );
  }

  /// 二次确认后再执行 replace-by-fee（提价 20% 广播覆盖交易）。
  Future<void> _confirmReplace(bool isCancel) async {
    final s = S.of(context);
    final ok = await AppDialog.confirm(
      context,
      title: isCancel ? s.g_key_79 : s.g_key_wallet_tx_speedup,
      message: s.g_key_wallet_tx_replace_hint,
      confirmText: s.g_key_78,
      cancelText: s.g_key_79,
      danger: isCancel,
    );
    if (ok == true) await _replaceTx(isCancel);
  }
}
