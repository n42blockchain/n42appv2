import 'package:flutter/material.dart';

import '../app_color_tokens.dart';
import '../app_radius.dart';
import '../app_spacing.dart';
import '../app_touch.dart';
import '../app_typography.dart';

/// V3 筛选标签：无描边胶囊，用填充色区分选中态。
///
/// 属按钮线（非 `AppBadge`，见 `docs/DESIGN_SYSTEM.md` §2.1 / §2.7）：
/// - 未选中：`disabledBg` 中性浅底 + `textSecondary` 文字；
/// - 选中：`brandFill` 实心底 + `onBrandFill` 白字（对比度安全）。
///
/// 不采用 Material `ChoiceChip` 的默认描边与勾选图标，避免脱离设计系统。
/// 最小高度 44pt、最小宽度 72pt；宽度按文字收缩（在 [Wrap] 中不会撑满整行），
/// 左右内距 `space8`；跟随系统字号放大，圆角与间距全部走令牌。
class AppFilterChip extends StatelessWidget {
  /// 短标签（如「All」）的最小宽度，避免看起来过于单薄。
  static const double minChipWidth = 72;

  const AppFilterChip({
    super.key,
    required this.label,
    required this.selected,
    this.onSelected,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool>? onSelected;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final background = selected ? c.brandFill : c.disabledBg;
    final foreground = selected ? c.onBrandFill : c.textSecondary;

    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onSelected == null ? null : () => onSelected!(!selected),
          borderRadius: AppRadius.brPill,
          child: Ink(
            decoration: BoxDecoration(
              color: background,
              borderRadius: AppRadius.brPill,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: minChipWidth,
                minHeight: AppTouch.target,
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      label,
                      textAlign: TextAlign.center,
                      style: AppTypography.subheadline.copyWith(
                        color: foreground,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
