part of 'swap_ast_home.dart';

extension _SwapAstHomeBuild on _SwapAstHomeState {
  Widget buildPage(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        text: S.of(context).g_swap_key_33,
        actions: [
          IconButton(
            onPressed: () {
              closeKeyboard();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SwapAstTransactions()),
              );
            },
            tooltip: S.of(context).g_key_tran_1,
            icon: Icon(
              Icons.history,
              color: AppColorTokens.of(context).textSecondary,
            ),
          ),
          IconButton(
            onPressed: queryWidget,
            tooltip: S.of(context).g_swap_key_33,
            icon: Icon(
              Icons.help_outline,
              color: AppColorTokens.of(context).textSecondary,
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
                backgroundColor: AppColorTokens.of(context).brandFill,
                color: AppColorTokens.of(context).onBrandFill,
                displacement: 36.0,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.all(AppSpacing.space8),
                  child: youPay == null
                      ? _buildWithoutOffer(context)
                      : Column(
                          children: [
                            _buildSwapCard(context),
                            if (errorMessage.isNotEmpty) ...[
                              SizedBox(height: AppSpacing.space6),
                              _errorWidget(context),
                            ],
                            SizedBox(height: AppSpacing.space6),
                            SwapAstMinerFeeWidget(
                              payCoinModel: payCoinModel,
                              totalGasPrice: totalGasPrice,
                              gasPrice: gasPrice,
                              gas: gas,
                            ),
                          ],
                        ),
                ),
              ),
            ),
            if (youPay != null)
              SwapAstCheckWidget(
                readStatement: readStatement,
                onToggle: _toggleReadStatement,
              ),
            ListenableBuilder(
              listenable: payTextEditingController,
              builder: (_, _) => SwapAstPreviewButton(
                load: load,
                enabled: readStatement && checkPayInput(),
                onPreview: _onPreviewSwap,
                onRetry: init,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Pay and get share one card, separated by a divider and a static
  /// direction marker (the target token is fixed, so no flip affordance).
  Widget _buildSwapCard(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        children: [
          ListenableBuilder(
            listenable: payTextEditingController,
            builder: (_, _) => SwapAstPayWidget(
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
          ),
          SizedBox(height: AppSpacing.space4),
          SwapAstPercentWidget(onPercentTap: percentTap),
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
          SizedBox(height: AppSpacing.space4),
          SwapAstPriceWidget(youPay: youPay, getCoinModel: getCoinModel),
        ],
      ),
    );
  }

  /// No purchasable option yet: still loading, or the catalogue failed.
  Widget _buildWithoutOffer(BuildContext context) {
    if (load == Load.error) {
      return Padding(
        padding: EdgeInsets.only(top: AppSpacing.space16),
        child: AppEmptyState(
          icon: Icons.cloud_off_outlined,
          title: S.of(context).g_key_5,
          message: errorMessage.isEmpty ? null : errorMessage,
        ),
      );
    }
    final color = AppColorTokens.of(context).disabledBg;
    Widget bar(double width, double height) => Container(
      width: width,
      height: height,
      margin: EdgeInsets.symmetric(vertical: AppSpacing.space4),
      decoration: BoxDecoration(color: color, borderRadius: AppRadius.brSm),
    );
    return Semantics(
      label: S.of(context).g_key_106,
      child: AppCard(
        padding: EdgeInsets.all(AppSpacing.space8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < 2; i++) ...[
              bar(72, 12),
              bar(160, 32),
              bar(120, 12),
              if (i == 0) SizedBox(height: AppSpacing.space12),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildDirectionDivider(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space6),
      child: Row(
        children: [
          Expanded(
            child: Divider(color: tokens.border, height: 1, thickness: 0.5),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
            child: Icon(
              Icons.arrow_downward_rounded,
              size: 20.0,
              color: tokens.textSecondary,
            ),
          ),
          Expanded(
            child: Divider(color: tokens.border, height: 1, thickness: 0.5),
          ),
        ],
      ),
    );
  }

  Widget _errorWidget(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    final danger = tokens.textOnTintOf(tokens.danger);
    return Container(
      padding: EdgeInsets.all(AppSpacing.space6),
      decoration: BoxDecoration(
        color: tokens.dangerBg,
        borderRadius: AppRadius.brLg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 18, color: danger),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              errorMessage,
              style: AppTypography.bodySm.copyWith(color: danger),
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
      Padding(
        padding: EdgeInsets.all(AppSpacing.space8),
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
