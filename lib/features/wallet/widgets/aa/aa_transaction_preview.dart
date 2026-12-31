// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/aa/utils/gas_estimator.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/gas_sponsorship_badge.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

/// AA 交易预览数据
class AATransactionPreviewData {
  final String fromAddress;
  final String toAddress;
  final String amount;
  final String tokenSymbol;
  final BigInt? estimatedGas;
  final BigInt? maxFeePerGas;
  final bool isGasSponsored;
  final String? sponsorName;
  final List<String>? batchOperations;

  const AATransactionPreviewData({
    required this.fromAddress,
    required this.toAddress,
    required this.amount,
    required this.tokenSymbol,
    this.estimatedGas,
    this.maxFeePerGas,
    this.isGasSponsored = false,
    this.sponsorName,
    this.batchOperations,
  });

  String get formattedGasCost =>
      formatAaGasCost(estimatedGas, maxFeePerGas) ?? '~';
}

/// AA 交易预览组件
class AATransactionPreview extends StatelessWidget {
  final AATransactionPreviewData data;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final bool isLoading;

  const AATransactionPreview({
    super.key,
    required this.data,
    this.onConfirm,
    this.onCancel,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final ops = data.batchOperations ?? const <String>[];
    return Padding(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  s.g_key_202,
                  style: AppTypography.headline.copyWith(color: c.textPrimary),
                ),
              ),
              if (data.isGasSponsored)
                const GasSponsoredIcon(isSponsored: true),
            ],
          ),
          SizedBox(height: AppSpacing.space8),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.end,
            spacing: AppSpacing.space4,
            children: [
              Text(
                data.amount,
                textAlign: TextAlign.center,
                style: AppTypography.displayXl.copyWith(color: c.textPrimary),
              ),
              Text(
                data.tokenSymbol,
                style: AppTypography.title.copyWith(color: c.textSecondary),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space8),
          SectionGroup(
            indent: AppSpacing.space8,
            children: [
              FactRow(
                label: s.g_key_75,
                value: _shortenAddress(data.fromAddress),
              ),
              FactRow(
                label: s.g_key_38,
                value: _shortenAddress(data.toAddress),
              ),
              _buildGasRow(context),
            ],
          ),
          if (ops.isNotEmpty) ...[
            SizedBox(height: AppSpacing.space8),
            SectionTitle('${s.g_key_aa_batch_operations} (${ops.length})'),
            SectionGroup(
              indent: AppSpacing.space8,
              children: [
                for (final (i, op) in ops.indexed)
                  FactRow(label: '${i + 1}', value: op),
              ],
            ),
          ],
          SizedBox(height: AppSpacing.space12),
          _buildActionButtons(context),
        ],
      ),
    );
  }

  Widget _buildGasRow(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    if (!data.isGasSponsored) {
      return FactRow(label: s.g_key_t_17, value: data.formattedGasCost);
    }
    return FactRow(
      label: s.g_key_t_17,
      value: s.g_key_aa_free,
      valueColor: c.textOnTintOf(c.success, alpha: 0.12),
      trailing: Padding(
        padding: EdgeInsets.only(left: AppSpacing.space4),
        child: Text(
          data.formattedGasCost,
          style: AppTypography.subheadline.copyWith(
            decoration: TextDecoration.lineThrough,
            color: c.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AppButton(
            label: S.of(context).g_key_79,
            variant: AppButtonVariant.secondary,
            onPressed: isLoading ? null : onCancel,
          ),
        ),
        SizedBox(width: AppSpacing.space4),
        Expanded(
          flex: 2,
          child: AppButton(
            label: S.of(context).g_key_78,
            onPressed: isLoading ? null : onConfirm,
            loading: isLoading,
          ),
        ),
      ],
    );
  }

  String _shortenAddress(String address) {
    if (address.length <= 16) return address;
    return '${address.substring(0, 8)}...${address.substring(address.length - 6)}';
  }
}
