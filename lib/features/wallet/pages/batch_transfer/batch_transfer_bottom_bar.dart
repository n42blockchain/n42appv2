// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_form.dart';
import 'package:n42_wallet/features/wallet/provider/batch_transfer_provider.dart';

// ─── BottomBar ────────────────────────────────────────────────────────────────

/// 底部汇总信息栏与操作按钮
class BatchBottomBar extends StatelessWidget {
  final BatchTransferProvider provider;
  final String tokenSymbol;
  final String chainSymbol;
  final bool exceedsBalance;
  final String Function(BigInt) formatGasFee;
  final VoidCallback onProceed;

  const BatchBottomBar({
    super.key,
    required this.provider,
    required this.tokenSymbol,
    required this.chainSymbol,
    this.exceedsBalance = false,
    required this.formatGasFee,
    required this.onProceed,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    return ColoredBox(
      color: c.bgSurface,
      child: SafeArea(
        top: false,
        minimum: EdgeInsets.only(bottom: AppSpacing.space8),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.space8,
            AppSpacing.space6,
            AppSpacing.space8,
            0,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (provider.items.isNotEmpty) ...[
                _summaryRow(
                  context,
                  label: s.g_key_batch_total_amount,
                  value:
                      '${provider.formatAmount(provider.totalAmount)} $tokenSymbol',
                  lead: true,
                ),
                _summaryRow(
                  context,
                  label: s.g_key_batch_recipients,
                  value: '${provider.recipientCount}',
                ),
                if (provider.gasEstimate != null)
                  _summaryRow(
                    context,
                    label: s.g_key_aa_estimated_gas,
                    value: formatGasFee(provider.gasEstimate!.totalFee),
                  ),
                SizedBox(height: AppSpacing.space6),
              ],
              // Imported rows skip the check made when adding one by hand.
              if (exceedsBalance)
                SendErrorWidget(
                  message: s.g_key_batch_insufficient_balance(tokenSymbol),
                  margin: EdgeInsets.only(bottom: AppSpacing.space6),
                ),
              if (provider.errorMessage != null)
                SendErrorWidget(
                  message: provider.errorMessage!,
                  margin: EdgeInsets.only(bottom: AppSpacing.space6),
                ),

              if (provider.state ==
                  BatchTransferState.awaitingConfirmation) ...[
                Text(S.of(context).g_key_bridge_tx_pending),
                if (provider.txHash != null) SelectableText(provider.txHash!),
                AppButton(
                  label: S.of(context).g_key_bridge_refresh,
                  onPressed: () => provider.recoverPending(),
                  icon: Icons.refresh,
                  variant: AppButtonVariant.text,
                  expand: false,
                ),
              ],
              Row(
                children: [
                  if (provider.items.isNotEmpty) ...[
                    Expanded(
                      flex: 2,
                      child: AppButton(
                        label: S.of(context).g_key_batch_clear_all,
                        onPressed:
                            provider.state == BatchTransferState.broadcasting ||
                                provider.state ==
                                    BatchTransferState.awaitingConfirmation
                            ? null
                            : () => _confirmClear(context),
                        variant: AppButtonVariant.secondary,
                      ),
                    ),
                    SizedBox(width: AppSpacing.space4),
                  ],
                  Expanded(
                    flex: 3,
                    child: AppButton(
                      label: S.of(context).g_key_batch_continue,
                      onPressed:
                          provider.items.isEmpty ||
                              provider.state ==
                                  BatchTransferState.broadcasting ||
                              provider.state ==
                                  BatchTransferState.awaitingConfirmation
                          ? null
                          : onProceed,
                      child: BatchButtonContent(provider: provider),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Clearing every recipient cannot be undone, so ask first.
  Future<void> _confirmClear(BuildContext context) async {
    final s = S.of(context);
    final ok = await AppDialog.confirm(
      context,
      title: s.g_key_batch_clear_all,
      confirmText: s.g_key_batch_clear_all,
      danger: true,
    );
    if (ok) provider.clearItems();
  }

  Widget _summaryRow(
    BuildContext context, {
    required String label,
    required String value,
    bool lead = false,
  }) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            label,
            style: AppTypography.footnote.copyWith(color: c.textSecondary),
          ),
          SizedBox(width: AppSpacing.space6),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: (lead ? AppTypography.headline : AppTypography.footnote)
                  .copyWith(color: c.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── ButtonContent ────────────────────────────────────────────────────────────

/// 底部主按钮内容（根据 provider 状态显示不同文字/指示器）
class BatchButtonContent extends StatelessWidget {
  final BatchTransferProvider provider;

  const BatchButtonContent({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final onBrandFill = AppColorTokens.of(context).onBrandFill;
    return switch (provider.state) {
      BatchTransferState.estimatingGas => _loadingRow(
        s.g_key_batch_estimating_gas,
        onBrandFill,
      ),
      BatchTransferState.signing => _loadingRow(
        s.g_key_batch_signing,
        onBrandFill,
      ),
      BatchTransferState.broadcasting => _loadingRow(
        s.g_key_batch_broadcasting,
        onBrandFill,
      ),
      BatchTransferState.success => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_circle, size: AppSpacing.space6),
          SizedBox(width: AppSpacing.space2),
          Text(s.g_key_batch_done),
        ],
      ),
      _ => Text(s.g_key_batch_continue),
    };
  }

  Widget _loadingRow(String label, Color spinnerColor) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: AppSpacing.space6,
          height: AppSpacing.space6,
          child: CircularProgressIndicator(strokeWidth: 2, color: spinnerColor),
        ),
        SizedBox(width: AppSpacing.space2),
        Text(label),
      ],
    );
  }
}
