part of 'wallet_search_coin.dart';

/// Item widgets for [WalletSearchCoin].
///
/// Extracted to keep the main file under the 500-line threshold while
/// preserving all public API and logic unchanged.
extension _CoinItemWidgets on _WalletSearchCoinState {
  Widget coinItemWidget(CoinModel coinInfo, WalletActionProvider waValue) {
    final mainColor = AppColorTokens.of(context).textPrimary;
    final subColor = AppColorTokens.of(context).textSubtitle;
    final lineColor = AppColorTokens.of(context).brandSubtle;

    final balance = coinInfo.value;
    final balanceStr = balance >= 1000000000
        ? _regular.getMoneyAbbreviation(balance)
        : _oCcy.format(balance);
    final config = coinInfo.config;
    final coinSymbol =
        (config.miniName.isNotEmpty ? config.miniName : config.coinType).trim();
    final iconUrl = config.icon.trim();
    final isContract = config.isContract;
    final mainCoinIconUrl = coinInfo.mainCoinIcon?.trim() ?? '';

    final Widget image = coinSymbol.isEmpty || iconUrl.isEmpty
        ? Image.asset('assets/img/list_default.png')
        : ImageNetWork(
            imageUrl: iconUrl,
            placeholder: 'assets/img/list_default.png',
          );

    final Widget? mainImage = isContract && mainCoinIconUrl.isNotEmpty
        ? ImageNetWork(
            imageUrl: mainCoinIconUrl,
            placeholder: 'assets/img/list_default.png',
          )
        : null;

    final Widget errorBadge = shouldShowBalanceLoadWarning(coinInfo)
        ? Container(
            height: AppSpacing.space8,
            width: AppSpacing.space8,
            margin: EdgeInsets.only(right: AppSpacing.space2),
            child: Image.asset(
              "assets/img/error.png",
              color: AppColorTokens.of(context).warning,
            ),
          )
        : const SizedBox.shrink();

    return InkWell(
      onTap: () async {
        _closeKeyboard();
        // 选中时把当前关键词存入历史
        final kw = _inputCtrl.text.trim();
        if (kw.isNotEmpty) _saveToHistory(kw);
        await _navigateForCoin(coinInfo);
        if (!mounted) return;
        Navigator.pop(context);
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: AppSpacing.space8,
          horizontal: 10.0,
        ),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(width: 0.5, color: lineColor)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            errorBadge,
            Container(
              width: 26.0,
              height: 36.0,
              margin: EdgeInsets.only(right: AppSpacing.space2),
              child: Stack(
                children: [
                  Positioned(
                    top: AppSpacing.space2,
                    bottom: AppSpacing.space2,
                    left: 0,
                    right: 0,
                    child: image,
                  ),
                  if (mainImage != null)
                    Positioned(
                      top: 0,
                      left: 0,
                      height: AppSpacing.space6,
                      width: AppSpacing.space6,
                      child: mainImage,
                    ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          coinSymbol.isEmpty ? '--' : coinSymbol,
                          style: AppTypography.headline.copyWith(
                            color: mainColor,
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                      Text(
                        '\$$balanceStr',
                        style: AppTypography.headline.copyWith(
                          fontWeight: FontWeight.w400,
                          color: mainColor,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _formatAddress(coinInfo.address),
                        style: AppTypography.headline.copyWith(
                          fontWeight: FontWeight.w400,
                          color: subColor,
                        ),
                      ),
                      const Spacer(),
                      _percentageWidget(coinInfo.percentage),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildHistorySection(WalletActionProvider waValue) {
    final subColor = AppColorTokens.of(context).textSubtitle;

    return Padding(
      padding: EdgeInsets.only(
        left: 10.0,
        right: AppSpacing.space2,
        bottom: AppSpacing.space2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  S.of(context).g_key_coin_search_recent,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.caption.copyWith(
                    color: subColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              TextButton(
                onPressed: _clearHistory,
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.space4,
                    vertical: AppSpacing.space2,
                  ),
                  minimumSize: const Size(
                    AppTouch.minTarget,
                    AppTouch.minTarget,
                  ),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  S.of(context).g_key_batch_clear_all,
                  style: AppTypography.caption.copyWith(color: subColor),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space2),
          Wrap(
            spacing: 6.0,
            runSpacing: AppSpacing.space2,
            children: _history.map((kw) => _historyChip(kw, waValue)).toList(),
          ),
          SizedBox(height: AppSpacing.space4),
          Divider(height: 1, color: AppColorTokens.of(context).brandSubtle),
          SizedBox(height: 2.0),
        ],
      ),
    );
  }

  Widget _historyChip(String keyword, WalletActionProvider waValue) {
    final mainColor = AppColorTokens.of(context).textPrimary;
    final subColor = AppColorTokens.of(context).textSubtitle;
    final caption = AppTypography.caption;
    // The pill keeps its compact look; the keyword and the X each get a
    // full-height hit area of at least 44pt drawn over it.
    final pillHeight = caption.fontSize! * (caption.height ?? 1) + 10.0;
    final pillInset = pillHeight >= AppTouch.minTarget
        ? 0.0
        : (AppTouch.minTarget - pillHeight) / 2;

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppTouch.minTarget),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            top: pillInset,
            bottom: pillInset,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSpacing.space8),
                color: AppColorTokens.of(context).bgSurface,
                border: Border.all(color: AppColorTokens.of(context).border),
              ),
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppTapArea(
                onTap: () => _applyHistoryKeyword(keyword, waValue),
                borderRadius: BorderRadius.circular(AppSpacing.space8),
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 10.0,
                    right: AppSpacing.space2,
                  ),
                  child: Text(
                    keyword,
                    style: caption.copyWith(color: mainColor),
                  ),
                ),
              ),
              // 单独点击 X 只删除这条历史，不影响其他 chip
              AppTapArea(
                onTap: () => _removeFromHistory(keyword),
                tooltip: S.of(context).g_key_113,
                customBorder: const CircleBorder(),
                child: Icon(
                  Icons.close,
                  size: AppSpacing.space6,
                  color: subColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 地址截断显示，防止短地址越界崩溃。
  String _formatAddress(dynamic address) {
    if (address == null) return '';
    final s = address.toString();
    if (s.length < 12) return s;
    return '${s.substring(0, 6)}...${s.substring(s.length - 5)}';
  }

  Widget _percentageWidget(double percentage) {
    final color = percentage >= 0
        ? AppColorTokens.of(context).success
        : AppColorTokens.of(context).danger;
    return Text(
      '${percentage.toStringAsFixed(2)}%',
      style: AppTypography.caption.copyWith(color: color),
    );
  }
}
