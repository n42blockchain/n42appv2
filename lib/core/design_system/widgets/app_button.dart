import 'package:flutter/material.dart';

import '../app_color_tokens.dart';
import '../app_radius.dart';
import '../app_spacing.dart';
import '../app_typography.dart';

/// 按钮类别。见 `docs/DESIGN_SYSTEM.md` §2.1。
enum AppButtonVariant {
  /// 品牌填充（主操作）。
  primary,

  /// 描边（次操作）。
  secondary,

  /// 无底（弱操作）。
  text,

  /// 危险填充（删除 / 不可逆）。
  danger,

  /// 警示填充（需谨慎确认：approve / unstake 等）。
  warning,
}

/// 统一按钮：三类 + 危险态，内置按压 / loading / 禁用态、统一圆角与高度。
///
/// 替代散落的 `button_widget.dart` styleN 与裸 `FilledButton/OutlinedButton`。
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.loading = false,
    this.icon,
    this.expand = true,
    this.child,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;

  /// loading 时按钮禁用并显示 spinner。
  final bool loading;
  final IconData? icon;

  /// 是否占满宽度（默认 true）。
  final bool expand;

  /// 自定义内容（如 spinner + 文字、图标 + 状态）。提供时优先于 [label] /
  /// [loading] 生成的默认内容，按钮外观仍由 [variant] 统一。
  /// 用于替代各模块里带自定义 child 的裸 ElevatedButton。
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final disabled = loading || onPressed == null;
    final onTap = disabled ? null : onPressed;

    final shape = RoundedRectangleBorder(borderRadius: AppRadius.brLg);
    final minSize = Size(expand ? double.infinity : 44, 44);

    final Widget child =
        this.child ??
        (loading
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : _label());

    final button = switch (variant) {
      AppButtonVariant.primary => FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          shape: shape,
          minimumSize: minSize,
          textStyle: AppTypography.headline,
        ),
        child: child,
      ),
      AppButtonVariant.danger => FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          shape: shape,
          minimumSize: minSize,
          textStyle: AppTypography.headline,
          backgroundColor: c.dangerFill,
          foregroundColor: Colors.white,
        ),
        child: child,
      ),
      AppButtonVariant.warning => FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          shape: shape,
          minimumSize: minSize,
          textStyle: AppTypography.headline,
          backgroundColor: c.warning,
          foregroundColor: c.onWarningFill,
        ),
        child: child,
      ),
      AppButtonVariant.secondary => OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          shape: shape,
          minimumSize: minSize,
          textStyle: AppTypography.headline,
          // 描边与文字均跟随用户可切换的主题强调色；文字用同色系对比度
          // 达标色（与 textButtonTheme 一致），避免浅色强调色在白底上发虚。
          side: BorderSide(color: c.brand),
          foregroundColor: c.brandOnTintAt(0),
        ),
        child: child,
      ),
      AppButtonVariant.text => TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          shape: shape,
          minimumSize: minSize,
          textStyle: AppTypography.headline,
        ),
        child: child,
      ),
    };

    final result = expand
        ? SizedBox(width: double.infinity, child: button)
        : button;
    return loading
        ? Semantics(label: label, liveRegion: true, child: result)
        : result;
  }

  Widget _label() {
    if (icon == null) return Text(label);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18),
        SizedBox(width: AppSpacing.space2),
        Flexible(child: Text(label, textAlign: TextAlign.center)),
      ],
    );
  }
}
