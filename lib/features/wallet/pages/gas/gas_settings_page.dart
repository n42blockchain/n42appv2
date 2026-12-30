// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/models/gas_estimate_model.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/widgets/gas_selector_widget.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

/// Gas 设置页面
///
/// 允许用户选择 Gas 速度或自定义 Gas 参数
class GasSettingsPage extends StatefulWidget {
  /// Gas 估算数据
  final GasEstimateModel gasEstimate;

  /// 是否允许自定义
  final bool allowCustom;

  /// Rollup L1 data fee, shown on top of every speed's gas fee.
  final BigInt? l1DataFee;

  const GasSettingsPage({
    super.key,
    required this.gasEstimate,
    this.allowCustom = true,
    this.l1DataFee,
  });

  @override
  State<GasSettingsPage> createState() => _GasSettingsPageState();
}

class _GasSettingsPageState extends State<GasSettingsPage> {
  static final _numericFilter = FilteringTextInputFormatter.allow(
    RegExp(r'[\d.]'),
  );

  late GasEstimateModel _gasEstimate;
  late GasSpeed _selectedSpeed;
  bool _isCustomMode = false;

  final _gasLimitController = TextEditingController();
  final _gasPriceController = TextEditingController();
  final _maxPriorityFeeController = TextEditingController();
  final _maxFeeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Work on a copy: the caller signs with its own estimate, so leaving
    // without confirming must not change the speed it uses.
    final source = widget.gasEstimate;
    _gasEstimate = GasEstimateModel(
      supportsEIP1559: source.supportsEIP1559,
      slow: source.slow,
      standard: source.standard,
      fast: source.fast,
      baseFee: source.baseFee,
      gasLimit: source.gasLimit,
      chainSymbol: source.chainSymbol,
      decimals: source.decimals,
      unit: source.unit,
      selectedSpeed: source.selectedSpeed,
    );
    _selectedSpeed = _gasEstimate.selectedSpeed;
    _initControllers();
  }

  void _initControllers() {
    _gasLimitController.text = _gasEstimate.gasLimit.toString();

    final currentOption = _gasEstimate.currentOption;
    if (_gasEstimate.supportsEIP1559 && currentOption.eip1559 != null) {
      _maxPriorityFeeController.text = _formatGwei(
        currentOption.maxPriorityFeePerGas,
      );
      _maxFeeController.text = _formatGwei(currentOption.effectiveGasPrice);
    } else {
      _gasPriceController.text = _formatGwei(currentOption.effectiveGasPrice);
    }
  }

  @override
  void dispose() {
    _gasLimitController.dispose();
    _gasPriceController.dispose();
    _maxPriorityFeeController.dispose();
    _maxFeeController.dispose();
    super.dispose();
  }

  void _onSpeedChanged(GasSpeed speed) {
    setState(() {
      _selectedSpeed = speed;
      _gasEstimate.selectedSpeed = speed;
      _isCustomMode = false;
      _initControllers();
    });
  }

  void _onConfirm() {
    if (_isCustomMode) _applyCustomValues();
    Navigator.pop(context, _gasEstimate);
  }

  void _applyCustomValues() {
    final gasLimit =
        BigInt.tryParse(_gasLimitController.text) ?? _gasEstimate.gasLimit;

    final GasOption customOption;
    if (_gasEstimate.supportsEIP1559) {
      customOption = GasOption.eip1559(
        maxPriorityFeePerGas: _gweiToWei(_maxPriorityFeeController.text),
        maxFeePerGas: _gweiToWei(_maxFeeController.text),
        baseFee: _gasEstimate.baseFee ?? BigInt.zero,
        estimatedSeconds: 30,
      );
    } else {
      customOption = GasOption.legacy(
        gasPrice: _gweiToWei(_gasPriceController.text),
        estimatedSeconds: 60,
      );
    }

    _gasEstimate = GasEstimateModel(
      supportsEIP1559: _gasEstimate.supportsEIP1559,
      slow: _selectedSpeed == GasSpeed.slow ? customOption : _gasEstimate.slow,
      standard: _selectedSpeed == GasSpeed.standard
          ? customOption
          : _gasEstimate.standard,
      fast: _selectedSpeed == GasSpeed.fast ? customOption : _gasEstimate.fast,
      baseFee: _gasEstimate.baseFee,
      gasLimit: gasLimit,
      chainSymbol: _gasEstimate.chainSymbol,
      decimals: _gasEstimate.decimals,
      unit: _gasEstimate.unit,
      selectedSpeed: _selectedSpeed,
    );
  }

  BigInt _gweiToWei(String gwei) {
    try {
      final decimal = Decimal.parse(gwei);
      final wei = decimal * Decimal.fromInt(1000000000);
      return BigInt.parse(wei.floor().toString());
    } catch (e) {
      return BigInt.zero;
    }
  }

  String _formatGwei(BigInt wei) {
    final gwei = toGWei(wei.toString());
    return Decimal.parse(gwei.toString()).toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_gas_settings),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.space8,
                  AppSpacing.space4,
                  AppSpacing.space8,
                  AppSpacing.space12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildNetworkStatus(context),
                    SizedBox(height: AppSpacing.space8),
                    GasSelectorWidget(
                      gasEstimate: _gasEstimate,
                      extraFee: widget.l1DataFee,
                      onSpeedChanged: _onSpeedChanged,
                    ),
                    SizedBox(height: AppSpacing.space8),
                    if (widget.allowCustom) _buildCustomCard(context),
                  ],
                ),
              ),
            ),

            _buildConfirmButton(context),
          ],
        ),
      ),
    );
  }

  ({String text, Color color, IconData icon}) _resolveNetworkStatus(
    BuildContext context,
  ) {
    final baseFee = _gasEstimate.baseFee;
    final l10n = S.of(context);
    final c = AppColorTokens.of(context);
    if (baseFee == null) {
      return (
        text: l10n.g_key_gas_network_normal,
        color: c.success,
        icon: Icons.check_circle,
      );
    }
    final baseFeeGwei = baseFee ~/ GasConstants.gweiInWei;
    if (baseFeeGwei < BigInt.from(GasConstants.networkIdleThresholdGwei)) {
      return (
        text: l10n.g_key_gas_network_idle,
        color: c.success,
        icon: Icons.check_circle,
      );
    }
    if (baseFeeGwei < BigInt.from(GasConstants.networkBusyThresholdGwei)) {
      return (
        text: l10n.g_key_gas_network_normal,
        color: c.warning,
        icon: Icons.info,
      );
    }
    return (
      text: l10n.g_key_gas_network_busy,
      color: c.danger,
      icon: Icons.warning,
    );
  }

  Widget _buildNetworkStatus(BuildContext context) {
    final baseFee = _gasEstimate.baseFee;
    final status = _resolveNetworkStatus(context);

    return Row(
      children: [
        Icon(status.icon, color: status.color, size: AppSpacing.space8),
        SizedBox(width: AppSpacing.space2),
        Expanded(
          child: Wrap(
            spacing: AppSpacing.space4,
            children: [
              Text(
                status.text,
                // The icon keeps the status hue; the label stays readable.
                style: AppTypography.footnote.copyWith(
                  color: AppColorTokens.of(context).textPrimary,
                ),
              ),
              if (baseFee != null)
                Text(
                  S.of(context).g_ui_base_fee_value(_formatGwei(baseFee)),
                  style: AppTypography.footnote.copyWith(
                    color: AppColorTokens.of(context).textSecondary,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCustomCard(BuildContext context) {
    final l10n = S.of(context);
    final c = AppColorTokens.of(context);
    return AppCard(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.g_key_gas_custom,
                  style: AppTypography.headline.copyWith(color: c.textPrimary),
                ),
              ),
              Switch.adaptive(
                value: _isCustomMode,
                activeTrackColor: c.brand,
                onChanged: (value) => setState(() => _isCustomMode = value),
              ),
            ],
          ),
          if (_isCustomMode) ...[
            _buildInputField(
              label: l10n.g_key_101,
              controller: _gasLimitController,
            ),
            if (_gasEstimate.supportsEIP1559) ...[
              _buildInputField(
                label: l10n.g_key_gas_priority_fee,
                controller: _maxPriorityFeeController,
                unit: 'Gwei',
              ),
              _buildInputField(
                label: l10n.g_key_gas_max_fee,
                controller: _maxFeeController,
                unit: 'Gwei',
              ),
            ] else
              _buildInputField(
                label: l10n.g_key_t_17,
                controller: _gasPriceController,
                unit: 'Gwei',
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    String? unit,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space6),
      child: AppTextField(
        controller: controller,
        label: unit == null ? label : '$label ($unit)',
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [_numericFilter],
        onChanged: (_) => setState(() {}),
      ),
    );
  }

  Widget _buildConfirmButton(BuildContext context) {
    final totalFee = _calculateTotalFee() + (widget.l1DataFee ?? BigInt.zero);
    final formatted = toEther(totalFee.toString(), _gasEstimate.decimals);
    final c = AppColorTokens.of(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space8,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  S.of(context).g_key_t_16,
                  style: AppTypography.subheadline.copyWith(
                    color: c.textSecondary,
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Text(
                  '${Decimal.parse(formatted.toString())} ${_gasEstimate.unit}',
                  textAlign: TextAlign.end,
                  style: AppTypography.headline.copyWith(color: c.textPrimary),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space6),
          AppButton(label: S.of(context).g_key_78, onPressed: _onConfirm),
        ],
      ),
    );
  }

  BigInt _calculateTotalFee() {
    if (!_isCustomMode) return _gasEstimate.currentTotalFee;

    final gasLimit =
        BigInt.tryParse(_gasLimitController.text) ?? _gasEstimate.gasLimit;
    final controller = _gasEstimate.supportsEIP1559
        ? _maxFeeController
        : _gasPriceController;
    return gasLimit * _gweiToWei(controller.text);
  }
}
