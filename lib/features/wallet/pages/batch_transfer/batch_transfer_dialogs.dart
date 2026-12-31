// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/provider/batch_transfer_provider.dart';
import 'package:n42_wallet/features/wallet/pages/batch_transfer/batch_transfer_list_widgets.dart';

/// 转账确认对话框。返回 true 表示用户确认，false/null 表示取消。
class BatchConfirmDialog extends StatelessWidget {
  final BatchTransferProvider provider;
  final String tokenSymbol;
  final String Function(BigInt) formatGasFee;

  const BatchConfirmDialog({
    super.key,
    required this.provider,
    required this.tokenSymbol,
    required this.formatGasFee,
  });

  @override
  Widget build(BuildContext context) {
    final contentColor = AppColorTokens.of(context).textSecondary;

    return AppDialog(
      title: S.of(context).g_key_batch_confirm_title,
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).g_key_batch_total_amount,
              style: AppTypography.footnote.copyWith(color: contentColor),
            ),
            Text(
              '${provider.formatAmount(provider.totalAmount)} $tokenSymbol',
              style: AppTypography.titleLg.copyWith(
                color: AppColorTokens.of(context).textPrimary,
              ),
            ),
            SizedBox(height: AppSpacing.space6),
            Text(
              '${S.of(context).g_key_batch_recipients}: ${provider.recipientCount}',
              style: AppTypography.body.copyWith(color: contentColor),
            ),
            SizedBox(height: AppSpacing.space4),
            Text(
              S
                  .of(context)
                  .g_ui_gas_value(formatGasFee(provider.gasEstimate!.totalFee)),
              style: AppTypography.body.copyWith(color: contentColor),
            ),
            SizedBox(height: AppSpacing.space8),
            Container(
              padding: EdgeInsets.all(AppSpacing.space6),
              decoration: BoxDecoration(
                color: AppColorTokens.of(context).warning.withAlpha(20),
                borderRadius: AppRadius.brMd,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.warning_amber,
                    color: AppColorTokens.of(context).warning,
                  ),
                  SizedBox(width: AppSpacing.space4),
                  Expanded(
                    child: Text(
                      S.of(context).importantNotice,
                      style: AppTypography.footnote.copyWith(
                        color: contentColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      confirmText: S.of(context).g_key_78,
      cancelText: S.of(context).g_key_79,
      onConfirm: () => Navigator.pop(context, true),
      onCancel: () => Navigator.pop(context, false),
    );
  }
}

/// 转账成功后的底部结果面板
class BatchResultSheet extends StatelessWidget {
  final BatchTransferProvider provider;
  final String tokenSymbol;
  final Future<void> Function(BuildContext) onExport;

  const BatchResultSheet({
    super.key,
    required this.provider,
    required this.tokenSymbol,
    required this.onExport,
  });

  @override
  Widget build(BuildContext context) {
    final mainText = AppColorTokens.of(context).textPrimary;
    final subText = AppColorTokens.of(context).textSecondary;
    final success = AppColorTokens.of(context).success;
    final txHash = provider.txHash ?? '';

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.space6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.check_circle_rounded, color: success, size: 48.0),
            SizedBox(height: AppSpacing.space4),
            Text(
              S.of(context).g_key_140,
              // Green text is ~2.2:1; the check icon above carries the hue.
              style: AppTypography.title.copyWith(
                fontWeight: FontWeight.w600,
                color: mainText,
              ),
            ),
            SizedBox(height: AppSpacing.space6),
            Container(
              padding: EdgeInsets.all(AppSpacing.space4),
              decoration: BoxDecoration(
                color: AppColorTokens.of(context).bgBase,
                borderRadius: AppRadius.brMd,
              ),
              child: Column(
                children: [
                  _ResultRow(
                    label: S.of(context).g_key_batch_recipients,
                    value: '${provider.recipientCount}',
                    labelColor: subText,
                    valueColor: mainText,
                  ),
                  SizedBox(height: AppSpacing.space2),
                  _ResultRow(
                    label: S.of(context).g_key_batch_total_amount,
                    value:
                        '${provider.formatAmount(provider.totalAmount)} $tokenSymbol',
                    labelColor: subText,
                    valueColor: mainText,
                  ),
                  if (txHash.isNotEmpty) ...[
                    SizedBox(height: AppSpacing.space2),
                    _ResultRow(
                      label: S.of(context).g_key_wallet_k37,
                      value: shortenAddress(txHash),
                      labelColor: subText,
                      valueColor: mainText,
                      trailing: IconButton(
                        tooltip: S.of(context).g_key_119,
                        icon: Icon(
                          Icons.copy_outlined,
                          size: AppSpacing.space8,
                          color: subText,
                        ),
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: txHash));
                          HapticFeedback.lightImpact();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(S.of(context).g_key_119),
                              duration: const Duration(seconds: 1),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
            SizedBox(height: AppSpacing.space6),
            AppButton(
              label: S.of(context).g_key_batch_export_csv,
              onPressed: () => onExport(context),
              icon: Icons.file_download_outlined,
              variant: AppButtonVariant.secondary,
            ),
            SizedBox(height: AppSpacing.space4),
            AppButton(
              label: S.of(context).g_key_batch_done,
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

/// 帮助说明对话框
class BatchHelpDialog extends StatelessWidget {
  const BatchHelpDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final textColor = AppColorTokens.of(context).textSecondary;

    return AppDialog(
      title: S.of(context).g_key_batch_help_title,
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).g_key_batch_send_multiple,
              style: AppTypography.body.copyWith(color: textColor),
            ),
            SizedBox(height: AppSpacing.space8),
            Text(
              S.of(context).g_key_batch_csv_format,
              style: AppTypography.bodyStrong.copyWith(color: textColor),
            ),
            SizedBox(height: AppSpacing.space4),
            Container(
              padding: EdgeInsets.all(AppSpacing.space6),
              decoration: BoxDecoration(
                color: AppColorTokens.of(context).textTertiary.withAlpha(30),
                borderRadius: AppRadius.brMd,
              ),
              child: Text(
                'address,amount,memo\n0x123...,1.5,Note 1\n0xabc...,2.0,Note 2',
                style: AppTypography.footnote.copyWith(
                  fontFamily: 'monospace',
                  color: textColor,
                ),
              ),
            ),
            SizedBox(height: AppSpacing.space8),
            Text(
              S.of(context).g_face_3,
              style: AppTypography.bodyStrong.copyWith(color: textColor),
            ),
            SizedBox(height: AppSpacing.space4),
            Text(
              '• ${S.of(context).g_key_batch_swipe_remove}',
              style: AppTypography.body.copyWith(color: textColor),
            ),
            Text(
              '• ${S.of(context).g_key_batch_memo_optional}',
              style: AppTypography.body.copyWith(color: textColor),
            ),
            Text(
              '• ${S.of(context).g_key_batch_multicall_tip}',
              style: AppTypography.body.copyWith(color: textColor),
            ),
          ],
        ),
      ),
      confirmText: S.of(context).g_key_burn_got_it,
      onConfirm: () => Navigator.pop(context),
    );
  }
}

class _ResultRow extends StatelessWidget {
  final String label;
  final String value;
  final Color labelColor;
  final Color valueColor;
  final Widget? trailing;

  const _ResultRow({
    required this.label,
    required this.value,
    required this.labelColor,
    required this.valueColor,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$label:',
          style: AppTypography.footnote.copyWith(color: labelColor),
        ),
        SizedBox(width: AppSpacing.space6),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: AppTypography.footnote.copyWith(
              fontWeight: FontWeight.w600,
              color: valueColor,
            ),
          ),
        ),
        ?trailing,
      ],
    );
  }
}
