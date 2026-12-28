import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

/// Resolves border and text colors based on error state and focus.
({Color borderColor, Color textColor}) _resolveColors(
  BuildContext context, {
  required String errorMessage,
  required Color? borderColorOverride,
  required FocusNode? focusNode,
}) {
  if (errorMessage != "") {
    final errorColor = AppColorTokens.of(context).danger;
    return (borderColor: errorColor, textColor: errorColor);
  }

  final defaultBorder =
      borderColorOverride ??
      AppColorTokens.resolve(context, AppThemeKeys.itemBorderColor.name);
  final textColor = AppColorTokens.of(context).textItem;

  if (focusNode != null && focusNode.hasFocus) {
    final focusBorder = borderColorOverride ?? AppColorTokens.of(context).brand;
    return (borderColor: focusBorder, textColor: textColor);
  }

  return (borderColor: defaultBorder, textColor: textColor);
}

/// Danger red shifted to 4.5:1 on the page and card backgrounds, for the
/// small error copy under a field.
Color _dangerText(BuildContext context) {
  final colors = AppColorTokens.of(context);
  return AppContrast.ensure(colors.danger, [
    colors.bgBase,
    colors.bgSurface,
  ], darken: Theme.of(context).brightness != Brightness.dark);
}

/// Builds the common message widget shown below a text field.
Widget? _buildMessageWidget(
  BuildContext context, {
  required String message,
  required String errorMessage,
  required EdgeInsetsGeometry? messageMargin,
}) {
  if (errorMessage != "") {
    return Container(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      margin: messageMargin,
      width: double.infinity,
      child: Text(
        errorMessage,
        style: AppTypography.body.copyWith(color: _dangerText(context)),
      ),
    );
  }
  if (message != "") {
    return Container(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      margin: messageMargin,
      width: double.infinity,
      child: Text(
        message,
        style: AppTypography.body.copyWith(
          color: AppColorTokens.of(context).brandOnTint,
        ),
      ),
    );
  }
  return null;
}

/// Builds the common InputDecoration used by both text field styles.
InputDecoration _buildInputDecoration({
  required EdgeInsets? contentPadding,
  required String hintText,
  required TextStyle? hintStyle,
  required Widget? suffix,
}) {
  return InputDecoration(
    contentPadding:
        contentPadding ?? EdgeInsets.symmetric(vertical: AppSpacing.space4),
    isCollapsed: true,
    hintText: hintText,
    hintStyle: hintStyle,
    border: InputBorder.none,
    enabledBorder: InputBorder.none,
    focusedBorder: InputBorder.none,
    suffix: suffix,
  );
}

/// Leading/trailing action inside a decorated field (MAX, address book,
/// visibility toggles).
///
/// The field paints its own filled background, so a bare [InkWell] would
/// splash on the Material below it and the press would stay invisible. A
/// transparent [Material] gives the ink a surface above the fill, and the
/// hit area grows to the 44-point minimum around the unchanged visual.
/// Decorative slots without [onTap] render as before.
class _FieldAction extends StatelessWidget {
  const _FieldAction({required this.onTap, required this.child});

  final VoidCallback? onTap;
  final Widget child;

  static const double _minTarget = 44;

  @override
  Widget build(BuildContext context) {
    if (onTap == null) return child;
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.brPill,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minWidth: _minTarget,
            minHeight: _minTarget,
          ),
          child: Center(widthFactor: 1, heightFactor: 1, child: child),
        ),
      ),
    );
  }
}

