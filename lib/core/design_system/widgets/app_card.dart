import 'package:flutter/material.dart';

import '../app_color_tokens.dart';
import '../app_radius.dart';
import '../app_spacing.dart';

/// Shared card: `bgSurface`, `radiusXl` and the standard inset.
///
/// V4 (`docs/UI_V4_PLAN.md` §3): cards separate from the page by surface tone,
/// never by a shadow; dark mode adds a 1px border where the tones are close.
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

  /// Forces the border on or off. By default dark mode has one and light mode
  /// does not.
  final bool? bordered;

  /// False marks a card that sits on another surface of the same tone, which
  /// needs a border in both themes.
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final showBorder = bordered ?? (isDark || !elevated);
    final inner = Padding(
      padding: padding ?? AppSpacing.cardInset,
      child: child,
    );

    BoxDecoration decoration() => BoxDecoration(
      color: c.bgSurface,
      borderRadius: AppRadius.brXl,
      border: showBorder ? Border.all(color: c.border) : null,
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
