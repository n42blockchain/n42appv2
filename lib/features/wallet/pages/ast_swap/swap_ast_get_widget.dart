import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 兑换页"您获得"区域，包含输入框和 N 代币余额显示。
class SwapAstGetWidget extends StatelessWidget {
  final TextEditingController getController;
  final FocusNode getNode;
  final FocusNode payNode;
  final CoinModel? getCoinModel;
  final Load getLoad;
  final void Function(String value) onGetChanged;
  final void Function() onGetEditingComplete;

  /// Render only the inner content so this section can share a card with the
  /// pay section. The outer card chrome is skipped.
  final bool embedded;

  const SwapAstGetWidget({
    super.key,
    required this.getController,
    required this.getNode,
    required this.payNode,
    required this.getCoinModel,
    required this.getLoad,
    required this.onGetChanged,
    required this.onGetEditingComplete,
    this.embedded = false,
  });

  @override
  Widget build(BuildContext context) {
    final su = ScreenUtil();
    final textColor = AppColorTokens.of(context).textItem;

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).g_swap_key_4,
          style: AppTypography.body.copyWith(color: textColor),
        ),
        SizedBox(
          height: su.setWidth(100),
          width: double.infinity,
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  style: AppTypography.displayLg.copyWith(color: textColor),
                  controller: getController,
                  focusNode: getNode,
                  textInputAction: TextInputAction.next,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    hintText: S.of(context).g_key_44,
                    hintStyle: AppTypography.displayLg.copyWith(
                      color: AppThemeUtils.getColorByKey(
                        context,
                        AppThemeKeys.textFieldHintColor.name,
                      ),
                    ),
                    // Clear every state: the global theme installs underline
                    // borders that otherwise leak into these borderless fields.
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    focusedErrorBorder: InputBorder.none,
                    isCollapsed: true,
                    contentPadding: EdgeInsets.symmetric(
                      vertical: AppSpacing.space2,
                    ),
                  ),
                  maxLines: 1,
                  onChanged: onGetChanged,
                  onEditingComplete: () {
                    FocusScope.of(context).requestFocus(payNode);
                    onGetEditingComplete();
                  },
                ),
              ),
              _buildTokenBadge(context, su, textColor),
            ],
          ),
        ),
        _buildBalanceRow(context, su, textColor),
      ],
    );

    if (embedded) return content;

    return Container(
      margin: EdgeInsets.only(
        top: AppSpacing.space4,
        bottom: AppSpacing.space8,
        left: AppSpacing.space8,
        right: AppSpacing.space8,
      ),
      padding: EdgeInsets.all(AppSpacing.space8),
      decoration: BoxDecoration(
        color: AppThemeUtils.getColorByKey(
          context,
          AppThemeKeys.itemBgColor5.name,
        ),
        borderRadius: AppRadius.brSm,
      ),
      child: content,
    );
  }

  Widget _buildTokenBadge(
    BuildContext context,
    ScreenUtil su,
    Color textColor,
  ) {
    final tokens = AppColorTokens.of(context);
    // No chevron: the target token is fixed, so a ">" would promise a
    // selector that does not exist.
    return Container(
      constraints: BoxConstraints(minHeight: AppTouch.target),
      margin: EdgeInsets.only(left: AppSpacing.space4),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space4,
        vertical: AppSpacing.space2,
      ),
      decoration: BoxDecoration(
        color: tokens.bgElevated,
        borderRadius: AppRadius.brPill,
        border: Border.all(color: tokens.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipOval(
            child: SizedBox(
              width: su.setWidth(48),
              height: su.setWidth(48),
              child: Image.asset('assets/img/ast.png'),
            ),
          ),
          SizedBox(width: AppSpacing.space2),
          Text(
            CoinType.N.name,
            style: AppTypography.body.copyWith(
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceRow(
    BuildContext context,
    ScreenUtil su,
    Color textColor,
  ) {
    return Row(
      children: [
        Flexible(
          child: Text(
            "${S.of(context).g_key_29}: ${getCoinModel?.balanceDoubleAll()} ${CoinType.N.name}",
            overflow: TextOverflow.ellipsis,
            style: AppTypography.bodySm.copyWith(color: textColor),
          ),
        ),
        if (getLoad == Load.loading)
          SizedBox(
            width: su.setWidth(26),
            height: su.setWidth(26),
            child: const CircularProgressIndicator(),
          ),
      ],
    );
  }
}
