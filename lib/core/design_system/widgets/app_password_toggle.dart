import 'package:flutter/material.dart';

import '../app_color_tokens.dart';
import '../app_spacing.dart';
import 'app_tap_area.dart';

import 'package:n42_wallet/generated/l10n.dart';

/// 密码显隐按钮。由 `features/widgets/view_pwd_icon.dart` 迁入设计系统，
/// 显隐状态由外层输入控件统一持有，避免图标与输入框状态不同步。
class AppPasswordToggle extends StatelessWidget {
  const AppPasswordToggle({
    super.key,
    required this.obscure,
    required this.onTap,
  });

  /// 当前是否处于密码隐藏状态（true 显示「闭眼」图标）。
  final bool obscure;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Widget icon = obscure
        ? Image.asset(
            'assets/login/icon_denglu_yincang.png',
            width: AppSpacing.space8,
          )
        : Image.asset(
            'assets/login/icon_denglu_xianshi.png',
            // Secondary (3:1+), not tertiary: the eye icon carries state.
            color: Theme.of(context).brightness == Brightness.light
                ? AppColorTokens.of(context).textSecondary
                : Colors.white,
            width: AppSpacing.space8,
          );

    return AppTapArea(
      semanticLabel: obscure
          ? S.of(context).g_a11y_show_password
          : S.of(context).g_a11y_hide_password,
      customBorder: const CircleBorder(),
      onTap: onTap,
      child: SizedBox(height: 44, width: 44, child: icon),
    );
  }
}
