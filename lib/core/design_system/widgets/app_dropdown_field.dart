import 'package:flutter/material.dart';

import '../app_color_tokens.dart';
import '../app_radius.dart';
import '../app_spacing.dart';
import '../app_typography.dart';
import 'app_text_field.dart';

/// 与 [AppTextField] `standard` 变体共用描边 / 填充 / 圆角规范的下拉选择框。
///
/// 封装 `DropdownButtonFormField` 的装饰，避免各业务页手写 `InputDecoration`
/// 造成输入框样式漂移；底层仍是 `DropdownButtonFormField`，不影响表单校验与测试查找。
class AppDropdownField<T> extends StatelessWidget {
  const AppDropdownField({
    super.key,
    this.initialValue,
    required this.items,
    this.onChanged,
    this.onSaved,
    this.validator,
    this.autovalidateMode,
    this.label,
    this.hint,
    this.errorText,
    this.isDense = false,
    this.borderRadius,
    this.contentPadding,
    this.minHeight = 44,
  });

  final T? initialValue;
  final List<DropdownMenuItem<T>>? items;
  final ValueChanged<T?>? onChanged;
  final FormFieldSetter<T>? onSaved;
  final String? Function(T?)? validator;
  final AutovalidateMode? autovalidateMode;
  final String? label;
  final String? hint;
  final String? errorText;
  final bool isDense;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final double minHeight;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final radius = borderRadius ?? AppRadius.brMd;

    OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(color: color),
    );

    return DropdownButtonFormField<T>(
      initialValue: initialValue,
      items: items,
      onChanged: onChanged,
      onSaved: onSaved,
      validator: validator,
      autovalidateMode: autovalidateMode,
      isDense: isDense,
      style: AppTypography.body.copyWith(color: c.textPrimary),
      iconEnabledColor: c.textSecondary,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        errorText: errorText,
        hintStyle: AppTypography.body.copyWith(color: c.textTertiary),
        labelStyle: AppTypography.body.copyWith(color: c.textSecondary),
        contentPadding:
            contentPadding ??
            EdgeInsets.symmetric(
              horizontal: AppSpacing.space6,
              vertical: AppSpacing.space6,
            ),
        constraints: BoxConstraints(minHeight: minHeight),
        filled: true,
        fillColor: c.bgSurface,
        border: border(c.border),
        enabledBorder: border(c.border),
        focusedBorder: border(c.brand),
        errorBorder: border(c.danger),
        focusedErrorBorder: border(c.danger),
      ),
    );
  }
}
