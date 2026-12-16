part of 'swap_ast_home.dart';

extension _SwapAstHomeBuild on _SwapAstHomeState {
  Widget buildPage(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        text: S.of(context).g_swap_key_33,
        actions: [
          Center(
            child: InkWell(
              onTap: () {
                closeKeyboard();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SwapAstTransactions(),
                  ),
                );
              },
              customBorder: const CircleBorder(),
              child: Container(
                // 88.w≈44dp 命中区（触控红线），图标视觉 44.w 不变
                height: AppTouch.target,
                width: AppTouch.target,
                alignment: Alignment.center,
                child: SizedBox(
                  height: ScreenUtil().setWidth(44),
                  width: ScreenUtil().setWidth(44),
                  child: Image.asset(
                    'assets/wallet/swap/record.png',
                    color: AppColorTokens.of(context).brand,
                  ),
                ),
              ),
            ),
          ),
          Center(
            child: InkWell(
              onTap: queryWidget,
              customBorder: const CircleBorder(),
              child: Container(
                height: AppTouch.target,
                width: AppTouch.target,
                alignment: Alignment.center,
                margin: EdgeInsets.only(right: AppSpacing.space4),
                child: Image.asset(
                  'assets/wallet/swap/doubt.png',
                  color: AppColorTokens.of(context).brand,
                  width: ScreenUtil().setWidth(44),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        // Fixed bottom action + scrollable content, without a hardcoded
        // spacer that breaks on short/large screens.
        child: Column(
          children: [
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  if (load == Load.finish || load == Load.error) {
                    await init();
                  }
                },
                backgroundColor: AppThemeUtils.getColorByKey(
                  context,
                  AppThemeKeys.mainButtonBgColor.name,
                ),
                color: AppThemeUtils.getColorByKey(
                  context,
                  AppThemeKeys.mainButtonTextColor.name,
                ),
                displacement: ScreenUtil().setWidth(72.0),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      _buildSwapCard(context),
                      SwapAstPriceWidget(
                        youPay: youPay,
                        getCoinModel: getCoinModel,
                      ),
                      SwapAstPercentWidget(onPercentTap: percentTap),
                      SwapAstMinerFeeWidget(
                        payCoinModel: payCoinModel,
                        totalGasPrice: totalGasPrice,
                        gasPrice: gasPrice,
                        gas: gas,
                      ),
                      SwapAstCheckWidget(
                        readStatement: readStatement,
                        onToggle: _toggleReadStatement,
                      ),
                      if (errorMessage.isNotEmpty) _errorWidget(context),
                      SizedBox(height: AppSpacing.space8),
                    ],
                  ),
                ),
              ),
            ),
            SwapAstPreviewButton(
              load: load,
              onPreview: _onPreviewSwap,
              onRetry: init,
            ),
          ],
        ),
      ),
    );
  }

  /// Pay and get share one card, separated by a divider and a static
  /// direction marker (the target token is fixed, so no flip affordance).
  Widget _buildSwapCard(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space8,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      decoration: BoxDecoration(
        color: AppThemeUtils.getColorByKey(
          context,
          AppThemeKeys.itemBgColor4.name,
        ),
        borderRadius: AppRadius.brLg,
        border: Border.all(color: tokens.border),
      ),
      child: Column(
        children: [
          SwapAstPayWidget(
            payController: payTextEditingController,
            payNode: payNode,
            getNode: getNode,
            youPay: youPay,
            payCoinModel: payCoinModel,
            token: token,
            hasValidInput: checkPayInput(),
            swapAstList: swapAstList,
            regular: _regular,
            embedded: true,
            onPayChanged: (v) => payInput(value: v),
            onPayEditingComplete: payInput,
            onChainSelected: _onChainSelected,
            onAddToken: init,
            onCloseKeyboard: closeKeyboard,
          ),
          _buildDirectionDivider(context),
          SwapAstGetWidget(
            getController: getTextEditingController,
            getNode: getNode,
            payNode: payNode,
            getCoinModel: getCoinModel,
            getLoad: getLoad,
            embedded: true,
            onGetChanged: (v) => getInput(value: v),
            onGetEditingComplete: getInput,
          ),
        ],
      ),
    );
  }

  Widget _buildDirectionDivider(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      child: Row(
        children: [
          Expanded(child: Divider(color: tokens.border, height: 1)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
            child: Icon(
              Icons.south,
              size: ScreenUtil().setWidth(40),
              color: tokens.brand,
            ),
          ),
          Expanded(child: Divider(color: tokens.border, height: 1)),
        ],
      ),
    );
  }

  Widget _errorWidget(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space2,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space4,
        vertical: AppSpacing.space4,
      ),
      decoration: BoxDecoration(
        color: tokens.dangerBg,
        borderRadius: AppRadius.brMd,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: ScreenUtil().setWidth(32),
            color: tokens.danger,
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              errorMessage,
              style: AppTypography.bodySm.copyWith(color: tokens.danger),
            ),
          ),
        ],
      ),
    );
  }

  void closeKeyboard() {
    FocusScope.of(context).unfocus();
  }

  void queryWidget() {
    sheetBottom(
      context,
      "",
      Container(
        height: ScreenUtil().setWidth(200),
        width: double.infinity,
        alignment: Alignment.center,
        child: Text(
          S.of(context).g_swap_key_21,
          style: AppTypography.body.copyWith(
            color: AppColorTokens.of(context).textPrimary,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Future<void> _onPreviewSwap() async {
    closeKeyboard();
    if (load != Load.finish) return;
    if (!readStatement) return;
    if (!checkPayInput()) return;

    final bool gasOk = await estimateGasEth();
    if (!mounted) return;
    if (!gasOk || errorMessage.isNotEmpty) return;

    final bool orderOk = await newOrder();
    if (!mounted) return;
    if (!orderOk) return;
    if (!checkPayInput()) return;

    final String send = payTextEditingController.text;
    final String receive = getTextEditingController.text;
    final String balance = dec.Decimal.parse(
      (getCoinModel!.balanceDoubleAll() + double.parse(receive)).toString(),
    ).toString();
    final String date = dformat.formatDate(DateTime.now(), [
      dformat.yyyy,
      '/',
      dformat.mm,
      '/',
      dformat.dd,
      ' ',
      dformat.am,
      ' ',
      dformat.hh,
      ':',
      dformat.nn,
    ]);

    final bool? rData = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => SwapAstSummary(
          send,
          receive,
          balance,
          date,
          payCoin: youPay?.payCoin ?? 'USDT',
        ),
      ),
    );
    if (!mounted) return;
    if (rData == true) {
      payTap();
    } else {
      cancelOrder();
    }
  }
}
