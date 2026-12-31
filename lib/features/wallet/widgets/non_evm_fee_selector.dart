// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/api/gas_tracker_api.dart';
import 'package:n42_wallet/features/wallet/models/non_evm_fee_model.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/widgets/info_row.dart';

// ─── 紧凑费用行（用于发送页面，统一非 EVM 链的手续费展示）──────────────────

/// 非 EVM 链费用紧凑行
///
/// 固定费用链（SOL/DOT/XRP 等）：只读，无 edit 图标
/// 可编辑费用链（BTC/LTC 等）：右侧显示 edit 图标，[onTap] 打开设置页
class NonEvmFeeCompact extends StatelessWidget {
  /// 格式化后的费用字符串，如 "0.000005 SOL" 或 "0.00001 BTC"
  final String feeText;

  /// Fiat value of the fee, e.g. "≈ $0.12".
  final String? fiatText;

  /// 标签，默认为 g_key_t_16（"Max gas fee"）
  final String? label;

  /// 对可编辑链：当前速度标签（"Standard"）
  final String? speedLabel;

  /// 估计确认时间，如 "~30min"
  final String? estimatedTime;

  /// 可选费率说明，如 "10 sat/byte"
  final String? rateText;

  /// 费用是否超出余额（红色警告）
  final bool hasError;

  /// 点击回调（null 时不可点击，固定费用链）
  final VoidCallback? onTap;

  const NonEvmFeeCompact({
    super.key,
    required this.feeText,
    this.fiatText,
    this.label,
    this.speedLabel,
    this.estimatedTime,
    this.rateText,
    this.hasError = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final captionStyle = AppTypography.footnote.copyWith(
      color: c.textSecondary,
    );
    final captions = [speedLabel, estimatedTime, rateText].whereType<String>();

    // The surrounding card paints the surface; this only carries the ink.
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: BoxConstraints(minHeight: AppTouch.target),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.space8,
            vertical: AppSpacing.space4,
          ),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      label ?? S.of(context).g_key_t_16,
                      style: AppTypography.subheadline.copyWith(
                        color: c.textSecondary,
                      ),
                    ),
                    if (captions.isNotEmpty)
                      Wrap(
                        spacing: AppSpacing.space4,
                        children: [
                          for (final text in captions)
                            Text(text, style: captionStyle),
                        ],
                      ),
                  ],
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              // 金额最多两行，超长省略号兜底；长按可查看完整数字。
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Tooltip(
                      message: feeText,
                      child: Text(
                        feeText,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                        style: AppTypography.headline.copyWith(
                          color: hasError ? c.danger : c.textPrimary,
                        ),
                      ),
                    ),
                    if (fiatText != null) Text(fiatText!, style: captionStyle),
                  ],
                ),
              ),
              if (onTap != null) ...[
                SizedBox(width: AppSpacing.space4),
                Icon(
                  Icons.edit_outlined,
                  size: AppSpacing.space8,
                  color: c.brand,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// One speed choice: what it costs and how long it takes.
class FeeSpeedTile extends StatelessWidget {
  const FeeSpeedTile({
    super.key,
    required this.label,
    required this.estimatedSeconds,
    required this.costText,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final int estimatedSeconds;
  final String costText;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Semantics(
      selected: selected,
      child: Material(
        color: selected ? c.brandSubtle : Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space8,
              vertical: AppSpacing.space6,
            ),
            child: Row(
              children: [
                Icon(
                  selected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  size: AppSpacing.space12,
                  color: selected ? c.brand : c.textTertiary,
                ),
                SizedBox(width: AppSpacing.space6),
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: AppTypography.headline.copyWith(
                          color: c.textPrimary,
                        ),
                      ),
                      Text(
                        GasTrackerApi.formatEstimatedTime(estimatedSeconds),
                        style: AppTypography.footnote.copyWith(
                          color: c.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                Expanded(
                  flex: 3,
                  child: Tooltip(
                    message: costText,
                    child: Text(
                      costText,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.end,
                      style: AppTypography.subheadline.copyWith(
                        color: c.textPrimary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Card holding the three speed choices.
class FeeSpeedCard extends StatelessWidget {
  const FeeSpeedCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: AppRadius.brXl,
    child: AppCard(
      padding: EdgeInsets.zero,
      child: Column(children: children),
    ),
  );
}

// ─── 三档速度选择器（用于 NonEvmGasSettingsPage 内部）──────────────────────

/// 非 EVM 速度选择器 Widget（Slow / Standard / Fast）
class NonEvmFeeSelector extends StatefulWidget {
  final NonEvmFeeModel feeModel;
  final ValueChanged<NonEvmFeeSpeed> onSpeedChanged;
  final bool showDetails;

  const NonEvmFeeSelector({
    super.key,
    required this.feeModel,
    required this.onSpeedChanged,
    this.showDetails = true,
  });

  @override
  State<NonEvmFeeSelector> createState() => _NonEvmFeeSelectorState();
}

class _NonEvmFeeSelectorState extends State<NonEvmFeeSelector> {
  late NonEvmFeeSpeed _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.feeModel.selectedSpeed;
  }

  @override
  void didUpdateWidget(covariant NonEvmFeeSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.feeModel != widget.feeModel ||
        oldWidget.feeModel.selectedSpeed != widget.feeModel.selectedSpeed) {
      _selected = widget.feeModel.selectedSpeed;
    }
  }

  void _onTap(NonEvmFeeSpeed speed) {
    setState(() {
      _selected = speed;
      widget.feeModel.selectedSpeed = speed;
    });
    widget.onSpeedChanged(speed);
  }

  String _costText(NonEvmFeeOption option) {
    final amount = Decimal.parse(
      toEther(option.fee.toString(), widget.feeModel.decimals).toString(),
    );
    return '$amount ${widget.feeModel.unit}';
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final model = widget.feeModel;
    final option = model.currentOption;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FeeSpeedCard(
          children: [
            for (final (speed, label, value) in [
              (NonEvmFeeSpeed.slow, s.g_key_gas_slow, model.slow),
              (NonEvmFeeSpeed.standard, s.g_key_gas_standard, model.standard),
              (NonEvmFeeSpeed.fast, s.g_key_gas_fast, model.fast),
            ])
              FeeSpeedTile(
                label: label,
                estimatedSeconds: value.estimatedSeconds,
                costText: _costText(value),
                selected: _selected == speed,
                onTap: () => _onTap(speed),
              ),
          ],
        ),
        if (widget.showDetails && option.feeRate != null) ...[
          SizedBox(height: AppSpacing.space8),
          AppCard(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
            child: InfoRow(
              label: s.g_key_t_17,
              value: '${option.feeRate} ${option.feeRateUnit ?? 'sat/byte'}',
            ),
          ),
        ],
      ],
    );
  }
}