Widget textFieldStyle2(
  BuildContext context, {
  ValueChanged<String>? onChanged,
  VoidCallback? onEditingComplete,
  ValueChanged<String>? onSubmitted,
  TextEditingController? controller,
  FocusNode? focusNode,
  bool enabled = true,
  bool readOnly = false,
  String hintText = "",
  Widget? suffix,
  EdgeInsets? contentPadding,
  TextStyle? style,
  TextStyle? hintStyle,
  TextInputAction? textInputAction,
  TextInputType? keyboardType,
  double? height,
  EdgeInsets? padding,
  BorderRadius? borderRadius,
  Color? bgColor,
  BoxShadow? boxShadow,
  double? fontSize,
  int? maxLines,
  String message = "",
  String errorMessage = "",
  EdgeInsetsGeometry? messageMargin,
  double borderWidth = 0,
  Color? borderColor,
  Widget? rightWidget1,
  VoidCallback? rightOnTap1,
  Widget? rightWidget2,
  VoidCallback? rightOnTap2,
  Widget? rightWidget3,
  VoidCallback? rightOnTap3,
  Widget? leftWidget,
  VoidCallback? leftOnTap,
}) {
  final colors = _resolveColors(
    context,
    errorMessage: errorMessage,
    borderColorOverride: borderColor,
    focusNode: focusNode,
  );
  const defaultHeight = 44.0;

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        padding: padding ?? EdgeInsets.symmetric(horizontal: AppSpacing.space8),
        decoration: BoxDecoration(
          borderRadius: borderRadius ?? AppRadius.brMd,
          color:
              bgColor ??
              AppColorTokens.resolve(context, AppThemeKeys.itemBgColor2.name),
          boxShadow: [
            boxShadow ??
                BoxShadow(
                  color: AppColorTokens.shadow.withAlpha((0.05 * 255).round()),
                  offset: Offset(0, 1),
                  blurRadius: 2.0,
                  spreadRadius: 0,
                ),
          ],
          border: borderWidth == 0
              ? null
              : Border.all(width: borderWidth, color: colors.borderColor),
        ),
        constraints: BoxConstraints(
          minHeight: (height ?? defaultHeight).clamp(44.0, double.infinity),
        ),
        alignment: Alignment.center,
        child: Row(
          children: [
            if (leftWidget != null)
              _FieldAction(onTap: leftOnTap, child: leftWidget),
            Expanded(
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                enabled: enabled,
                readOnly: readOnly,
                style:
                    style ??
                    AppTypography.body.copyWith(
                      color: colors.textColor,
                      fontSize: fontSize,
                    ),
                textInputAction: textInputAction ?? TextInputAction.next,
                keyboardType: keyboardType ?? TextInputType.text,
                decoration: _buildInputDecoration(
                  contentPadding:
                      contentPadding ??
                      EdgeInsets.symmetric(
                        vertical: (maxLines ?? 1) == 1
                            ? AppSpacing.space4
                            : AppSpacing.space2,
                      ),
                  hintText: hintText,
                  hintStyle: hintStyle,
                  suffix: suffix,
                ),
                // isCollapsed + InputBorder.none 让 InputDecorator 默认顶对齐；
                // 单行框需显式垂直居中，才能与左侧图标及容器居中对齐。
                textAlignVertical: (maxLines ?? 1) == 1
                    ? TextAlignVertical.center
                    : TextAlignVertical.top,
                maxLines: maxLines ?? 1,
                onEditingComplete: onEditingComplete,
                onChanged: onChanged,
                onSubmitted: onSubmitted,
              ),
            ),
            if (rightWidget3 != null)
              _FieldAction(onTap: rightOnTap3, child: rightWidget3),
            if (rightWidget1 != null)
              _FieldAction(onTap: rightOnTap1, child: rightWidget1),
            if (rightWidget2 != null)
              _FieldAction(onTap: rightOnTap2, child: rightWidget2),
          ],
        ),
      ),
      ?_buildMessageWidget(
        context,
        message: message,
        errorMessage: errorMessage,
        messageMargin: messageMargin,
      ),
    ],
  );
}

