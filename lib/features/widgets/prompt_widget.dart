import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

Widget successViewV1(String title) {
  return Container(
    padding: EdgeInsets.symmetric(
      horizontal: AppSpacing.space6,
      vertical: AppSpacing.space12,
    ),
    decoration: BoxDecoration(
      borderRadius: AppRadius.brLg,
      // color: Colors.white,
      color: AppColorTokens.resolve(
        AppGlobals.navigatorKey.currentContext,
        AppThemeKeys.alertBgColor.name,
      ),
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 60.0,
          width: 60.0,
          padding: EdgeInsets.only(bottom: AppSpacing.space8),
          child: Image.asset("assets/img/alert1.png"),
        ),
        Text(
          title,
          style: AppTypography.body.copyWith(
            color: AppColorTokens.resolve(
              AppGlobals.navigatorKey.currentContext,
              AppThemeKeys.mainTextColor5.name,
            ),
          ),
        ),
      ],
    ),
  );
}
