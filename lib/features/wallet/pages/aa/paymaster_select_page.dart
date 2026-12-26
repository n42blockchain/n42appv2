// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/aa/core/aa_config.dart';
import 'package:n42_wallet/features/wallet/aa/paymaster/paymaster_service.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/paymaster_option_card.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

/// Paymaster 选择页面
///
/// 展示当前链支持的 Gas 支付方式：
/// - 自付 ETH
/// - 赞助（免费，Pimlico 验证可用性）
/// - ERC-20 代币（从 [AAConfig.chainErc20Tokens] 加载正确地址）
class PaymasterSelectPage extends StatefulWidget {
  final PaymasterOption currentOption;
  final int chainId;
  final String chainSymbol;
  @visibleForTesting
  final Future<List<PaymasterOption>> Function(int chainId, String symbol)?
  loadOptionsForTesting;

  const PaymasterSelectPage({
    super.key,
    required this.currentOption,
    required this.chainId,
    this.chainSymbol = '',
    @visibleForTesting this.loadOptionsForTesting,
  });

  @override
  State<PaymasterSelectPage> createState() => _PaymasterSelectPageState();
}

class _PaymasterSelectPageState extends State<PaymasterSelectPage> {
  int _loadRequestId = 0;
  late PaymasterOption _selectedOption;
  _LoadState _loadState = _LoadState.loading;
  List<PaymasterOption> _availableOptions = [];

