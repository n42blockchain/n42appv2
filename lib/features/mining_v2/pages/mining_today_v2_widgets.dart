part of 'mining_today_v2.dart';

/// Widget builder mixin for MiningTodayV2.
/// Provides extracted widget builder methods used in the build tree.
mixin _MiningTodayV2WidgetsMixin
    on ConsumerState<MiningTodayV2>, _MiningTodayV2LogicMixin {
  /// 顶部导航栏
  Widget buildTopBar(BuildContext context) {
    return AppHomeTopBar(
      title: S.current.g_home_key3,
      titleChild: Builder(
        builder: (context) {
          final walletName = ref.watch(
            miningBridgeProvider.select((p) => p.walletName),
          );
          final blueColor = AppColorTokens.of(context).brand;
          return InkWell(
            onTap: showChangeAddress,
            child: Container(
              height: AppTouch.scaled(80),
              alignment: Alignment.center,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        walletName,
                        style: AppTypography.body.copyWith(
                          color: blueColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (!AppConfig.isMainChainMining)
                        Text(
                          S.of(context).g_key_147,
                          style: AppTypography.captionSm.copyWith(
                            color: blueColor,
                          ),
                        ),
                    ],
                  ),
                  SizedBox(
                    height: 20.0,
                    width: 20.0,
                    child: Icon(
                      Icons.arrow_drop_down,
                      color: blueColor,
                      size: 20.0,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      onLeftImageClick: () {
        Scaffold.of(context).openDrawer();
      },
      onLeftImageUri: "assets/wallet/menu.png",
      actions: [
        SizedBox(width: AppSpacing.space2),
        AppTapArea(
          tooltip: S.of(context).g_key_94,
          onTap: () {
            Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => const MiningSetting()));
          },
          child: Image.asset(
            "assets/mining/set.png",
            width: 20.0,
            color: AppColorTokens.of(context).brand,
          ),
        ),
      ],
    );
  }

  /// 测试网警告横幅
  Widget buildTestnetWarning(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: EdgeInsets.all(AppSpacing.space6),
      margin: EdgeInsets.all(AppSpacing.space8),
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).dangerBg,
        borderRadius: AppRadius.brLg,
      ),
      child: Text(
        S.of(context).g_mining_key_74,
        style: AppTypography.bodySm.copyWith(
          color: AppColorTokens.of(context).danger,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  /// 柱状图展示历史7天挖矿数据
  Widget buildBarChart(BuildContext context, MiningV2Provider mpValue) {
    final c = AppColorTokens.of(context);
    return ChartHistogram(
      isLoading: mpValue.isLoading7DayData,
      titleModel: TitleModel(),
      barChartModel: mpValue.isShowDefaultBar
          ? BarChartModel(
              bgColor: c.brandSubtle,
              fgColor: c.brandSubtle,
              fgColorMax: c.brandSubtle,
              touchColor: c.brandSubtle,
              width: 10.0,
              values: [10, 10, 10, 10, 10, 10, 10],
            )
          : BarChartModel(
              bgColor: c.brandSubtle,
              fgColor: c.brand,
              fgColorMax: c.brand,
              touchColor: c.warning,
              width: 10.0,
              values: mpValue.barChartValues,
            ),
      bottomTitle: BottomTitle(
        titles: mpValue.isShowDefaultBar
            ? ['/', '/', '/', '/', '/', '/', '/']
            : mpValue.barChartTitle,
        style: AppTypography.captionSm.copyWith(
          color: AppColorTokens.of(context).textSubtitle,
        ),
        specialStyle: AppTypography.captionSm.copyWith(
          color: AppColorTokens.of(context).textItem,
          fontWeight: FontWeight.w600,
        ),
        space: AppSpacing.space8,
      ),
      alertMessageGroups: mpValue.barChartAlertMessageList,
    );
  }

  /// 收益面板（今日/昨日收益 + 总收益/总价值）
  Widget buildDataBroadRows(BuildContext context, MiningV2Provider mpValue) {
    final s = S.of(context);
    // A staked wallet has rewards; until they are read they are unknown.
    final unknown = mpValue.depositsEnable == true && mpValue.isShowDefaultBar;
    final totalUnknown =
        mpValue.depositsEnable == true && !mpValue.totalRevenueKnown;
    String amount(double value, bool unknown) =>
        unknown ? '—' : '${dataUtils.formatNum(value, 6)} ${CoinType.N.name}';
    final cells = [
      MiningDataBroad(
        titleText: s.g_mining_key_10,
        value: amount(mpValue.todayCycleRewardsValue, unknown),
      ),
      MiningDataBroad(
        titleText: s.g_mining_key_11,
        value: amount(mpValue.yesterdayCycleRewardsValue, unknown),
        tipsText: s.g_mining_key_12,
        showTips: true,
      ),
      MiningDataBroad(
        titleText: s.g_mining_key_13,
        value: amount(mpValue.miningTotalRevenue, totalUnknown),
      ),
      MiningDataBroad(
        titleText: s.g_mining_key_14,
        value: totalUnknown || mpValue.nPrice == 0
            ? '—'
            : "\$${NumberFormat("#,##0.0#", "en_US").format((mpValue.nPrice * mpValue.miningTotalRevenue))}",
        tipsText: s.g_mining_key_15,
        showTips: true,
      ),
    ];
    final single = MediaQuery.textScalerOf(context).scale(1) > 1.2;
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: LayoutBuilder(
        builder: (context, box) {
          final gap = AppSpacing.space6;
          return Wrap(
            spacing: gap,
            runSpacing: gap,
            children: [
              for (final cell in cells)
                SizedBox(
                  width: single ? box.maxWidth : (box.maxWidth - gap) / 2,
                  child: cell,
                ),
            ],
          );
        },
      ),
    );
  }

  /// 赎回按钮和提示区域
  Widget buildRedemptionSection(
    BuildContext context,
    MiningV2Provider mpValue,
  ) {
    final isLoading = mpValue.exitDepositLoad == Load.loading;
    return Column(
      children: [
        if (mpValue.showRedemption == true && mpValue.redeem == false)
          Padding(
            padding: EdgeInsets.only(top: AppSpacing.space8),
            child: AppCard(
              padding: EdgeInsets.zero,
              child: AppButton(
                variant: AppButtonVariant.text,
                label: S.of(context).g_mining_key_77,
                loading: isLoading,
                onPressed: () {
                  if (!isLoading) unLockAstMining();
                },
              ),
            ),
          ),
        if (mpValue.depositsEnable == true && mpValue.showRedemption == false)
          _buildOrangeTip(S.of(context).g_mining_key_88),
        if (mpValue.depositsEnable == true &&
            mpValue.redeem == true &&
            mpValue.showRedemption2 == true)
          _buildOrangeTip(S.of(context).g_mining_key_115),
      ],
    );
  }

  Widget _buildOrangeTip(String text) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space8,
        AppSpacing.space8,
        0,
      ),
      child: Row(
        children: [
          Icon(Icons.schedule_rounded, size: 18, color: c.warning),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              text,
              style: AppTypography.footnote.copyWith(color: c.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}
