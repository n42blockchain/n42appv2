// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/batch_operation_item.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/aa_gas_estimate_card.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/paymaster_option_card.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

/// AA 批量交易页面的主体 UI
///
/// 纯展示组件，所有状态和回调由 [AABatchTransactionPage] 提供。
/// 将 Widget 构建逻辑与业务逻辑分离，使主文件更易维护。
class AABatchTransactionBody extends StatelessWidget {
  final List<BatchOperation> operations;
  final PaymasterOption selectedPaymaster;
  final bool isEstimating;
  final bool isSending;
  final String? estimateError;
  final String? gasCost;

  // callbacks
  final VoidCallback onShowTemplates;
  final VoidCallback onAddOperation;
  final VoidCallback onSaveTemplate;
  final VoidCallback onShowPaymaster;
  final VoidCallback onSendBatch;
  final void Function(int index) onRemoveOperation;
  final VoidCallback onClearAll;

  const AABatchTransactionBody({
    super.key,
    required this.operations,
    required this.selectedPaymaster,
    required this.isEstimating,
    required this.isSending,
    required this.estimateError,
    required this.gasCost,
    required this.onShowTemplates,
    required this.onAddOperation,
    required this.onSaveTemplate,
    required this.onShowPaymaster,
    required this.onSendBatch,
    required this.onRemoveOperation,
    required this.onClearAll,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        text: S.of(context).g_key_aa_batch_transaction,
        actions: [
          IconButton(
            onPressed: onShowTemplates,
            icon: const Icon(Icons.bookmarks_outlined),
            tooltip: S.of(context).g_key_aa_batch_templates,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(AppSpacing.space8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildInfoCard(context),
                    SizedBox(height: AppSpacing.space12),
                    _buildOperationsList(context),
                    SizedBox(height: AppSpacing.space6),
                    _buildAddButton(context),
                    if (operations.isNotEmpty) ...[
                      _buildSaveTemplateButton(context),
                      SizedBox(height: AppSpacing.space8),
                      SectionTitle(S.of(context).g_key_aa_gas_payment),
                      _buildPaymasterSection(context),
                      SizedBox(height: AppSpacing.space6),
                      _buildGasSection(context),
                      if (estimateError != null) ...[
                        SizedBox(height: AppSpacing.space6),
                        SectionNote(
                          estimateError!,
                          tone: AppColorTokens.of(context).warning,
                          icon: Icons.warning_amber_rounded,
                        ),
                      ],
                    ],
                  ],
                ),
              ),
            ),
            _buildBottomBar(context),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context) {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          s.g_key_aa_batch_description,
          style: AppTypography.subheadline.copyWith(
            color: AppColorTokens.of(context).textSecondary,
          ),
        ),
        SizedBox(height: AppSpacing.space6),
        _buildFeatureRow(
          context,
          Icons.savings_outlined,
          s.g_key_aa_batch_save_gas,
        ),
        _buildFeatureRow(context, Icons.bolt, s.g_key_aa_batch_atomic),
      ],
    );
  }

  Widget _buildFeatureRow(BuildContext context, IconData icon, String text) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      child: Row(
        children: [
          Icon(icon, size: 20, color: c.brandOnTint),
          SizedBox(width: AppSpacing.space6),
          Expanded(
            child: Text(
              text,
              style: AppTypography.subheadline.copyWith(color: c.textPrimary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOperationsList(BuildContext context) {
    if (operations.isEmpty) {
      return AppCard(
        padding: EdgeInsets.all(AppSpacing.space6),
        child: AppEmptyState(
          icon: Icons.add_circle_outline,
          title: S.of(context).g_key_aa_no_operations,
          message: S.of(context).g_key_aa_add_first_operation,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          '${S.of(context).g_key_aa_operations} (${operations.length})',
          trailing: AppButton(
            label: S.of(context).g_key_batch_clear_all,
            variant: AppButtonVariant.text,
            expand: false,
            onPressed: onClearAll,
          ),
        ),
        SectionGroup(
          children: [
            for (final (i, operation) in operations.indexed)
              BatchOperationItem(
                operation: operation,
                index: i,
                onRemove: () => onRemoveOperation(i),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildAddButton(BuildContext context) {
    return AppButton(
      label: S.of(context).g_key_aa_add_operation,
      icon: Icons.add,
      variant: AppButtonVariant.secondary,
      onPressed: onAddOperation,
    );
  }

  Widget _buildSaveTemplateButton(BuildContext context) {
    return AppButton(
      label: S.of(context).g_key_aa_batch_save_template,
      icon: Icons.bookmark_add_outlined,
      variant: AppButtonVariant.text,
      expand: false,
      onPressed: onSaveTemplate,
    );
  }

  Widget _buildPaymasterSection(BuildContext context) {
    return SectionGroup(
      children: [
        PaymasterOptionCard(
          option: selectedPaymaster,
          isSelected: true,
          onTap: onShowPaymaster,
        ),
      ],
    );
  }

  Widget _buildGasSection(BuildContext context) => AAGasEstimateCard(
    title: S.of(context).g_key_aa_total_gas,
    isEstimating: isEstimating,
    isSponsored: selectedPaymaster.type == PaymasterType.sponsored,
    cost: gasCost,
  );

  Widget _buildBottomBar(BuildContext context) {
    final canSend = operations.isNotEmpty && !isEstimating && !isSending;

    return PageActionBar(
      child: AppButton(
        label: isSending
            ? S.of(context).g_key_aa_batch_submitting
            : '${S.of(context).g_key_aa_execute_batch} (${operations.length})',
        onPressed: canSend ? onSendBatch : null,
        loading: isSending,
      ),
    );
  }
}
