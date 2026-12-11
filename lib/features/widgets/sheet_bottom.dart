import 'package:n42_wallet/core/utils/responsive_utils.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// 应用通用的底部弹框体
/// title 不传 没有标题
/// child 根据需求自定义实现
///
/// iPad / 宽屏上自动限制最大宽度，避免全宽拉伸。
void sheetBottom(
  BuildContext context,
  String title,
  Widget child, {
  bool enableDrag = true,
  bool isDismissible = true,
}) {
  final isWide = ResponsiveUtils.isTablet(context);

  showModalBottomSheet(
    context: context,
    // 让弹层背景（含圆角/阴影）整体避让系统左右/顶部安全区。
    // iPhone 灵动岛/横屏状态栏位于右侧时，仅靠 builder 内 SafeArea 只能
    // 缩进内容，背景 Material 仍会铺满宽度盖住状态栏。
    useSafeArea: true,
    isDismissible: isDismissible,
    // The sheet's own Material paints the background (theme shape: 20-point
    // top corners). A transparent sheet with a decorated child hid every
    // InkWell/ListTile splash under the fill and left the theme's drag handle
    // floating on the scrim above the visible panel.
    backgroundColor: AppColorTokens.of(context).bgBase,
    isScrollControlled: true,
    enableDrag: enableDrag,
    constraints: isWide ? const BoxConstraints(maxWidth: 500) : null,
    builder: (context) {
      return _NFTSheet(title: title, child: child);
    },
  );
}

/// 带标题的下方弹出控件
/// [child]无内置的margin、padding，需自行设置
class _NFTSheet extends StatelessWidget {
  final String? title;
  final Widget child;

  const _NFTSheet({this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          title == null || title!.isEmpty
              ? const SizedBox()
              : Stack(
                  alignment: Alignment.centerRight,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.space8,
                        vertical: AppSpacing.space8,
                      ),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            width: ScreenUtil().setWidth(1.0),
                            color: AppThemeUtils.getColorByKey(
                              context,
                              AppThemeKeys.itemBorderColor.name,
                            ),
                          ),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          title ?? '',
                          style: AppTypography.headline.copyWith(
                            color: AppColorTokens.of(context).textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ],
                ),
          Flexible(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.space8,
                vertical: AppSpacing.space8,
              ),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}
