// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';

import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/component/widgets/share_list.dart';
import 'package:n42_wallet/features/widgets/prompt_widget.dart';
import 'package:n42_wallet/features/widgets/sheet_bottom.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

Future<Map<String, dynamic>?> safeShareStatsRequest(
  Future<dynamic> Function() action,
) async {
  try {
    final result = await action();
    if (result is Map<String, dynamic>) {
      return result;
    }
    return null;
  } catch (_) {
    return null;
  }
}

int parseShareStatCount(dynamic value) {
  return int.tryParse('${value ?? ''}') ?? 0;
}

double parseShareStatReward(dynamic value) {
  return double.tryParse('${value ?? ''}') ?? 0;
}

class SettingShare extends StatefulWidget {
  const SettingShare({super.key});

  @override
  State<SettingShare> createState() => _SettingShareState();
}

class _SettingShareState extends State<SettingShare> {
  final GlobalKey previewContainer = GlobalKey();

  String linkStr = "";
  String? get _uuid => AppGlobals.userInfo?.uuid;

  @override
  void initState() {
    super.initState();
    linkStr =
        '${AppConfig.apiUrl['n42Browser']!}/download?uuid=${_uuid ?? ""}&code=${AppGlobals.userInfo?.inviteCode ?? ""}';
  }

  /// 截图并分享（内存直接分享）
  Future<void> _shareScreenshot() async {
    try {
      final previewContext = previewContainer.currentContext;
      if (previewContext == null) return;
      final renderObject = previewContext.findRenderObject();
      if (renderObject is! RenderRepaintBoundary) return;
      final image = await renderObject.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return;
      final pngBytes = byteData.buffer.asUint8List();

      if (!mounted) return;
      final box = context.findRenderObject() as RenderBox?;
      if (box == null) return;
      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(pngBytes, name: "invite.png", mimeType: "image/png"),
          ],
          text:
              "${S.of(context).g_share_v3_key_3} ${S.of(context).g_share_v3_key_4} 25 ${S.of(context).g_share_v3_key_5}",
          sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size,
        ),
      );
    } catch (e) {
      AppLogger.w('SettingShare', 'share screenshot failed: $e');
    }
  }

  void _share() {
    sheetBottom(
      context,
      "",
      ShareList(
        callBack: (int shareType) {
          if (shareType == 0) {
            _shareScreenshot();
          } else {
            SharePlus.instance.share(
              ShareParams(
                text:
                    "${S.of(context).g_share_v3_key_3} ${S.of(context).g_share_v3_key_4} 25 ${S.of(context).g_share_v3_key_5} ${S.of(context).g_share_v3_key_7}: $linkStr",
                subject: AppConfig.apiUrl['n42Browser'],
              ),
            );
          }
        },
      ),
    );
  }

  void _copyToClipboard(String text) {
    ToastUtils.init(context);
    Clipboard.setData(ClipboardData(text: text));
    ToastUtils.showFtToast(
      child: successViewV1(S.of(context).copy),
      duration: 3,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(S.of(context).g_share_v3_key_2)),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [_buildShareContent(), _buildStatsRow(context)],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(AppSpacing.space8),
              child: AppButton(
                label: S.of(context).g_share_v2_key_5,
                onPressed: _share,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// No endpoint feeds these figures yet, so they are unknown, not zero.
  Widget _buildStatsRow(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final label in [
                s.g_referral_invited,
                s.g_referral_downloaded,
                s.g_referral_mining,
                s.g_referral_reward,
              ])
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        '—',
                        style: AppTypography.headline.copyWith(
                          color: c.textPrimary,
                        ),
                      ),
                      Text(
                        label,
                        textAlign: TextAlign.center,
                        style: AppTypography.footnote.copyWith(
                          color: c.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          SizedBox(height: AppSpacing.space4),
          Text(
            s.g_key_loyalty_unavailable,
            textAlign: TextAlign.center,
            style: AppTypography.footnote.copyWith(color: c.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildCopyableRow(String label, String value) {
    // The whole row copies (the 16pt copy icon alone was the target); the fill
    // is on the Material so the ink stays visible.
    final c = AppColorTokens.of(context);
    return Padding(
      padding: AppSpacing.pageHorizontal,
      child: Material(
        color: c.bgSurface,
        borderRadius: AppRadius.brLg,
        child: InkWell(
          onTap: value.isEmpty ? null : () => _copyToClipboard(value),
          borderRadius: AppRadius.brLg,
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.space8),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: AppTypography.footnote.copyWith(
                          color: c.textSecondary,
                        ),
                      ),
                      Text(
                        value.isEmpty ? '—' : value,
                        style: AppTypography.subheadline.copyWith(
                          color: c.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                if (value.isNotEmpty)
                  Icon(
                    Icons.copy_rounded,
                    color: c.textSecondary,
                    size: 20,
                    semanticLabel: S.of(context).g_key_119,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// This block is also the shared picture, so it carries its own background.
  Widget _buildShareContent() {
    final c = AppColorTokens.of(context);
    return RepaintBoundary(
      key: previewContainer,
      child: Container(
        color: c.bgBase,
        padding: EdgeInsets.symmetric(vertical: AppSpacing.space8),
        child: Column(
          children: [
            Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                borderRadius: AppRadius.brXl,
                color: Colors.white,
              ),
              clipBehavior: Clip.hardEdge,
              // A QR code stays on white in dark mode, or it cannot be read.
              child: QrImageView(
                padding: const EdgeInsets.all(20.0),
                backgroundColor: Colors.white,
                data: linkStr,
                version: QrVersions.min + 7,
              ),
            ),
            SizedBox(height: AppSpacing.space6),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/img/ast.png", width: 24.0, height: 24.0),
                SizedBox(width: AppSpacing.space4),
                Flexible(
                  child: Text(
                    AppConfig.apiUrl['n42Browser'],
                    style: AppTypography.headline.copyWith(
                      color: c.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.space12),
            _buildCopyableRow(S.of(context).g_share_v3_key_7, linkStr),
            SizedBox(height: AppSpacing.space4),
            _buildCopyableRow(
              S.of(context).g_share_v3_key_8,
              AppGlobals.userInfo?.inviteCode ?? "",
            ),
          ],
        ),
      ),
    );
  }
}
