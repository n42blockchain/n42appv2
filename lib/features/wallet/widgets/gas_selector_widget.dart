// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/api/gas_tracker_api.dart';
import 'package:n42_wallet/features/wallet/models/gas_estimate_model.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/widgets/info_row.dart';
import 'package:n42_wallet/features/wallet/widgets/non_evm_fee_selector.dart';

/// Gas 选择器组件
///
/// 提供慢/标准/快三档 Gas 选择。Each choice leads with its total cost and
/// time; gas price and limit stay under "Details".
class GasSelectorWidget extends StatelessWidget {
  /// Gas 估算数据
  final GasEstimateModel gasEstimate;

  /// 选择改变回调；the caller owns the selection.
  final ValueChanged<GasSpeed> onSpeedChanged;

  /// Fee charged outside the gas market (rollup L1 data fee), added to the
  /// displayed total.
  final BigInt? extraFee;

  const GasSelectorWidget({
    super.key,
    required this.gasEstimate,
    required this.onSpeedChanged,
    this.extraFee,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FeeSpeedCard(
          children: [
            for (final (speed, label, option) in [
              (GasSpeed.slow, s.g_key_gas_slow, gasEstimate.slow),
              (GasSpeed.standard, s.g_key_gas_standard, gasEstimate.standard),
              (GasSpeed.fast, s.g_key_gas_fast, gasEstimate.fast),
            ])
              FeeSpeedTile(
                label: label,
                estimatedSeconds: option.estimatedSeconds,
                costText: _costText(option),
                selected: gasEstimate.selectedSpeed == speed,
                onTap: () => onSpeedChanged(speed),
              ),
          ],
        ),
        SizedBox(height: AppSpacing.space8),
        AppCard(
          padding: EdgeInsets.zero,
          child: Material(
            type: MaterialType.transparency,
            child: ExpansionTile(
              shape: const Border(),
              collapsedShape: const Border(),
              tilePadding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
              title: Text(
                s.g_key_aa_details,
                style: AppTypography.subheadline.copyWith(
                  color: AppColorTokens.of(context).textSecondary,
                ),
              ),
              children: _details(s),
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _details(S s) {
    final option = gasEstimate.currentOption;
    return [
      InfoRow(label: s.g_key_101, value: gasEstimate.gasLimit.toString()),
      if (gasEstimate.supportsEIP1559 && option.eip1559 != null) ...[
        InfoRow(
          label: s.g_key_gas_base_fee,
          value: gasEstimate.baseFee == null
              ? '—'
              : _formatGwei(gasEstimate.baseFee!),
        ),
        InfoRow(
          label: s.g_key_gas_priority_fee,
          value: _formatGwei(option.maxPriorityFeePerGas),
        ),
        InfoRow(
          label: s.g_key_gas_max_fee,
          value: _formatGwei(option.effectiveGasPrice),
        ),
      ] else
        InfoRow(
          label: s.g_key_t_17,
          value: _formatGwei(option.effectiveGasPrice),
        ),
    ];
  }

  String _costText(GasOption option) {
    final total =
        option.totalFee(gasEstimate.gasLimit) + (extraFee ?? BigInt.zero);
    final amount = toEther(total.toString(), gasEstimate.decimals);
    return '${Decimal.parse(amount.toString())} ${gasEstimate.unit}';
  }

  String _formatGwei(BigInt wei) =>
      '${Decimal.parse(toGWei(wei.toString()).toString())} Gwei';
}

/// 紧凑版 Gas 选择器（用于转账确认页面）
class GasSelectorCompact extends StatelessWidget {
  final GasEstimateModel gasEstimate;
  final VoidCallback? onTap;

  /// Fee charged outside the gas market, e.g. a rollup's L1 data fee, so the
  /// displayed total matches what the transaction actually costs.
  final BigInt? extraFee;

  /// Fiat value of the total fee.
  final String? fiatText;
  final bool hasError;

  const GasSelectorCompact({
    super.key,
    required this.gasEstimate,
    this.onTap,
    this.extraFee,
    this.fiatText,
    this.hasError = false,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final totalFee = gasEstimate.currentTotalFee + (extraFee ?? BigInt.zero);
    final formatted = Decimal.parse(
      toEther(totalFee.toString(), gasEstimate.decimals).toString(),
    );
    return NonEvmFeeCompact(
      feeText: '$formatted ${gasEstimate.unit}',
      fiatText: fiatText,
      speedLabel: switch (gasEstimate.selectedSpeed) {
        GasSpeed.slow => s.g_key_gas_slow,
        GasSpeed.standard => s.g_key_gas_standard,
        GasSpeed.fast => s.g_key_gas_fast,
      },
      estimatedTime: GasTrackerApi.formatEstimatedTime(
        gasEstimate.currentOption.estimatedSeconds,
      ),
      hasError: hasError,
      onTap: onTap,
    );
  }
}
