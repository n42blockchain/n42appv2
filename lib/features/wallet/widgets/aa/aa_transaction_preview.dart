// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/gas_sponsorship_badge.dart';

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

  static final BigInt _weiPerEth = BigInt.from(10).pow(18);

  String get formattedGasCost {
    if (estimatedGas == null || maxFeePerGas == null) return '~';
    final ethValue = (estimatedGas! * maxFeePerGas!) / _weiPerEth;
    return '${ethValue.toStringAsFixed(6)} ETH';
  }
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

  // ─── Theme helpers ──────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppSpacing.space6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 标题
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  S.of(context).g_key_202,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.headline.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColorTokens.of(context).textPrimary,
                  ),
                ),
              ),
              if (data.isGasSponsored)
                const GasSponsoredIcon(isSponsored: true),
            ],
          ),
          SizedBox(height: AppSpacing.space6),

          // 转账金额
          _buildAmountSection(context),
          SizedBox(height: AppSpacing.space4),

          // 地址信息
          _buildAddressSection(context),
          SizedBox(height: AppSpacing.space4),

          // Gas 信息
          _buildGasSection(context),

          // 批量操作列表
          if (data.batchOperations != null &&
              data.batchOperations!.isNotEmpty) ...[
            SizedBox(height: AppSpacing.space4),
            _buildBatchOperationsSection(context),
          ],
          SizedBox(height: AppSpacing.space6),

          // 操作按钮
          _buildActionButtons(context),
        ],
      ),
    );
  }

  Widget _buildAmountSection(BuildContext context) {
    final accentColor = AppColorTokens.of(context).brandOnTint;
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space4),
      child: Column(
        children: [
          Text(
            S.of(context).g_key_44,
            style: AppTypography.caption.copyWith(
              fontWeight: FontWeight.w400,
              color: AppColorTokens.of(context).textSubtitle,
            ),
          ),
          SizedBox(height: AppSpacing.space2),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                data.amount,
                style: AppTypography.displayLg.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColorTokens.of(context).textPrimary,
                ),
              ),
              SizedBox(width: AppSpacing.space2),
              Padding(
                padding: EdgeInsets.only(bottom: AppSpacing.space2),
                child: Text(
                  data.tokenSymbol,
                  style: AppTypography.bodyStrong.copyWith(color: accentColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAddressSection(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).bgBase,
        borderRadius: AppRadius.brMd,
      ),
      child: Column(
        children: [
          _buildAddressRow(
            context,
            S.of(context).g_key_75,
            data.fromAddress,
            Icons.account_balance_wallet,
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
            child: Icon(
              Icons.arrow_downward,
              size: AppSpacing.space6,
              color: AppColorTokens.of(context).brandOnTint,
            ),
          ),
          _buildAddressRow(
            context,
            S.of(context).g_key_38,
            data.toAddress,
            Icons.person,
          ),
        ],
      ),
    );
  }

  Widget _buildAddressRow(
    BuildContext context,
    String label,
    String address,
    IconData icon,
  ) {
    final subtitleColor = AppColorTokens.of(context).textSubtitle;
    return Row(
      children: [
        Icon(icon, size: AppSpacing.space6, color: subtitleColor),
        SizedBox(width: AppSpacing.space2),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppTypography.captionSm.copyWith(
                fontWeight: FontWeight.w400,
                color: subtitleColor,
              ),
            ),
            Text(
              _shortenAddress(address),
              style: AppTypography.caption.copyWith(
                fontWeight: FontWeight.w400,
                fontFamily: 'monospace',
                color: AppColorTokens.of(context).textPrimary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGasSection(BuildContext context) {
    final c = AppColorTokens.of(context);
    final sponsored = data.isGasSponsored;
    final subtitleColor = c.textSubtitle;
    final successColor = sponsored
        ? c.textOnTintOf(c.success, alpha: 0.12)
        : c.textPrimary;

    return Container(
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(color: c.bgBase, borderRadius: AppRadius.brMd),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Icon(
                  Icons.local_gas_station,
                  size: AppSpacing.space6,
                  color: sponsored ? successColor : subtitleColor,
                ),
                SizedBox(width: AppSpacing.space2),
                Expanded(
                  child: Text(
                    S.of(context).g_key_t_17,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.caption.copyWith(
                      fontWeight: FontWeight.w400,
                      color: subtitleColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (sponsored)
            Expanded(
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      data.formattedGasCost,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.caption.copyWith(
                        fontWeight: FontWeight.w400,
                        decoration: TextDecoration.lineThrough,
                        color: subtitleColor,
                      ),
                    ),
                  ),
                  SizedBox(width: AppSpacing.space2),
                  Flexible(
                    child: Text(
                      S.of(context).g_key_aa_free,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.bodySm.copyWith(
                        fontWeight: FontWeight.w600,
                        color: successColor,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            Flexible(
              child: Text(
                data.formattedGasCost,
                textAlign: TextAlign.end,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.bodySm.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColorTokens.of(context).textPrimary,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBatchOperationsSection(BuildContext context) {
    final c = AppColorTokens.of(context);
    final accentColor = c.brandOnTint;
    final ops = data.batchOperations!;

    return Container(
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).bgBase,
        borderRadius: AppRadius.brMd,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${S.of(context).g_key_aa_batch_operations} (${ops.length})',
            style: AppTypography.caption.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.space2),
          for (final (i, op) in ops.indexed)
            Padding(
              padding: EdgeInsets.only(top: AppSpacing.space2),
              child: Row(
                children: [
                  Container(
                    width: AppSpacing.space6,
                    height: AppSpacing.space6,
                    decoration: BoxDecoration(
                      color: c.brand.withAlpha(20),
                      borderRadius: AppRadius.brMd,
                    ),
                    child: Center(
                      child: Text(
                        '${i + 1}',
                        style: AppTypography.captionSm.copyWith(
                          fontWeight: FontWeight.w600,
                          color: accentColor,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: AppSpacing.space2),
                  Expanded(
                    child: Text(
                      op,
                      style: AppTypography.caption.copyWith(
                        fontWeight: FontWeight.w400,
                        color: c.textSubtitle,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
        ],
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
