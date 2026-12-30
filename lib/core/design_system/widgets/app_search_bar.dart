import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/generated/l10n.dart';

import '../app_color_tokens.dart';
import '../app_radius.dart';
import '../app_typography.dart';
import 'app_tap_area.dart';
import 'app_text_field.dart';

/// 全 app 唯一搜索条：统一左侧放大镜与右侧清除 / 关闭叉号。
///
/// 视觉约定（[AppColorTokens.brand]，随主题与用户自定义强调色变化）：
/// - 左侧 `Icons.search_rounded`，18pt，[AppColorTokens.brand]；
/// - 右侧常显 `Icons.close_rounded`，18pt，[AppColorTokens.brand]；
///   有输入时清空文本，无输入时收起键盘，传入 [onClose] 时改为关闭搜索。
///
/// 交互扩展：
/// - [onSearch]：点击左侧放大镜执行搜索（替代散落在右侧的搜索按钮）；
/// - [onClear]：清空文本后的附加回调（如重新过滤列表）；
/// - [trailing]：右侧附加插槽（如 ENS 的 `.eth` 徽章）。
class AppSearchBar extends StatelessWidget {
  const AppSearchBar({
    super.key,
    required this.controller,
    this.focusNode,
    this.hint,
    this.hintStyle,
    this.style,
    this.onChanged,
    this.onSubmitted,
    this.onEditingComplete,
    this.onSearch,
    this.onClear,
    this.onClose,
    this.trailing,
    this.keyboardType,
    this.textInputAction = TextInputAction.search,
    this.inputFormatters,
    this.contentPadding,
    this.borderRadius,
    this.bgColor,
    this.minHeight,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final FocusNode? focusNode;
  final String? hint;
  final TextStyle? hintStyle;
  final TextStyle? style;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onEditingComplete;

  /// 点击放大镜触发搜索；为空时放大镜仅作装饰。
  final VoidCallback? onSearch;

  /// 清空文本后的附加回调（默认已经清空 [controller] 并回调 [onChanged]('')）。
  final VoidCallback? onClear;

  /// 传入后右侧叉号语义变为「关闭搜索条」，始终执行此回调。
  final VoidCallback? onClose;

  /// 右侧附加内容，位于叉号之后（例如 `.eth` 徽章）。
  final Widget? trailing;

  final TextInputType? keyboardType;
  final TextInputAction textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final EdgeInsets? contentPadding;
  final BorderRadius? borderRadius;
  final Color? bgColor;
  final double? minHeight;
  final bool enabled;
  final bool readOnly;
  final bool autofocus;
  final int maxLines;

  static const double _iconSize = 18.0;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final icon = Icon(Icons.search_rounded, color: c.brand, size: _iconSize);

    final Widget prefix = onSearch == null
        ? icon
        : AppTapArea(
            onTap: onSearch,
            tooltip: S.of(context).search,
            customBorder: const CircleBorder(),
            child: icon,
          );

    final VoidCallback onClearTap;
    final String clearTooltip;
    if (onClose != null) {
      onClearTap = onClose!;
      clearTooltip = S.of(context).g_key_79;
    } else {
      onClearTap = () {
        if (controller.text.isNotEmpty) {
          controller.clear();
          onChanged?.call('');
          onClear?.call();
        } else {
          FocusScope.of(context).unfocus();
        }
      };
      clearTooltip = S.of(context).g_a11y_clear_search;
    }

    return AppTextField(
      variant: AppTextFieldVariant.standard,
      controller: controller,
      focusNode: focusNode,
      hint: hint,
      hintStyle:
          hintStyle ?? AppTypography.body.copyWith(color: c.textTertiary),
      style: style,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onEditingComplete: onEditingComplete,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      inputFormatters: inputFormatters,
      contentPadding: contentPadding,
      borderRadius: borderRadius ?? AppRadius.brMd,
      bgColor: bgColor ?? c.bgSurface,
      minHeight: minHeight ?? 44,
      enabled: enabled,
      readOnly: readOnly,
      autofocus: autofocus,
      maxLines: maxLines,
      prefix: prefix,
      suffix: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppTapArea(
            onTap: onClearTap,
            tooltip: clearTooltip,
            customBorder: const CircleBorder(),
            child: Icon(Icons.close_rounded, color: c.brand, size: _iconSize),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
