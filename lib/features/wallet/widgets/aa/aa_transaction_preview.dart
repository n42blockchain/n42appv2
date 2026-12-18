// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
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

  Color _color(BuildContext context, AppThemeKeys key) =>
      AppColorTokens.resolve(context, key.name);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.space6),
      decoration: BoxDecoration(
        color: _color(context, AppThemeKeys.itemBgColor),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSpacing.space6),
        ),
      ),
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
                    color: _color(context, AppThemeKeys.mainTextColor),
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
    final blueColor = _color(context, AppThemeKeys.mainBlueColor);
    return Container(
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [blueColor.withAlpha(20), blueColor.withAlpha(5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppSpacing.space4),
      ),
      child: Column(
        children: [
          Text(
            S.of(context).g_key_44,
            style: AppTypography.caption.copyWith(
              fontWeight: FontWeight.w400,
              color: _color(context, AppThemeKeys.itemSubtitleTextColor),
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
                  color: _color(context, AppThemeKeys.mainTextColor),
                ),
              ),
              SizedBox(width: AppSpacing.space2),
              Padding(
                padding: EdgeInsets.only(bottom: AppSpacing.space2),
                child: Text(
                  data.tokenSymbol,
                  style: AppTypography.bodyStrong.copyWith(color: blueColor),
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
        color: _color(context, AppThemeKeys.backGroundColor).withAlpha(100),
        borderRadius: BorderRadius.circular(AppSpacing.space2),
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
              color: _color(context, AppThemeKeys.mainBlueColor),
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
    final subtitleColor = _color(context, AppThemeKeys.itemSubtitleTextColor);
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
                color: _color(context, AppThemeKeys.mainTextColor),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGasSection(BuildContext context) {
    final sponsored = data.isGasSponsored;
    final subtitleColor = _color(context, AppThemeKeys.itemSubtitleTextColor);
    final success = AppColorTokens.of(context).success;
    final bgFallback = _color(
      context,
      AppThemeKeys.backGroundColor,
    ).withAlpha(100);

    return Container(
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        color: sponsored ? success.withAlpha(20) : bgFallback,
        borderRadius: BorderRadius.circular(AppSpacing.space2),
        border: sponsored ? Border.all(color: success.withAlpha(40)) : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Icon(
                  Icons.local_gas_station,
                  size: AppSpacing.space6,
                  color: sponsored ? success : subtitleColor,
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
                        color: success,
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
                  color: _color(context, AppThemeKeys.mainTextColor),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBatchOperationsSection(BuildContext context) {
    final blueColor = _color(context, AppThemeKeys.mainBlueColor);
    final ops = data.batchOperations!;

    return Container(
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        color: _color(context, AppThemeKeys.backGroundColor).withAlpha(100),
        borderRadius: BorderRadius.circular(AppSpacing.space2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${S.of(context).g_key_aa_batch_operations} (${ops.length})',
            style: AppTypography.caption.copyWith(
              fontWeight: FontWeight.w600,
              color: _color(context, AppThemeKeys.mainTextColor),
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
                      color: blueColor.withAlpha(20),
                      borderRadius: BorderRadius.circular(AppSpacing.space2),
                    ),
                    child: Center(
                      child: Text(
                        '${i + 1}',
                        style: AppTypography.captionSm.copyWith(
                          fontWeight: FontWeight.w600,
                          color: blueColor,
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
                        color: _color(
                          context,
                          AppThemeKeys.itemSubtitleTextColor,
                        ),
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
    final buttonRadius = BorderRadius.circular(AppSpacing.space4);
    final buttonPadding = EdgeInsets.symmetric(vertical: AppSpacing.space4);
    final buttonTextStyle = AppTypography.bodyStrong;

    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: isLoading ? null : onCancel,
            style: OutlinedButton.styleFrom(
              padding: buttonPadding,
              shape: RoundedRectangleBorder(borderRadius: buttonRadius),
            ),
            child: Text(S.of(context).g_key_79, style: buttonTextStyle),
          ),
        ),
        SizedBox(width: AppSpacing.space4),
        Expanded(
          flex: 2,
          child: ElevatedButton(
            onPressed: isLoading ? null : onConfirm,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColorTokens.of(context).brandFill,
              foregroundColor: Colors.white,
              padding: buttonPadding,
              shape: RoundedRectangleBorder(borderRadius: buttonRadius),
            ),
            child: isLoading
                ? SizedBox(
                    width: AppSpacing.space6,
                    height: AppSpacing.space6,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation(Colors.white),
                    ),
                  )
                : Text(S.of(context).g_key_78, style: buttonTextStyle),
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
