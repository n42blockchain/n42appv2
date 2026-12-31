// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/models/non_evm_fee_model.dart';
import 'package:n42_wallet/features/wallet/widgets/non_evm_fee_selector.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

/// Non-EVM chain Gas settings page.
///
/// Allows the user to pick Slow/Standard/Fast tiers.
/// Editable chains (BTC UTXO etc.) also support custom sat/byte input.
///
/// Returns `NonEvmGasResult` via `Navigator.pop`.
class NonEvmGasSettingsPage extends StatefulWidget {
  final NonEvmFeeModel feeModel;

  const NonEvmGasSettingsPage({super.key, required this.feeModel});

  @override
  State<NonEvmGasSettingsPage> createState() => _NonEvmGasSettingsPageState();
}

class _NonEvmGasSettingsPageState extends State<NonEvmGasSettingsPage> {
  late NonEvmFeeModel _feeModel;
  bool _isCustom = false;
  final TextEditingController _customRateCtrl = TextEditingController();
  String _customRateError = '';

  @override
  void initState() {
    super.initState();
    _feeModel = NonEvmFeeModel(
      chainSymbol: widget.feeModel.chainSymbol,
      unit: widget.feeModel.unit,
      decimals: widget.feeModel.decimals,
      slow: widget.feeModel.slow,
      standard: widget.feeModel.standard,
      fast: widget.feeModel.fast,
      isEditable: widget.feeModel.isEditable,
      selectedSpeed: widget.feeModel.selectedSpeed,
    );
    if (_feeModel.isEditable) {
      _customRateCtrl.text = _feeModel.currentOption.feeRate?.toString() ?? '';
    }
  }

  @override
  void dispose() {
    _customRateCtrl.dispose();
    super.dispose();
  }

  void _onSpeedChanged(NonEvmFeeSpeed speed) {
    setState(() {
      _isCustom = false;
      _customRateError = '';
      if (_feeModel.isEditable) {
        _customRateCtrl.text = _getOption(speed).feeRate?.toString() ?? '';
      }
    });
  }

  NonEvmFeeOption _getOption(NonEvmFeeSpeed speed) => switch (speed) {
    NonEvmFeeSpeed.slow => _feeModel.slow,
    NonEvmFeeSpeed.standard => _feeModel.standard,
    NonEvmFeeSpeed.fast => _feeModel.fast,
  };

  void _validateCustomRate(String value) {
    final rate = int.tryParse(value);
    setState(() {
      _customRateError = (rate == null || rate <= 0)
          ? S.current.g_key_t_43
          : '';
    });
  }

  void _confirm() {
    if (_isCustom && _customRateError.isNotEmpty) return;

    Navigator.pop(
      context,
      NonEvmGasResult(
        feeModel: _feeModel,
        customFeeRate: _isCustom ? int.tryParse(_customRateCtrl.text) : null,
      ),
    );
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
                    NonEvmFeeSelector(
                      feeModel: _feeModel,
                      onSpeedChanged: _onSpeedChanged,
                    ),
                    if (_feeModel.isEditable) ...[
                      SizedBox(height: AppSpacing.space8),
                      _buildCustomRateSection(context),
                    ],
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.space8,
                AppSpacing.space4,
                AppSpacing.space8,
                AppSpacing.space8,
              ),
              child: AppButton(
                label: S.of(context).g_key_78,
                onPressed: _confirm,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomRateSection(BuildContext context) {
    final c = AppColorTokens.of(context);
    final feeRateUnit = _feeModel.currentOption.feeRateUnit ?? 'sat/byte';
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(
            controller: _customRateCtrl,
            label: '${S.of(context).g_key_gas_custom} ($feeRateUnit)',
            hint: S.of(context).g_key_t_43,
            errorText: _customRateError.isEmpty ? null : _customRateError,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            onChanged: (v) {
              _isCustom = v.isNotEmpty;
              _validateCustomRate(v);
            },
          ),
          SizedBox(height: AppSpacing.space4),
          Text(
            '${S.of(context).g_key_t_37}: '
            '${_feeModel.standard.feeRate ?? '—'} $feeRateUnit',
            style: AppTypography.footnote.copyWith(color: c.textSecondary),
          ),
        ],
      ),
    );
  }
}

/// Result returned from [NonEvmGasSettingsPage].
///
/// Callers should prefer [customFeeRate] (if non-null) over
/// [feeModel.currentOption.feeRate].
class NonEvmGasResult {
  final NonEvmFeeModel feeModel;
  final int? customFeeRate;

  int? get effectiveFeeRate => customFeeRate ?? feeModel.currentOption.feeRate;

  const NonEvmGasResult({required this.feeModel, this.customFeeRate});
}
