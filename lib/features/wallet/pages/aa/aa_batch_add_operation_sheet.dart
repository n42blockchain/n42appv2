// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/utils/feature_address_utils.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/batch_operation_item.dart';

class AddOperationSheet extends StatefulWidget {
  final ValueChanged<BatchOperation> onAdd;

  /// Reads the contract's own decimals. The same symbol has different decimals
  /// on different chains (USDT: 6 on Ethereum, 18 on BSC), so never guess.
  final Future<int?> Function(String tokenAddress) loadDecimals;

  const AddOperationSheet({
    super.key,
    required this.onAdd,
    required this.loadDecimals,
  });

  @override
  State<AddOperationSheet> createState() => _AddOperationSheetState();
}

class _AddOperationSheetState extends State<AddOperationSheet> {
  final _toController = TextEditingController();
  final _amountController = TextEditingController();
  final _tokenAddressController = TextEditingController();
  final _calldataController = TextEditingController();

  BatchOperationType _selectedType = BatchOperationType.transfer;
  String _selectedToken = 'ETH';
  String? _toError;
  String? _amountError;
  String? _tokenAddressError;
  String? _calldataError;
  bool _adding = false;

  static const _ethLikeTokens = ['ETH', 'BNB', 'MATIC', 'AVAX', 'ARB'];
  @override
  void dispose() {
    _toController.dispose();
    _amountController.dispose();
    _tokenAddressController.dispose();
    _calldataController.dispose();
    super.dispose();
  }

  bool _validateInputs() {
    setState(() {
      _toError = null;
      _amountError = null;
      _tokenAddressError = null;
      _calldataError = null;
    });

    bool valid = true;

    if (!FeatureAddressUtils.isValidEvmAddress(_toController.text.trim())) {
      setState(() => _toError = S.of(context).g_key_t_50);
      valid = false;
    }

    if (_selectedType == BatchOperationType.custom &&
        _calldataController.text.trim().isEmpty) {
      setState(() => _calldataError = S.of(context).g_ui3_calldata_required);
      valid = false;
    }

    if (_selectedType == BatchOperationType.transfer ||
        _selectedType == BatchOperationType.approve) {
      final amount = Decimal.tryParse(_amountController.text.trim());
      if (amount == null || amount <= Decimal.zero) {
        setState(() => _amountError = S.of(context).g_key_134);
        valid = false;
      }
    }

    final needsTokenAddress =
        _selectedType == BatchOperationType.approve ||
        (_selectedType == BatchOperationType.transfer &&
            !_ethLikeTokens.contains(_selectedToken));
    if (needsTokenAddress) {
      final tokenAddress = _tokenAddressController.text.trim();
      if (tokenAddress.isEmpty) {
        setState(
          () =>
              _tokenAddressError = S.of(context).g_ui3_token_contract_required,
        );
        valid = false;
      } else if (!FeatureAddressUtils.isValidEvmAddress(tokenAddress)) {
        setState(
          () => _tokenAddressError = S.of(context).g_ui3_token_contract_invalid,
        );
        valid = false;
      }
    }

    return valid;
  }

