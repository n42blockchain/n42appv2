import 'package:flutter/material.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_utils.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// 转账表单共用的内嵌动作，统一全链 MAX 胶囊与地址簿按钮的外观和命中区。
abstract final class SendFormActions {
  /// MAX 按钮：品牌填充胶囊 + 白字；[locked] 时显示只读锁图标。
  static AppFieldAction max({
    required BuildContext context,
    required VoidCallback? onTap,
    bool locked = false,
  }) {
    final c = AppColorTokens.of(context);
    return AppFieldAction(
      child: locked
          ? Icon(
              Icons.lock_outline_rounded,
              color: c.textSubtitle,
              size: AppSpacing.space12,
            )
          : Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
              child: Ink(
                height: 30.0,
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
                decoration: BoxDecoration(
                  color: c.brandFill,
                  borderRadius: AppRadius.brPill,
                ),
                child: Center(
                  widthFactor: 1,
                  child: Text(
                    S.of(context).g_key_197,
                    style: AppTypography.bodySm.copyWith(color: c.onBrandFill),
                  ),
                ),
              ),
            ),
      onTap: onTap,
    );
  }

  /// 收款地址右侧地址簿入口，44pt 命中区 + 主题色图标。
  static AppFieldAction addressBook({
    required BuildContext context,
    required VoidCallback onTap,
  }) {
    return AppFieldAction(
      child: Padding(
        padding: EdgeInsets.only(right: AppSpacing.space4),
        child: Tooltip(
          message: S.of(context).g_key_108,
          child: Icon(
            Icons.person_add_alt_1_rounded,
            color: AppColorTokens.of(context).brand,
            size: AppSpacing.space12,
          ),
        ),
      ),
      onTap: onTap,
    );
  }
}

/// 全链转账页共用的 Amount 区块：
/// 标题行（Amount + Balance）、单层描边金额输入框、USD 估值与单行缩略发款地址。
///
/// 各链只需传入自身控制器、校验回调与可选余额 / MAX 动作，不再复刻卡片与分隔线。
class SendAmountField extends StatelessWidget {
  const SendAmountField({
    super.key,
    required this.coinModel,
    required this.controller,
    required this.focusNode,
    required this.nextFocusNode,
    required this.amountErrorMessage,
    required this.onChanged,
    required this.onEditingComplete,
    required this.onMaxTap,
    this.balance,
    this.balanceAmountText,
    this.enabled = true,
    this.readOnly = false,
    this.locked = false,
    this.textInputAction,
  });

  final CoinModel coinModel;
  final TextEditingController controller;
  final FocusNode focusNode;
  final FocusNode nextFocusNode;
  final String amountErrorMessage;
  final ValueChanged<String> onChanged;
  final VoidCallback onEditingComplete;
  final VoidCallback? onMaxTap;

  /// 特殊链的自定义余额区（如 ALGO 最低余额、XRP 锁定余额）。
  final Widget? balance;

  /// 用于默认 `Balance: ...` 文案的「数值 + 单位」覆盖（如 BTC 的 satoshi 换算）。
  final String? balanceAmountText;
  final bool enabled;
  final bool readOnly;
  final bool locked;
  final TextInputAction? textInputAction;

  static String shortAddress(String addr) {
    if (addr.length <= 14) return addr;
    return '${addr.substring(0, 6)}…${addr.substring(addr.length - 4)}';
  }

  String _balanceAmount(BuildContext context) {
    if (balanceAmountText != null) return balanceAmountText!;
    final unit = coinModel.coin['unit'].toString().toUpperCase();
    return '${coinModel.balanceStringAll()} $unit';
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Container(
      margin: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: AppSpacing.space2),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    S.of(context).g_key_44,
                    style: AppTypography.body.copyWith(color: c.textPrimary),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                Flexible(
                  child:
                      balance ??
                      Text(
                        S
                            .of(context)
                            .g_ui_balance_value(_balanceAmount(context)),
                        style: AppTypography.footnote.copyWith(
                          color: c.textSubtitle,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.right,
                      ),
                ),
              ],
            ),
          ),
          AppTextField(
            variant: AppTextFieldVariant.standard,
            controller: controller,
            focusNode: focusNode,
            enabled: enabled,
            readOnly: readOnly,
            textInputAction: textInputAction,
            hint: '0.00',
            hintStyle: AppTypography.displayLg.copyWith(color: c.textTertiary),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: onChanged,
            onEditingComplete: () {
              onEditingComplete();
              FocusScope.of(context).requestFocus(nextFocusNode);
            },
            fontSize: AppTypography.displayLg.fontSize,
            textAlignVertical: TextAlignVertical.center,
            minHeight: 64.0,
            errorMessage: amountErrorMessage,
            actions: [
              if (onMaxTap != null || locked)
                SendFormActions.max(
                  context: context,
                  onTap: locked ? null : onMaxTap,
                  locked: locked,
                ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(top: AppSpacing.space2),
            child: Row(
              children: [
                Expanded(
                  child: buildUsdEquivalent(
                    context,
                    controller.text,
                    coinModel.coinPrice,
                    padding: EdgeInsets.zero,
                  ),
                ),
                if ((coinModel.address?.toString().trim() ?? '').isNotEmpty)
                  Text(
                    '${S.of(context).g_key_75} ${shortAddress(coinModel.address!.toString().trim())}',
                    style: AppTypography.captionSm.copyWith(
                      color: c.textTertiary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 全链转账页共用的错误提示条；[onRetry] 非空时附带「Retry」按钮，
/// 让用户在加载/报价失败后无需退出页面即可重新拉取数据。
class SendErrorWidget extends StatelessWidget {
  const SendErrorWidget({super.key, required this.message, this.onRetry});

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    if (message.isEmpty) return const SizedBox.shrink();
    final c = AppColorTokens.of(context);
    return Container(
      margin: EdgeInsets.only(
        top: AppSpacing.space4,
        left: AppSpacing.space8,
        right: AppSpacing.space8,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space8,
      ),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: AppRadius.brMd,
        color: c.dangerBg,
      ),
      // Red body text on the red tint measured about 2.6:1; the icon carries
      // the error state and the message uses the primary label color.
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: AppTypography.body.fontSize,
            color: c.danger,
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              message,
              style: AppTypography.body.copyWith(color: c.textPrimary),
            ),
          ),
          if (onRetry != null) ...[
            SizedBox(width: AppSpacing.space4),
            AppTapArea(
              onTap: onRetry,
              tooltip: S.of(context).g_key_retry,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.space2),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.refresh, size: 18.0, color: c.brand),
                    SizedBox(width: AppSpacing.space2),
                    Text(
                      S.of(context).g_key_retry,
                      style: AppTypography.bodySm.copyWith(color: c.brand),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
