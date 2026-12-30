import 'package:flutter/material.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// 转账表单共用的内嵌动作，统一全链 MAX 胶囊与地址簿按钮的外观和命中区。
abstract final class SendFormActions {
  /// MAX 按钮：品牌填充胶囊 + 白字；[locked] 时显示只读锁图标。
  static AppFieldAction max({
    required BuildContext context,
    required VoidCallback? onTap,
    bool locked = false,
  }) {
    final c = AppColorTokens.of(context);
    return AppFieldAction(
      child: locked
          ? Icon(
              Icons.lock_outline_rounded,
              color: c.textSubtitle,
              size: AppSpacing.space12,
            )
          : Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
              child: Ink(
                height: 30.0,
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
                decoration: BoxDecoration(
                  color: c.brandFill,
                  borderRadius: AppRadius.brPill,
                ),
                child: Center(
                  widthFactor: 1,
                  child: Text(
                    S.of(context).g_key_197,
                    style: AppTypography.bodySm.copyWith(color: c.onBrandFill),
                  ),
                ),
              ),
            ),
      onTap: onTap,
    );
  }

  /// 收款地址右侧地址簿入口，44pt 命中区 + 主题色图标。
  static AppFieldAction addressBook({
    required BuildContext context,
    required VoidCallback onTap,
  }) {
    return AppFieldAction(
      child: Padding(
        padding: EdgeInsets.only(right: AppSpacing.space4),
        child: Tooltip(
          message: S.of(context).g_key_108,
          child: Icon(
            Icons.person_add_alt_1_rounded,
            color: AppColorTokens.of(context).brand,
            size: AppSpacing.space12,
          ),
        ),
      ),
      onTap: onTap,
    );
  }
}
