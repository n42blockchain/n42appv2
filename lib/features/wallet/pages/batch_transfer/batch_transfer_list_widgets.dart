// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/models/batch_transfer_model.dart';
import 'package:n42_wallet/features/wallet/provider/batch_transfer_provider.dart';
import 'package:n42_wallet/features/wallet/widgets/segmented_address.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

/// 转账列表（含空状态提示），作为 sliver 与表单同屏滚动
class BatchTransferList extends StatelessWidget {
  final BatchTransferProvider provider;
  final String tokenSymbol;
  final VoidCallback onImportCsv;

  const BatchTransferList({
    super.key,
    required this.provider,
    required this.tokenSymbol,
    required this.onImportCsv,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final items = provider.items;
    if (items.isEmpty) {
      return SliverToBoxAdapter(
        child: AppEmptyState(
          icon: Icons.list_alt,
          title: s.g_key_batch_recipients,
          message: s.g_key_batch_send_multiple,
          action: AppButton(
            label: s.g_key_batch_import_csv,
            onPressed: onImportCsv,
            icon: Icons.upload_file,
            variant: AppButtonVariant.text,
            expand: false,
          ),
        ),
      );
    }
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space8,
      ),
      sliver: SliverList.builder(
        itemCount: items.length,
        itemBuilder: (context, index) => BatchTransferListItem(
          item: items[index],
          index: index,
          tokenSymbol: tokenSymbol,
          formatAmount: provider.formatAmount,
          onDismiss: () => provider.removeItem(index),
        ),
      ),
    );
  }
}

/// 单条转账记录（左滑或点删除按钮移除）
class BatchTransferListItem extends StatelessWidget {
  final BatchTransferItem item;
  final int index;
  final String tokenSymbol;
  final String Function(BigInt) formatAmount;
  final VoidCallback onDismiss;

  const BatchTransferListItem({
    super.key,
    required this.item,
    required this.index,
    required this.tokenSymbol,
    required this.formatAmount,
    required this.onDismiss,
  });

  // Removing a recipient has no undo: ask first.
  Future<bool> _confirmRemove(BuildContext context) => AppDialog.confirm(
    context,
    title: S.of(context).g_key_113,
    message: shortenAddress(item.toAddress),
    confirmText: S.of(context).g_key_113,
    danger: true,
  );

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final secondary = AppTypography.footnote.copyWith(color: c.textSecondary);
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      child: Dismissible(
        key: Key(item.id),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: AlignmentDirectional.centerEnd,
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.space12),
          decoration: BoxDecoration(
            color: c.dangerFill,
            borderRadius: AppRadius.brXl,
          ),
          child: Icon(Icons.delete_outline, color: c.onBrandFill),
        ),
        confirmDismiss: (_) => _confirmRemove(context),
        onDismissed: (_) => onDismiss(),
        child: AppCard(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.space8,
            AppSpacing.space4,
            AppSpacing.space2,
            AppSpacing.space8,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ConstrainedBox(
                      constraints: BoxConstraints(minHeight: AppTouch.target),
                      child: Row(
                        children: [
                          Text('${index + 1}', style: secondary),
                          SizedBox(width: AppSpacing.space6),
                          Expanded(
                            child: Text(
                              '${formatAmount(item.amount)} $tokenSymbol',
                              style: AppTypography.headline.copyWith(
                                color: c.textPrimary,
                              ),
                            ),
                          ),
                          // Every row starts as pending; only news is shown.
                          if (item.status != BatchTransferStatus.pending)
                            BatchStatusBadge(status: item.status),
                        ],
                      ),
                    ),
                    SegmentedAddress(item.toAddress),
                    if (item.memo != null && item.memo!.isNotEmpty) ...[
                      SizedBox(height: AppSpacing.space2),
                      Text(item.memo!, style: secondary),
                    ],
                  ],
                ),
              ),
              IconButton(
                tooltip: S.of(context).g_key_113,
                constraints: BoxConstraints(
                  minWidth: AppTouch.target,
                  minHeight: AppTouch.target,
                ),
                icon: Icon(Icons.close, size: 20, color: c.textSecondary),
                onPressed: () async {
                  if (await _confirmRemove(context)) onDismiss();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 转账状态徽章
class BatchStatusBadge extends StatelessWidget {
  final BatchTransferStatus status;

  const BatchStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return AppBadge(
      label: batchStatusText(context, status),
      tone: switch (status) {
        BatchTransferStatus.pending => AppBadgeTone.neutral,
        BatchTransferStatus.processing => AppBadgeTone.info,
        BatchTransferStatus.success => AppBadgeTone.success,
        BatchTransferStatus.failed => AppBadgeTone.danger,
      },
    );
  }
}

// ─── Shared helpers ───────────────────────────────────────────────────────────

String shortenAddress(String address) {
  if (address.length <= 12) return address;
  return '${address.substring(0, 8)}...${address.substring(address.length - 6)}';
}

Color batchStatusColor(BuildContext context, BatchTransferStatus status) {
  final c = AppColorTokens.of(context);
  return switch (status) {
    BatchTransferStatus.pending => c.textTertiary,
    BatchTransferStatus.processing => c.brand,
    BatchTransferStatus.success => c.success,
    BatchTransferStatus.failed => c.danger,
  };
}

String batchStatusText(BuildContext context, BatchTransferStatus status) =>
    switch (status) {
      BatchTransferStatus.pending => S.of(context).g_key_t_2,
      BatchTransferStatus.processing => S.of(context).g_key_batch_broadcasting,
      BatchTransferStatus.success => S.of(context).g_key_batch_done,
      BatchTransferStatus.failed => S.of(context).g_key_175,
    };
