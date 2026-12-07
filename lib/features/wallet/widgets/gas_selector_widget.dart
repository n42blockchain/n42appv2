// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/api/gas_tracker_api.dart';
import 'package:n42_wallet/features/wallet/models/gas_estimate_model.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';

/// Gas 选择器组件
///
/// 提供慢/标准/快三档 Gas 选择，支持 EIP-1559 和 Legacy 模式
class GasSelectorWidget extends StatefulWidget {
  /// Gas 估算数据
  final GasEstimateModel gasEstimate;

  /// 选择改变回调
  final ValueChanged<GasSpeed>? onSpeedChanged;

  /// 是否显示详细信息
  final bool showDetails;

  /// 是否可展开
  final bool expandable;

  /// 初始是否展开
  final bool initialExpanded;

  /// Fee charged outside the gas market (rollup L1 data fee), added to the
  /// displayed total.
  final BigInt? extraFee;

  const GasSelectorWidget({
    super.key,
    required this.gasEstimate,
    this.extraFee,
    this.onSpeedChanged,
    this.showDetails = true,
    this.expandable = true,
    this.initialExpanded = false,
  });

  @override
  State<GasSelectorWidget> createState() => _GasSelectorWidgetState();
}

class _GasSelectorWidgetState extends State<GasSelectorWidget> {
  late GasSpeed _selectedSpeed;
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _selectedSpeed = widget.gasEstimate.selectedSpeed;
    _isExpanded = widget.initialExpanded;
  }

  @override
  void didUpdateWidget(GasSelectorWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.gasEstimate != oldWidget.gasEstimate) {
      _selectedSpeed = widget.gasEstimate.selectedSpeed;
    }
  }

  void _onSpeedSelected(GasSpeed speed) {
    setState(() {
      _selectedSpeed = speed;
      widget.gasEstimate.selectedSpeed = speed;
    });
    widget.onSpeedChanged?.call(speed);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      // Material (not a decoration) so the header / option ink stays visible.
      child: Material(
        color: AppColorTokens.of(context).bgSurface,
        borderRadius: AppRadius.brMd,
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            _buildSpeedSelector(context),
            if (widget.showDetails && _isExpanded) _buildDetails(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final blueColor = AppColorTokens.of(context).brand;
    final mainText = AppColorTokens.of(context).textPrimary;
    final subtitleText = AppColorTokens.of(context).textSubtitle;

    return InkWell(
      onTap: widget.expandable
          ? () => setState(() => _isExpanded = !_isExpanded)
          : null,
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.space8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Row(
                children: [
                  Icon(
                    Icons.local_gas_station,
                    size: ScreenUtil().setWidth(40),
                    color: blueColor,
                  ),
                  SizedBox(width: AppSpacing.space4),
                  Flexible(
                    child: Text(
                      S.of(context).g_key_t_16, // Gas Fee
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.body.copyWith(
                        fontWeight: FontWeight.w600,
                        color: mainText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Text(
                  _formatTotalFee(),
                  style: AppTypography.body.copyWith(color: mainText),
                ),
                if (widget.expandable) ...[
                  SizedBox(width: AppSpacing.space2),
                  Icon(
                    _isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    size: ScreenUtil().setWidth(40),
                    color: subtitleText,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpeedSelector(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      child: Row(
        children: [
          _buildSpeedOption(
            context,
            GasSpeed.slow,
            S.of(context).g_key_gas_slow,
            Icons.snooze,
          ),
          SizedBox(width: AppSpacing.space4),
          _buildSpeedOption(
            context,
            GasSpeed.standard,
            S.of(context).g_key_gas_standard,
            Icons.speed,
          ),
          SizedBox(width: AppSpacing.space4),
          _buildSpeedOption(
            context,
            GasSpeed.fast,
            S.of(context).g_key_gas_fast,
            Icons.flash_on,
          ),
        ],
      ),
    );
  }

  Widget _buildSpeedOption(
    BuildContext context,
    GasSpeed speed,
    String label,
    IconData icon,
  ) {
    final isSelected = _selectedSpeed == speed;
    final option = _getOption(speed);
    final estimatedTime = GasTrackerApi.formatEstimatedTime(
      option.estimatedSeconds,
    );

    final blueColor = AppColorTokens.of(context).brand;
    final blueText = AppColorTokens.of(context).brandOnTint;
    final mainText = AppColorTokens.of(context).textPrimary;
    final subtitleText = AppColorTokens.of(context).textSubtitle;
    final dividerColor = AppColorTokens.of(context).border;

    return Expanded(
      child: Semantics(
        selected: isSelected,
        child: InkWell(
          onTap: () => _onSpeedSelected(speed),
          borderRadius: AppRadius.brMd,
          child: Container(
            padding: EdgeInsets.symmetric(
              vertical: AppSpacing.space4,
              horizontal: AppSpacing.space4,
            ),
            decoration: BoxDecoration(
              color: isSelected ? blueColor.withAlpha(25) : Colors.transparent,
              borderRadius: AppRadius.brMd,
              border: Border.all(
                color: isSelected ? blueColor : dividerColor,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Column(
              children: [
                Icon(
                  icon,
                  size: ScreenUtil().setWidth(36),
                  color: isSelected ? blueColor : subtitleText,
                ),
                SizedBox(height: AppSpacing.space2),
                Text(
                  label,
                  style: AppTypography.caption.copyWith(
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.normal,
                    color: isSelected ? blueText : mainText,
                  ),
                ),
                SizedBox(height: AppSpacing.space2),
                Text(
                  estimatedTime,
                  style: AppTypography.caption.copyWith(color: subtitleText),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetails(BuildContext context) {
    final currentOption = widget.gasEstimate.currentOption;
    final gasLimit = widget.gasEstimate.gasLimit;
    final s = S.of(context);
    final spacing = SizedBox(height: AppSpacing.space4);

    return Container(
      margin: EdgeInsets.all(AppSpacing.space8),
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).bgBase,
        borderRadius: AppRadius.brMd,
      ),
      child: Column(
        children: [
          _buildDetailRow(context, s.g_key_101, gasLimit.toString()),
          spacing,
          if (widget.gasEstimate.supportsEIP1559 &&
              currentOption.eip1559 != null) ...[
            _buildDetailRow(
              context,
              s.g_key_gas_base_fee,
              '${_formatGwei(widget.gasEstimate.baseFee ?? BigInt.zero)} Gwei',
            ),
            spacing,
            _buildDetailRow(
              context,
              s.g_key_gas_priority_fee,
              '${_formatGwei(currentOption.maxPriorityFeePerGas)} Gwei',
            ),
            spacing,
            _buildDetailRow(
              context,
              s.g_key_gas_max_fee,
              '${_formatGwei(currentOption.effectiveGasPrice)} Gwei',
            ),
          ] else ...[
            _buildDetailRow(
              context,
              s.g_key_t_17,
              '${_formatGwei(currentOption.effectiveGasPrice)} Gwei',
            ),
          ],
          spacing,
          const Divider(height: 1),
          spacing,
          _buildDetailRow(
            context,
            s.g_key_t_16,
            _formatTotalFee(),
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(
    BuildContext context,
    String label,
    String value, {
    bool isTotal = false,
  }) {
    final subtitleText = AppColorTokens.of(context).textSubtitle;
    final valueColor = isTotal
        ? AppColorTokens.of(context).brand
        : AppColorTokens.of(context).textPrimary;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.bodySm.copyWith(color: subtitleText),
          ),
        ),
        Text(
          value,
          style: AppTypography.bodySm.copyWith(
            fontWeight: isTotal ? FontWeight.w600 : FontWeight.normal,
            color: valueColor,
          ),
        ),
      ],
    );
  }

  GasOption _getOption(GasSpeed speed) {
    switch (speed) {
      case GasSpeed.slow:
        return widget.gasEstimate.slow;
      case GasSpeed.standard:
        return widget.gasEstimate.standard;
      case GasSpeed.fast:
        return widget.gasEstimate.fast;
    }
  }

  String _formatTotalFee() {
    final totalFee =
        widget.gasEstimate.currentTotalFee + (widget.extraFee ?? BigInt.zero);
    final decimals = widget.gasEstimate.decimals;
    final unit = widget.gasEstimate.unit;
    final formatted = toEther(totalFee.toString(), decimals);
    return '${Decimal.parse(formatted.toString())} $unit';
  }

  String _formatGwei(BigInt wei) {
    return Decimal.parse(toGWei(wei.toString()).toString()).toString();
  }
}

/// 紧凑版 Gas 选择器（用于转账确认页面）
class GasSelectorCompact extends StatelessWidget {
  final GasEstimateModel gasEstimate;
  final VoidCallback? onTap;

  /// Fee charged outside the gas market, e.g. a rollup's L1 data fee, so the
  /// displayed total matches what the transaction actually costs.
  final BigInt? extraFee;

  const GasSelectorCompact({
    super.key,
    required this.gasEstimate,
    this.onTap,
    this.extraFee,
  });

  @override
  Widget build(BuildContext context) {
    final currentOption = gasEstimate.currentOption;
    final totalFee = gasEstimate.currentTotalFee + (extraFee ?? BigInt.zero);
    final decimals = gasEstimate.decimals;
    final unit = gasEstimate.unit;
    final formatted = Decimal.parse(
      toEther(totalFee.toString(), decimals).toString(),
    );
    final estimatedTime = GasTrackerApi.formatEstimatedTime(
      currentOption.estimatedSeconds,
    );
    final feeText = '$formatted $unit';

    final blueColor = AppColorTokens.of(context).brand;
    final mainText = AppColorTokens.of(context).textPrimary;
    final subtitleText = AppColorTokens.of(context).textSubtitle;

    // The card color sits on a Material so the press ink is visible.
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      child: Material(
        color: AppColorTokens.of(context).bgSurface,
        borderRadius: AppRadius.brMd,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.brMd,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space8,
              vertical: AppSpacing.space4,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 左侧可以收缩：长金额不再把速度标签/编辑图标挤出卡片。
                Flexible(
                  flex: 1,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.local_gas_station,
                        size: ScreenUtil().setWidth(36),
                        color: blueColor,
                      ),
                      SizedBox(width: AppSpacing.space4),
                      Flexible(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              _getSpeedLabel(
                                context,
                                gasEstimate.selectedSpeed,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.body.copyWith(
                                fontWeight: FontWeight.w600,
                                color: mainText,
                              ),
                            ),
                            Text(
                              estimatedTime,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.caption.copyWith(
                                color: subtitleText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                // 金额优先占用剩余空间，最多两行；超长时省略号兜底，
                // 完整数字仍可通过长按提示查看，点击编辑进入费用设置。
                Flexible(
                  flex: 2,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Flexible(
                        child: Tooltip(
                          message: feeText,
                          child: Text(
                            feeText,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.end,
                            style: AppTypography.body.copyWith(color: mainText),
                          ),
                        ),
                      ),
                      if (onTap != null) ...[
                        SizedBox(width: AppSpacing.space2),
                        Icon(
                          Icons.edit,
                          size: ScreenUtil().setWidth(32),
                          color: blueColor,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getSpeedLabel(BuildContext context, GasSpeed speed) {
    switch (speed) {
      case GasSpeed.slow:
        return S.of(context).g_key_gas_slow;
      case GasSpeed.standard:
        return S.of(context).g_key_gas_standard;
      case GasSpeed.fast:
        return S.of(context).g_key_gas_fast;
    }
  }
}
