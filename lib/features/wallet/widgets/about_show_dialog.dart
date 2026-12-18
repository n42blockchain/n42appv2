import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter/material.dart';

import 'package:simple_html_css/simple_html_css.dart';
import 'package:n42_wallet/generated/l10n.dart';

void aboutShowDialog(BuildContext context, String aboutStr, String title) {
  showModalBottomSheet(
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(AppSpacing.space4),
        topRight: Radius.circular(AppSpacing.space4),
      ),
    ),
    context: context,
    useSafeArea: true,
    builder: (BuildContext context) {
      return Container(
        padding: EdgeInsets.all(AppSpacing.space8),
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height / 1.2,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: AppTypography.body.copyWith(
                    color: AppColorTokens.resolve(
                      context,
                      AppThemeKeys.mainButtonBgColor.name,
                    ),
                  ),
                ),
                AppTapArea(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  tooltip: S.of(context).g_a11y_close,
                  child: Container(
                    width: AppSpacing.space12,
                    height: AppSpacing.space12,
                    padding: EdgeInsets.all(AppSpacing.space2),
                    child: Icon(Icons.close),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.space8),
            Expanded(
              flex: 1,
              child: SingleChildScrollView(
                child: RichText(
                  text: HTML.toTextSpan(
                    context,
                    aboutStr,
                    defaultTextStyle: AppTypography.bodySm.copyWith(
                      color: AppColorTokens.of(context).textPrimary,
                      // etc etc
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}
