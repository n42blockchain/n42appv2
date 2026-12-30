import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

/// Form field shared by the add/edit bookmark pages.
///
/// 只承载书签表单的标签与错误文案，输入本体委托 `AppTextField`。
class BrowserCollectionFormField extends StatelessWidget {
  const BrowserCollectionFormField({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    required this.focusNode,
    required this.nextFocusNode,
    required this.errorMessage,
    this.maxLines = 1,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;
  final FocusNode focusNode;
  final FocusNode nextFocusNode;
  final String errorMessage;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    final singleLine = maxLines == 1;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTypography.body.copyWith(color: tokens.textSubtitle),
          ),
          SizedBox(height: AppSpacing.space4),
          AppTextField(
            variant: AppTextFieldVariant.standard,
            controller: controller,
            focusNode: focusNode,
            hint: hintText,
            maxLines: maxLines,
            textInputAction: TextInputAction.next,
            keyboardType: TextInputType.text,
            style: AppTypography.body.copyWith(color: tokens.textPrimary),
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space4,
              vertical: AppSpacing.space4,
            ),
            minHeight: singleLine ? 48.0 : 120.0,
            borderRadius: AppRadius.brMd,
            bgColor: tokens.bgSurface,
            borderColor: tokens.brandSubtle,
            onSubmitted: (_) {
              FocusScope.of(context).requestFocus(nextFocusNode);
            },
          ),
          if (errorMessage.isNotEmpty) ...[
            SizedBox(height: AppSpacing.space2),
            Text(
              errorMessage,
              style: AppTypography.caption.copyWith(color: tokens.danger),
            ),
          ],
        ],
      ),
    );
  }
}
