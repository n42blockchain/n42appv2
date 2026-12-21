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
              size: 14.0,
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
    final blueColor = AppColorTokens.of(context).brand;
    final supportedChains = PaymasterService.supportedChainSymbols;
    final isCurrentChainSupported = AAConfig.isChainSupported(_resolvedSymbol);

    return Padding(
      padding: EdgeInsets.all(AppSpacing.space6),
      child: AppCard(
        padding: EdgeInsets.all(AppSpacing.space4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.local_gas_station, size: 14.0, color: blueColor),
                SizedBox(width: AppSpacing.space4),
                Flexible(
                  child: Text(
                    S.of(context).g_key_aa_gas_payment_options,
                    style: AppTypography.body.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColorTokens.of(context).textPrimary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.space2),
            Text(
              S.of(context).g_key_aa_paymaster_description,
              style: AppTypography.caption.copyWith(
                color: AppColorTokens.of(context).textSubtitle,
              ),
            ),
            SizedBox(height: AppSpacing.space4),
            // Chain coverage row
            Row(
              children: [
                Icon(
                  isCurrentChainSupported ? Icons.check_circle : Icons.cancel,
                  size: 10.0,
                  color: isCurrentChainSupported
                      ? AppColorTokens.of(context).success
                      : AppColorTokens.of(context).danger,
                ),
                SizedBox(width: AppSpacing.space2),
                Flexible(
                  child: Text(
                    '${S.of(context).g_key_aa_paymaster_coverage}: '
                    '${supportedChains.length} ${S.of(context).g_key_aa_paymaster_chains_supported}',
                    style: AppTypography.caption.copyWith(
                      color: AppColorTokens.of(context).textSubtitle,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Flexible(
                  child: Wrap(
                    alignment: WrapAlignment.end,
                    spacing: AppSpacing.space2,
                    runSpacing: AppSpacing.space2,
                    children: [
                      for (final sym in supportedChains.take(5))
                        AppBadge(
                          label: sym,
                          tone:
                              sym.toUpperCase() == _resolvedSymbol.toUpperCase()
                              ? AppBadgeTone.brand
                              : AppBadgeTone.neutral,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ── States ────────────────────────────────────────────────────────────────

  Widget _buildLoading() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          SizedBox(height: AppSpacing.space4),
          Text(
            S.of(context).g_key_aa_paymaster_checking,
            style: AppTypography.caption.copyWith(
              color: AppColorTokens.of(context).textSubtitle,
            ),
          ),
        ],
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
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space6),
      itemCount: _availableOptions.length,
      itemBuilder: (context, index) {
        final option = _availableOptions[index];
        final isSelected = _optionsMatch(option, _selectedOption);
        return Padding(
          padding: EdgeInsets.only(bottom: 6.0),
          child: PaymasterOptionCard(
            option: option,
            isSelected: isSelected,
            onTap: () => _onOptionSelected(option),
          ),
        );
      },
    );
  }

  // ── Confirm button ────────────────────────────────────────────────────────

  Widget _buildConfirmButton() {
    return Container(
      padding: EdgeInsets.all(AppSpacing.space6),
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).bgSurface,
        boxShadow: [
          BoxShadow(
            color: AppColorTokens.shadow.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          children: [
            _buildSelectedPreview(),
            SizedBox(height: AppSpacing.space4),
            AppButton(label: S.of(context).g_key_78, onPressed: _confirm),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedPreview() {
    final color = _getSelectedColor();
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space4),
      child: Row(
        children: [
          Container(
            width: AppSpacing.space6,
            height: AppSpacing.space6,
            decoration: BoxDecoration(
              color: color.withAlpha(25),
              borderRadius: AppRadius.brMd,
            ),
            child: Icon(
              _getSelectedIcon(),
              size: AppSpacing.space6,
              color: color,
            ),
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S.of(context).g_key_aa_selected,
                  style: AppTypography.captionSm.copyWith(
                    color: AppColorTokens.of(context).textSubtitle,
                  ),
                ),
                Text(
                  _getSelectedTitle(),
                  style: AppTypography.bodySm.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColorTokens.of(context).textPrimary,
                  ),
                ),
              ],
            ),
          ),
          if (_selectedOption.type == PaymasterType.sponsored)
            _buildFreeBadge(),
        ],
      ),
    );
  }

  Widget _buildFreeBadge() {
    return AppBadge(
      label: S.of(context).g_key_aa_free,
      tone: AppBadgeTone.success,
    );
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  Color _getSelectedColor() => switch (_selectedOption.type) {
    PaymasterType.none => AppColorTokens.of(context).brand,
    PaymasterType.sponsored => AppColorTokens.of(context).success,
    PaymasterType.erc20 => AppColorTokens.of(context).info,
  };

  IconData _getSelectedIcon() => switch (_selectedOption.type) {
    PaymasterType.none => Icons.account_balance_wallet,
    PaymasterType.sponsored => Icons.card_giftcard,
    PaymasterType.erc20 => Icons.token,
  };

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
