part of 'transaction_detail_eth.dart';

/// UI section widgets for [_TransactionDetailEthState].
extension _TransactionDetailEthSections on _TransactionDetailEthState {
  Widget buildErrorWidget() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AppTapArea(
          onTap: init,
          tooltip: S.of(context).g_key_bridge_refresh,
          child: SizedBox(
            width: AppTouch.target,
            height: AppTouch.target,
            child: Icon(Icons.refresh, color: AppColorTokens.of(context).brand),
          ),
        ),
        buildErrorMessageWidget(),
      ],
    );
  }

  Widget buildTxDataWidget() {
    if (transactionInfo == null) {
      return AppEmptyState(
        icon: Icons.receipt_long_outlined,
        title: S.of(context).g_key_132,
      );
    }
    final s = S.of(context);
    final divider = Divider(
      height: 1,
      color: AppColorTokens.of(context).brandSubtle,
    );

    return SingleChildScrollView(
      child: Column(
        children: [
          buildItemWidget(
            s.g_key_wallet_k37,
            transactionInfo?['hash'] ?? "",
            copy: true,
          ),
          divider,
          buildItemWidget(
            s.g_key_wallet_k33,
            transactionInfoReceipt == null &&
                    (_receiptLookupFailed ||
                        transactionInfo?['blockHash'] != null)
                ? s.g_ui_unknown_status
                : _txDisplayText(s, resultStr),
          ),
          divider,
          buildItemWidget(
            s.g_key_wallet_k54,
            transactionInfo?['blockHash'] ?? "",
            copy: true,
          ),
          divider,
          buildAddressItemWidget(s.g_key_75, transactionInfo?['from'] ?? ""),
          divider,
          buildAddressItemWidget(s.g_key_38, trm.to1),
          divider,
          buildItemWidget(s.g_key_wallet_k55, value),
          divider,
          buildItemWidget(s.g_key_t_15, gasPrice),
          divider,
          buildItemWidget(s.g_key_101, gasLimit),
          divider,
          buildItemWidget(s.g_key_wallet_k56, nonce),
          divider,
          buildItemWidget(s.g_key_wallet_k58, trm.message ?? ""),
          divider,
          buildErrorMessageWidget(),
          if (_canReplace) buildReplaceActions(),
          SizedBox(height: AppSpacing.space16),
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

  Widget buildSearchWidget() {
    void searchAction() {
      closeKeyboard();
      init();
    }

    return Padding(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: AppTextField(
        controller: searchEditingController,
        hint: S.of(context).search,
        keyboardType: TextInputType.text,
        onSubmitted: (_) => searchAction(),
        suffix: AppTapArea(
          onTap: searchAction,
          tooltip: S.of(context).search,
          child: SizedBox(
            width: AppTouch.target,
            height: AppTouch.target,
            child: const Icon(Icons.search, size: 16),
          ),
        ),
      ),
    );
  }

  Widget buildErrorMessageWidget() {
    if (errorMessage.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: EdgeInsets.only(
        top: AppSpacing.space4,
        left: AppSpacing.space8,
        right: AppSpacing.space8,
      ),
      padding: EdgeInsets.all(AppSpacing.space8),
      width: double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: AppRadius.brMd,
        color: AppColorTokens.of(context).dangerBg,
      ),
      child: Text(
        _txDisplayText(S.of(context), errorMessage),
        style: AppTypography.body.copyWith(
          color: AppColorTokens.of(context).danger,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget buildItemWidget(String title, String value, {bool copy = false}) {
    final Color accent = AppColorTokens.of(context).brand;

    return _itemContainer(
      title: title,
      child: Row(
        children: [
          Expanded(
            child: Text(
              value,
              // Text-safe brand shade (system blue is 4.0:1 as text).
              style: AppTypography.body.copyWith(
                color: AppColorTokens.of(context).brandOnTint,
              ),
            ),
          ),
          if (copy)
            AppTapArea(
              tooltip: S.of(context).g_key_119,
              onTap: () {
                ToastUtils.init(context);
                Clipboard.setData(ClipboardData(text: value));
                ToastUtils.showFtToast(
                  child: successViewV1(S.of(context).copy),
                  duration: 3,
                );
              },
              child: Container(
                height: AppSpacing.space12,
                width: AppSpacing.space12,
                padding: EdgeInsets.all(AppSpacing.space2),
                child: Icon(Icons.copy, color: accent),
              ),
            ),
        ],
      ),
    );
  }

  Widget buildAddressItemWidget(String title, String address) {
    if (address.isEmpty) return const SizedBox.shrink();

    return _itemContainer(
      title: title,
      child: EnsAddressDisplay(
        address: address,
        coinType: widget.coinModel.coin['coinType'] ?? 'ETH',
        style: EnsDisplayStyle.full,
        showAvatar: true,
        showCopy: true,
        fontSize: AppTypography.body.fontSize,
      ),
    );
  }

  Widget _itemContainer({required String title, required Widget child}) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      alignment: Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTypography.body.copyWith(
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.space4),
          child,
        ],
      ),
    );
  }
}

/// Localizes the fixed English status / error strings set by the page logic
/// at display time; server-provided messages pass through unchanged.
String _txDisplayText(S s, String value) => switch (value) {
  'Pending' => s.g_key_t_2,
  'Success' => s.g_key_191,
  'Failed' => s.g_key_dex_status_failed,
  'Not found' => s.g_ui3_tx_not_found,
  'Invalid transaction hash' => s.g_ui3_invalid_tx_hash,
  'Receipt lookup failed' => s.g_ui3_receipt_lookup_failed,
  'Invalid transaction receipt' => s.g_ui3_invalid_tx_receipt,
  _ => value,
};
