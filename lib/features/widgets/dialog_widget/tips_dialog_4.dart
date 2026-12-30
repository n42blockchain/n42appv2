import 'package:n42_wallet/shared/widgets/tips_dialog_3.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import 'package:n42_wallet/generated/l10n.dart';

///密码输入确认
Future<bool?> tipsDialog4(
  BuildContext context,
  String? title, {
  TextEditingController? controller,
  String? hintText,
  bool awaitDismissal = false,
}) async {
  return await tipsDialog3(
    context,
    Container(
      decoration: BoxDecoration(
        borderRadius: AppRadius.brMd,
        color: AppColorTokens.of(context).bgSurface,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.all(AppSpacing.space8),
                    child: Text(
                      title ?? S.of(context).g_key_21,
                      style: AppTypography.body.copyWith(
                        color: AppColorTokens.of(context).textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  Container(
                    height: 60.0,
                    decoration: BoxDecoration(
                      color: AppColorTokens.of(context).bgSurface,
                      borderRadius: AppRadius.brMd,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.space4,
                    ),
                    margin: EdgeInsets.only(
                      left: AppSpacing.space8,
                      right: AppSpacing.space8,
                      top: 10.0,
                      bottom: AppSpacing.space12,
                    ),
                    child: AppTextField(
                      variant: AppTextFieldVariant.password,
                      obscure: true,
                      passwordToggle: true,
                      hint: hintText ?? S.of(context).g_key_21,
                      controller: controller,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Divider(height: 0.5, indent: 0, endIndent: 0),
          // Transparent Material above the card fill so the buttons' ink is
          // visible (it was painted under the opaque Container before).
          Material(
            type: MaterialType.transparency,
            child: SizedBox(
              height: AppTouch.scaled(80),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context).pop(false);
                      },
                      child: Center(
                        child: Text(
                          S.of(context).g_key_79,
                          style: AppTypography.body.copyWith(
                            color: AppColorTokens.of(context).textSubtitle,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    color: AppColorTokens.of(context).brandSubtle,
                    width: 1,
                  ),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context).pop(true);
                      },
                      child: Container(
                        color: Colors.transparent,
                        child: Center(
                          child: Text(
                            S.of(context).g_key_78,
                            style: AppTypography.headline.copyWith(
                              // color: AppColorTokens.resolve(context, AppThemeKeys.mainTextColor),
                              color: AppColorTokens.of(context).brandOnTint,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
    awaitDismissal: awaitDismissal,
  );
}