  Future<void> _add() async {
    if (_adding || !_validateInputs()) return;

    final to = _toController.text.trim();
    final type = _selectedType;
    final token = _selectedToken;
    final tokenAddress = _tokenAddressController.text.trim();
    final customData = _calldataController.text.trim();
    final amount =
        Decimal.tryParse(_amountController.text.trim()) ?? Decimal.zero;
    final isCustom = type == BatchOperationType.custom;

    final isErc20 =
        type == BatchOperationType.transfer &&
        !_ethLikeTokens.contains(token) &&
        tokenAddress.isNotEmpty;

    final needsTokenAddress = isErc20 || type == BatchOperationType.approve;

    var decimals = 18;
    if (needsTokenAddress) {
      setState(() => _adding = true);
      final loaded = await widget.loadDecimals(tokenAddress);
      if (!mounted) return;
      setState(() => _adding = false);
      if (loaded == null) {
        setState(
          () => _tokenAddressError = S.of(context).g_ui3_token_contract_invalid,
        );
        return;
      }
      decimals = loaded;
    }
    if (!isCustom && amount.scale > decimals) {
      setState(() => _amountError = S.of(context).g_key_134);
      return;
    }

    final operation = BatchOperation(
      type: type,
      targetAddress: to,
      tokenSymbol: isCustom ? null : token,
      tokenAddress: needsTokenAddress ? tokenAddress : null,
      amount: isCustom ? null : amount.shift(decimals).toBigInt(),
      decimals: isCustom ? null : decimals,
      customData: isCustom ? customData : null,
    );

    widget.onAdd(operation);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.space8),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                S.of(context).g_key_aa_add_operation,
                style: AppTypography.headline.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColorTokens.of(context).textPrimary,
                ),
              ),
              SizedBox(height: AppSpacing.space8),
              _buildTypeSelector(context),
              SizedBox(height: AppSpacing.space8),
              AppTextField(
                controller: _toController,
                label: S.of(context).g_key_38,
                hint: '0x...',
                errorText: _toError,
                onChanged: (_) => setState(() => _toError = null),
              ),
              SizedBox(height: AppSpacing.space8),
              if (_selectedType != BatchOperationType.custom) ...[
                _buildTokenSelector(context),
                SizedBox(height: AppSpacing.space8),
                if (!_ethLikeTokens.contains(_selectedToken) ||
                    _selectedType == BatchOperationType.approve) ...[
                  AppTextField(
                    controller: _tokenAddressController,
                    label: S.of(context).g_ui_token_contract_hint,
                    hint: '0x...',
                    errorText: _tokenAddressError,
                    onChanged: (_) => setState(() => _tokenAddressError = null),
                  ),
                  SizedBox(height: AppSpacing.space8),
                ],
                AppTextField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  label: S.of(context).g_key_44,
                  hint: '0.0',
                  suffix: Padding(
                    padding: EdgeInsets.only(right: AppSpacing.space4),
                    child: Text(_selectedToken),
                  ),
                  errorText: _amountError,
                  onChanged: (_) => setState(() => _amountError = null),
                ),
              ],
              if (_selectedType == BatchOperationType.custom) ...[
                AppTextField(
                  controller: _calldataController,
                  label: S.of(context).g_ui_calldata_hex,
                  hint: '0x...',
                  errorText: _calldataError,
                  onChanged: (_) => setState(() => _calldataError = null),
                ),
              ],
              SizedBox(height: AppSpacing.space6),
              AppButton(
                label: S.of(context).g_key_159,
                loading: _adding,
                onPressed: _add,
              ),
              SizedBox(height: AppSpacing.space8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTypeSelector(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).g_key_nft_type,
          style: AppTypography.subheadline.copyWith(
            color: AppColorTokens.of(context).textSecondary,
          ),
        ),
        SizedBox(height: AppSpacing.space2),
        Wrap(
          spacing: AppSpacing.space4,
          runSpacing: AppSpacing.space4,
          children: BatchOperationType.values.map((type) {
            final isSelected = _selectedType == type;
            return AppFilterChip(
              label: _typeName(context, type),
              selected: isSelected,
              onSelected: (_) => setState(() => _selectedType = type),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildTokenSelector(BuildContext context) {
    const tokens = ['ETH', 'USDT', 'USDC', 'DAI', 'WBTC'];
    return DropdownButtonFormField<String>(
      initialValue: _selectedToken,
      decoration: InputDecoration(
        labelText: S.of(context).g_ui3_token,
        border: OutlineInputBorder(borderRadius: AppRadius.brLg),
      ),
      items: tokens
          .map((t) => DropdownMenuItem(value: t, child: Text(t)))
          .toList(),
      onChanged: (v) {
        if (v != null) setState(() => _selectedToken = v);
      },
    );
  }

  String _typeName(BuildContext context, BatchOperationType type) =>
      switch (type) {
        BatchOperationType.transfer => S.of(context).g_key_37,
        BatchOperationType.approve => S.of(context).g_key_aa_approve,
        BatchOperationType.swap => S.of(context).g_swap_key_35,
        BatchOperationType.custom => S.of(context).g_key_aa_custom,
      };
}
