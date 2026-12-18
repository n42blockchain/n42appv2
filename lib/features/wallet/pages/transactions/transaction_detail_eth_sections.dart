part of 'transaction_detail_eth.dart';

/// UI section widgets for [_TransactionDetailEthState].
extension _TransactionDetailEthSections on _TransactionDetailEthState {
  Color _color(AppThemeKeys key) => AppColorTokens.resolve(context, key.name);
  Widget buildErrorWidget() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        InkWell(
          onTap: init,
          child: Container(
            height: AppTouch.scaled(80),
            width: AppTouch.scaled(80),
            padding: EdgeInsets.all(AppSpacing.space2),
            child: Icon(
              Icons.refresh,
              color: _color(AppThemeKeys.mainBlueColor),
            ),
          ),
        ),
        buildErrorMessageWidget(),
      ],
    );
  }

  Widget buildTxDataWidget() {
    if (transactionInfo == null) {
      return const IntrinsicHeight(child: Center(child: EmptyView()));
    }
    final s = S.of(context);
    final divider = Divider(height: 0.5);

    return SingleChildScrollView(
      child: Column(
        children: [
          buildItemWidget(
            s.g_key_wallet_k37,
            transactionInfo?['hash'] ?? "",
            copy: true,
          ),
          divider,
          buildItemWidget(s.g_key_wallet_k33, _txDisplayText(s, resultStr)),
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
          SizedBox(height: 70.0),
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
        vertical: 10.0,
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: _replacing ? null : () => _confirmReplace(true),
              child: Text(s.g_key_79),
            ),
          ),
          SizedBox(width: 10.0),
          Expanded(
            child: FilledButton(
              onPressed: _replacing ? null : () => _confirmReplace(false),
              child: _replacing
                  ? SizedBox(
                      width: AppSpacing.space8,
                      height: AppSpacing.space8,
                      child: const CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(s.g_key_wallet_tx_speedup),
            ),
          ),
        ],
      ),
    );
  }

  /// 二次确认后再执行 replace-by-fee（提价 20% 广播覆盖交易）。
  Future<void> _confirmReplace(bool isCancel) async {
    final s = S.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        title: Text(isCancel ? s.g_key_79 : s.g_key_wallet_tx_speedup),
        content: Text(s.g_key_wallet_tx_replace_hint),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(s.g_key_79),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(s.g_key_78),
          ),
        ],
      ),
    );
    if (ok == true) await _replaceTx(isCancel);
  }

  Widget buildSearchWidget() {
    void searchAction() {
      closeKeyboard();
      init();
    }

    return Container(
      margin: EdgeInsets.all(AppSpacing.space8),
      padding: EdgeInsets.only(left: 10.0),
      decoration: BoxDecoration(
        color: _color(AppThemeKeys.itemBgColor),
        borderRadius: BorderRadius.circular(AppSpacing.space2),
      ),
      constraints: BoxConstraints(maxHeight: 36.0, minHeight: 36.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              style: AppTypography.bodySm.copyWith(
                color: _color(AppThemeKeys.mainTextColor),
              ),
              controller: searchEditingController,
              textInputAction: TextInputAction.search,
              keyboardType: TextInputType.text,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  vertical: AppSpacing.space2,
                ),
                hintText: S.of(context).search,
                border: InputBorder.none,
                errorBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                isCollapsed: true,
              ),
              maxLines: 1,
              onEditingComplete: searchAction,
            ),
          ),
          AppTapArea(
            onTap: searchAction,
            tooltip: S.of(context).search,
            child: Container(
              width: 30.0,
              height: 30.0,
              alignment: Alignment.center,
              child: Icon(
                Icons.search,
                color: _color(AppThemeKeys.mainBlueColor),
                size: AppSpacing.space8,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildErrorMessageWidget() {
    if (errorMessage.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: EdgeInsets.only(
        top: 10.0,
        left: AppSpacing.space8,
        right: AppSpacing.space8,
      ),
      padding: EdgeInsets.all(AppSpacing.space8),
      width: double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        color: _color(AppThemeKeys.errorBgColor2),
      ),
      child: Text(
        _txDisplayText(S.of(context), errorMessage),
        style: AppTypography.body.copyWith(
          color: _color(AppThemeKeys.errorTextColor),
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget buildItemWidget(String title, String value, {bool copy = false}) {
    final Color accent = _color(AppThemeKeys.mainBlueColor);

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
              color: _color(AppThemeKeys.mainTextColor),
            ),
          ),
          SizedBox(height: 10.0),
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