  // ── Theme helpers ─────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _selectedOption = widget.currentOption;
    _loadPaymasterOptions();
  }

  @override
  void didUpdateWidget(covariant PaymasterSelectPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.chainId == widget.chainId &&
        oldWidget.chainSymbol == widget.chainSymbol) {
      return;
    }

    _selectedOption = widget.currentOption;
    _availableOptions = [];
    _loadState = _LoadState.loading;
    _loadPaymasterOptions(notifyLoading: false);
  }

  String get _resolvedSymbol => widget.chainSymbol.isNotEmpty
      ? widget.chainSymbol
      : _chainSymbolFromId(widget.chainId);

  Future<void> _loadPaymasterOptions({bool notifyLoading = true}) async {
    final requestId = ++_loadRequestId;
    if (notifyLoading) setState(() => _loadState = _LoadState.loading);
    try {
      final options =
          await (widget.loadOptionsForTesting?.call(
                widget.chainId,
                _resolvedSymbol,
              ) ??
              PaymasterService.loadOptions(
                chainId: widget.chainId,
                chainSymbol: _resolvedSymbol,
                apiKey: null,
              ));
      if (mounted && requestId == _loadRequestId) {
        setState(() {
          _availableOptions = options;
          _loadState = _LoadState.success;
          _selectedOption =
              _findMatchingOption(options, _selectedOption) ??
              PaymasterOption.none;
        });
      }
    } catch (e) {
      assert(() {
        AppLogger.w('PaymasterSelectPage', 'loadOptions error: $e');
        return true;
      }());
      if (mounted && requestId == _loadRequestId) {
        setState(() => _loadState = _LoadState.error);
      }
    }
  }

  /// Check if two paymaster options match (same type and, for erc20, same token).
  static bool _optionsMatch(PaymasterOption a, PaymasterOption b) {
    if (a.type != b.type) return false;
    return a.type != PaymasterType.erc20 || a.tokenSymbol == b.tokenSymbol;
  }

  /// Find the matching option after a reload (preserves user selection).
  PaymasterOption? _findMatchingOption(
    List<PaymasterOption> options,
    PaymasterOption current,
  ) {
    return options.where((o) => _optionsMatch(o, current)).firstOrNull;
  }

  void _onOptionSelected(PaymasterOption option) {
    if (!option.isAvailable) return;
    setState(() => _selectedOption = option);
  }

  void _confirm() => Navigator.pop(context, _selectedOption);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        text: S.of(context).g_key_aa_select_paymaster,
        actions: [
          IconButton(
            icon: Icon(
              Icons.refresh,
              color: AppColorTokens.of(context).textPrimary,
            ),
            onPressed: _loadPaymasterOptions,
            tooltip: S.of(context).g_key_aa_paymaster_retry,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildInfoSection(),
            Expanded(
              child: switch (_loadState) {
                _LoadState.loading => _buildLoading(),
                _LoadState.error => _buildError(),
                _LoadState.success => _buildOptionsList(),
              },
            ),
            if (_loadState == _LoadState.success) _buildConfirmButton(),
          ],
        ),
      ),
    );
  }

  // ── Info section ──────────────────────────────────────────────────────────

  Widget _buildInfoSection() {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final supported = AAConfig.isChainSupported(_resolvedSymbol);
    final tone = supported ? c.success : c.danger;

    return Padding(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionTitle(s.g_key_aa_gas_payment_options),
          Text(
            s.g_key_aa_paymaster_description,
            style: AppTypography.subheadline.copyWith(color: c.textSecondary),
          ),
          SizedBox(height: AppSpacing.space4),
          Row(
            children: [
              Icon(
                supported ? Icons.check_circle : Icons.cancel,
                size: 20,
                color: tone,
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Text(
                  '${s.g_key_aa_paymaster_coverage}: '
                  '${PaymasterService.supportedChainSymbols.length} '
                  '${s.g_key_aa_paymaster_chains_supported}',
                  style: AppTypography.footnote.copyWith(
                    color: c.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── States ────────────────────────────────────────────────────────────────

  Widget _buildLoading() {
    return Padding(
      padding: AppSpacing.pageHorizontal,
      child: Align(
        alignment: Alignment.topCenter,
        child: Semantics(
          label: S.of(context).g_key_aa_paymaster_checking,
          child: const SectionSkeleton(rows: 4),
        ),
      ),
    );
  }

  Widget _buildError() {
    return AppEmptyState(
      icon: Icons.error_outline,
      title: S.of(context).g_key_aa_paymaster_load_failed,
      action: AppButton(
        label: S.of(context).g_key_aa_paymaster_retry,
        icon: Icons.refresh,
        variant: AppButtonVariant.secondary,
        onPressed: _loadPaymasterOptions,
      ),
    );
  }

  Widget _buildOptionsList() {
    return SingleChildScrollView(
      padding: AppSpacing.pageHorizontal,
      child: SectionGroup(
        children: [
          for (final option in _availableOptions)
            PaymasterOptionCard(
              option: option,
              isSelected: _optionsMatch(option, _selectedOption),
              onTap: () => _onOptionSelected(option),
            ),
        ],
      ),
    );
  }

  // ── Confirm button ────────────────────────────────────────────────────────

  Widget _buildConfirmButton() {
    final c = AppColorTokens.of(context);
    return PageActionBar(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '${S.of(context).g_key_aa_selected}: ${_getSelectedTitle()}',
            textAlign: TextAlign.center,
            style: AppTypography.footnote.copyWith(color: c.textSecondary),
          ),
          SizedBox(height: AppSpacing.space4),
          AppButton(label: S.of(context).g_key_78, onPressed: _confirm),
        ],
      ),
    );
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  String _getSelectedTitle() => switch (_selectedOption.type) {
    PaymasterType.none => S.of(context).g_key_aa_pay_with_eth,
    PaymasterType.sponsored => S.of(context).g_key_aa_sponsored,
    PaymasterType.erc20 =>
      '${S.of(context).g_key_aa_pay_with} ${_selectedOption.tokenSymbol ?? 'Token'}',
  };

  static String _chainSymbolFromId(int chainId) =>
      AAConfig.chainIds.entries
          .where((e) => e.value == chainId)
          .map((e) => e.key)
          .firstOrNull ??
      '';
}

enum _LoadState { loading, success, error }
