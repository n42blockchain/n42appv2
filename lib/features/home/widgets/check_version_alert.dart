import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../setting/update_settings.dart';

class CheckVersionAlert extends StatelessWidget {
  final String newVersion;

  /// 更新日志标题（来自 VersionInfoModel.updateTitle）
  final String updateTitle;

  /// 更新日志正文（来自 VersionInfoModel.updateContent）
  final String introduction;

  /// 1 = 强制更新（不可跳过），其他值 = 可选
  final int isForce;

  const CheckVersionAlert({
    super.key,
    required this.newVersion,
    required this.introduction,
    required this.isForce,
    this.updateTitle = '',
  });

  bool get _forced => isForce == 1;

  @override
  Widget build(BuildContext context) {
    final accentColor = AppColorTokens.of(context).brand;
    final textColor = AppColorTokens.of(context).textPrimary;
    final subtitleColor = AppColorTokens.of(context).textSubtitle;
    final dialogBg = AppColorTokens.of(context).bgSurface;

    return PopScope(
      canPop: !_forced,
      onPopInvokedWithResult: (didPop, _) {
        // 强制更新时阻止返回键关闭弹窗
      },
      child: AlertDialog.adaptive(
        shape: RoundedRectangleBorder(borderRadius: AppRadius.brLg),
        backgroundColor: dialogBg,
        contentPadding: EdgeInsets.fromLTRB(
          AppSpacing.space8,
          AppSpacing.space8,
          AppSpacing.space8,
          AppSpacing.space6,
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── 图标 ──────────────────────────────────────────────────
              Image.asset(
                "assets/img/huojian.png",
                width: AppTouch.target,
                fit: BoxFit.cover,
              ),
              SizedBox(height: AppSpacing.space6),

              // ── 标题 & 版本号 ─────────────────────────────────────────
              Text(
                S.of(context).g_key_v_k1,
                textAlign: TextAlign.center,
                style: AppTypography.body.copyWith(color: textColor),
              ),
              SizedBox(height: AppSpacing.space2),
              Text(
                'V$newVersion',
                textAlign: TextAlign.center,
                style: AppTypography.titleLg.copyWith(color: accentColor),
              ),
              SizedBox(height: AppSpacing.space6),

              // ── 更新日志 ──────────────────────────────────────────────
              if (updateTitle.isNotEmpty) ...[
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    updateTitle,
                    style: AppTypography.bodySm.copyWith(
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                ),
                SizedBox(height: AppSpacing.space2),
              ],
              if (introduction.isNotEmpty)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    introduction,
                    style: AppTypography.caption.copyWith(
                      height: 1.6,
                      color: subtitleColor,
                    ),
                  ),
                ),
              SizedBox(height: AppSpacing.space8),

              // ── 立即更新按钮 ──────────────────────────────────────────
              // minHeight (not a fixed 44pt height): the 22pt label plus the
              // button's 24pt padding did not fit, and 130% text clipped.
              ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: double.infinity,
                  minHeight: AppTouch.scaled(80),
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppContrast.fillForWhiteText(accentColor),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: AppRadius.brXl),
                    elevation: 0,
                  ),
                  onPressed: () async {
                    final status = await UpdateStatus.read();
                    final opened = await status?.openStore() ?? false;
                    if (!opened && context.mounted) {
                      await UpdateSettings.open(context);
                      return;
                    }
                    if (!_forced && context.mounted) {
                      Navigator.of(context).pop();
                    }
                  },
                  child: Text(
                    S.of(context).g_key_v_k2,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodyStrong,
                  ),
                ),
              ),

              // ── 稍后提醒（非强制更新时显示） ──────────────────────────
              if (!_forced) ...[
                SizedBox(height: AppSpacing.space2),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(
                    S.of(context).g_version_later,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.caption.copyWith(color: subtitleColor),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
