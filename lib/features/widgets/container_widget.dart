import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget containerStyle1(
  BuildContext context, {
  double? height,
  double? width,
  EdgeInsetsGeometry? margin,
  EdgeInsetsGeometry? padding,
  AlignmentGeometry? alignment,
  Border? border,
  Widget? child,
  Color? bgColor,
  GestureTapCallback? onTap,
}) {
  // The ink is drawn on a transparent Material above the card fill (it was
  // painted under the opaque fill before, so presses were invisible).
  return Container(
    height: height,
    width: width,
    margin: margin,
    decoration: BoxDecoration(
      color: bgColor ?? AppColorTokens.of(context).bgSurface,
      borderRadius: AppRadius.brMd,
      boxShadow: [
        BoxShadow(
          color: AppColorTokens.shadow.withAlpha(
            (0.05 * 255).round(),
          ), // 阴影色，取自统一设计令牌
          offset: Offset(0, 1), //阴影位置,从什么位置开始
          blurRadius: ScreenUtil().setWidth(4.0), // 阴影模糊层度
          spreadRadius: 0,
        ),
      ],
      border: border,
    ),
    child: Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.brMd,
        child: Container(padding: padding, alignment: alignment, child: child),
      ),
    ),
  );
}