Widget textFieldStyle3(
  BuildContext context, {
  ValueChanged<String>? onChanged,
  VoidCallback? onEditingComplete,
  ValueChanged<String>? onSubmitted,
  TextEditingController? controller,
  FocusNode? focusNode,
  bool enabled = true,
  String hintText = "",
  Widget? suffix,
  EdgeInsets? contentPadding,
  TextStyle? style,
  TextStyle? hintStyle,
  TextInputAction? textInputAction,
  TextInputType? keyboardType,
  double? height,
  EdgeInsets? padding,
  BorderRadius? borderRadius,
  Color? bgColor,
  double? fontSize,
  int? maxLines,
  int? maxLengths,
  String message = "",
  String errorMessage = "",
  EdgeInsetsGeometry? messageMargin,
  double borderWidth = 0,
  Color? borderColor,
  bool obscure = false,
  Widget? rightWidget1,
  VoidCallback? rightOnTap1,
  Widget? rightWidget2,
  VoidCallback? rightOnTap2,
  Widget? leftWidget,
  VoidCallback? leftOnTap,
}) {
  final colors = _resolveColors(
    context,
    errorMessage: errorMessage,
    borderColorOverride: borderColor,
    focusNode: focusNode,
  );
  const defaultHeight = 44.0;

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        padding: padding ?? EdgeInsets.symmetric(horizontal: AppSpacing.space8),
        decoration: BoxDecoration(
          borderRadius: borderRadius ?? AppRadius.brMd,
          color:
              bgColor ??
              AppColorTokens.resolve(context, AppThemeKeys.itemBgColor2.name),
          border: borderWidth == 0
              ? null
              : Border.all(width: borderWidth, color: colors.borderColor),
        ),
        constraints: BoxConstraints(
          minHeight: (height ?? defaultHeight).clamp(44.0, double.infinity),
        ),
        alignment: Alignment.center,
        child: Row(
          children: [
            if (leftWidget != null)
              _FieldAction(onTap: leftOnTap, child: leftWidget),
            Expanded(
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                enabled: enabled,
                style:
                    style ??
                    AppTypography.body.copyWith(
                      color: colors.textColor,
                      fontSize: fontSize,
                    ),
                textInputAction: textInputAction ?? TextInputAction.next,
                keyboardType: keyboardType ?? TextInputType.text,
                obscureText: obscure,
                decoration: _buildInputDecoration(
                  contentPadding:
                      contentPadding ??
                      EdgeInsets.symmetric(
                        vertical: (maxLines ?? 1) == 1
                            ? AppSpacing.space4
                            : AppSpacing.space2,
                      ),
                  hintText: hintText,
                  hintStyle: hintStyle,
                  suffix: suffix,
                ),
                textAlignVertical: (maxLines ?? 1) == 1
                    ? TextAlignVertical.center
                    : TextAlignVertical.top,
                maxLines: maxLines ?? 1,
                maxLength: maxLengths,
                onEditingComplete: onEditingComplete,
                onChanged: onChanged,
                onSubmitted: onSubmitted,
              ),
            ),
            if (rightWidget1 != null)
              _FieldAction(onTap: rightOnTap1, child: rightWidget1),
            if (rightWidget2 != null)
              _FieldAction(onTap: rightOnTap2, child: rightWidget2),
          ],
        ),
      ),
      // Style3 uses a Row with icon for error messages
      if (message != "" && errorMessage == "")
        _buildMessageWidget(
          context,
          message: message,
          errorMessage: "",
          messageMargin: messageMargin,
        )!,
      if (errorMessage != "")
        Container(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
          margin: messageMargin,
          width: double.infinity,
          child: Row(
            children: [
              Image.asset(
                "assets/img/details.png",
                width: AppSpacing.space8,
                height: AppSpacing.space8,
                color: AppColorTokens.of(context).danger,
              ),
              SizedBox(width: 5),
              Expanded(
                child: Text(
                  errorMessage,
                  style: AppTypography.body.copyWith(
                    color: _dangerText(context),
                  ),
                ),
              ),
            ],
          ),
        ),
    ],
  );
}
