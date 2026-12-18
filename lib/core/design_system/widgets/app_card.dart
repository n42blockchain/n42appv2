import 'package:flutter/material.dart';

import '../app_color_tokens.dart';
import '../app_radius.dart';
import '../app_spacing.dart';

/// 统一卡片：`bgSurface` + `radiusXl` + 标准内距 + `elevCard` 分层。
///
/// 遵循 `docs/DESIGN_SYSTEM.md` §1.6：亮色用 `y2/blur8/black8%` 阴影、
/// 无边框；深色少用阴影，靠 1px 边框分层（即 elevCard 的暗色档）。
/// 替代各 feature 自造的 card 容器（见 §2.2）。可点时传 [onTap]，自带按压态。
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.bordered,
    this.elevated = true,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  /// 是否描边。默认交给 [elevated] 按主题决定：亮色不描边、深色描边。
  /// 传 true/false 可强制覆盖。
  final bool? bordered;

  /// 是否按 elevCard 规范呈现立体感（默认 true）。
  /// 亮色：去边框 + `y2/blur8/black8%` 阴影；深色：1px 边框、无阴影。
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final showBorder = bordered ?? (isDark || !elevated);
    final showShadow = elevated && !isDark && bordered != true;
    final inner = Padding(
      padding: padding ?? AppSpacing.cardInset,
      child: child,
    );

    BoxDecoration decoration() => BoxDecoration(
      color: c.bgSurface,
      borderRadius: AppRadius.brXl,
      border: showBorder ? Border.all(color: c.border) : null,
      boxShadow: showShadow
          ? [
              BoxShadow(
                color: AppColorTokens.shadow.withValues(alpha: 0.08),
                offset: const Offset(0, 2),
                blurRadius: 8,
              ),
            ]
          : null,
    );

    if (onTap == null) {
      return DecoratedBox(decoration: decoration(), child: inner);
    }
    return Material(
      color: c.bgSurface,
      borderRadius: AppRadius.brXl,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Ink(decoration: decoration(), child: inner),
      ),
    );
  }
}
