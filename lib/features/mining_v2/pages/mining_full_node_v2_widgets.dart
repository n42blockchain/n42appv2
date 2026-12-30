part of 'mining_full_node_v2.dart';

/// Widget builder mixin for MiningFullNodeV2.
/// Provides extracted widget builder methods used in the build tree.
mixin _MiningFullNodeV2WidgetsMixin
    on ConsumerState<MiningFullNodeV2>, _MiningFullNodeV2LogicMixin {
  Widget buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space6,
        0,
        AppSpacing.space6,
        AppSpacing.space4,
      ),
      child: Text(
        title,
        style: AppTypography.footnote.copyWith(
          color: AppColorTokens.of(context).textSecondary,
        ),
      ),
    );
  }

  /// 支付方式选项（单选样式）
  Widget buildPayMethod(
    String icon,
    String payType, {
    bool isSelected = false,
    GestureTapCallback? onTap,
    String? errTips,
    Widget? action,
  }) {
    final c = AppColorTokens.of(context);
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: isSelected,
      child: AppCard(
        onTap: onTap,
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space8,
          vertical: AppSpacing.space6,
        ),
        child: Row(
          children: [
            Image.asset(icon, width: 24, height: 24),
            SizedBox(width: AppSpacing.space6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    payType,
                    style: AppTypography.body.copyWith(color: c.textPrimary),
                  ),
                  if (errTips != null)
                    Text(
                      errTips,
                      style: AppTypography.footnote.copyWith(color: c.danger),
                    ),
                ],
              ),
            ),
            ?action,
            SizedBox(width: AppSpacing.space4),
            Icon(
              isSelected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              size: 22,
              color: isSelected ? c.brand : c.textTertiary,
            ),
          ],
        ),
      ),
    );
  }

  /// 提示信息
  Widget buildInfoTip(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space6,
        AppSpacing.space4,
        AppSpacing.space6,
        0,
      ),
      child: Text(
        S.of(context).g_mining_key46,
        style: AppTypography.footnote.copyWith(
          color: AppColorTokens.of(context).textSecondary,
        ),
      ),
    );
  }

  /// 支付方式列表（含余额展示）
  Widget buildPayMethods() {
    final balance = nBalance;
    return buildPayMethod(
      "assets/mining/pay_wallet.png",
      "${S.current.g_mining_key_42}: ${balance ?? '—'} ${CoinType.N.name}",
      // An unread balance is unknown, not too small.
      errTips: balance != null && balance <= widget.nNum
          ? S.current.g_mining_key_43
          : null,
      isSelected: _payMethod == 0,
      onTap: () {
        setState(() {
          _payMethod = 0;
        });
      },
      action: balance == null && !isLoadingAstBalance
          ? AppButton(
              label: S.current.g_key_retry,
              variant: AppButtonVariant.text,
              expand: false,
              onPressed: checkNBalance,
            )
          : null,
    );
  }

  /// 私钥保存卡片
  Widget buildPrivateKeyCard(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.only(top: AppSpacing.space12),
      child: AppCard(
        padding: EdgeInsets.all(AppSpacing.space8),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  savePrivateKey
                      ? Icons.check_circle_rounded
                      : Icons.vpn_key_outlined,
                  size: 22,
                  color: savePrivateKey ? c.success : c.warning,
                ),
                SizedBox(width: AppSpacing.space6),
                Expanded(
                  child: Text(
                    S.of(context).g_mining_key_78,
                    style: AppTypography.bodySm.copyWith(color: c.textPrimary),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.space6),
            AppButton(
              label: S.of(context).g_mining_key_79,
              variant: AppButtonVariant.secondary,
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => MiningOutputTip()),
                );
                if (result != null && mounted) {
                  setState(() {
                    savePrivateKey = true;
                    encrypteData = result;
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  /// 底部确认按钮
  Widget buildBottomButton(BuildContext context, Load depositLoad) {
    final isLoading = depositLoad == Load.loading;

    return Padding(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: AppButton(
        label: S.of(context).g_key_78,
        loading: isLoading,
        onPressed: () async {
          if (isLoading) return;
          if (_payType != 0 || _payMethod != 0) return;

          if (nBalance == null || nBalance! < widget.nNum) {
            await checkNBalance();
          }
          if (!mounted) return;
          if (nBalance == null || nBalance! < widget.nNum) return;

          showGroupConfirmDialog(this.context, widget.nNum, '640s', () async {
            await handlerData();
          });
        },
      ),
    );
  }
}
