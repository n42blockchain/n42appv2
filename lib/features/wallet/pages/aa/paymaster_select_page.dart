// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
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

  Color _themeColor(AppThemeKeys key) =>
      AppThemeUtils.getColorByKey(context, key.name);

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
              size: ScreenUtil().setWidth(28),
              color: _themeColor(AppThemeKeys.mainTextColor),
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
    final blueColor = _themeColor(AppThemeKeys.mainBlueColor);
    final supportedChains = PaymasterService.supportedChainSymbols;
    final isCurrentChainSupported = AAConfig.isChainSupported(_resolvedSymbol);

    return Container(
      margin: EdgeInsets.all(AppSpacing.space6),
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [blueColor.withAlpha(20), blueColor.withAlpha(5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppRadius.brMd,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.local_gas_station,
                size: ScreenUtil().setWidth(28),
                color: blueColor,
              ),
              SizedBox(width: AppSpacing.space4),
              Flexible(
                child: Text(
                  S.of(context).g_key_aa_gas_payment_options,
                  style: AppTypography.body.copyWith(
                    fontWeight: FontWeight.w600,
                    color: _themeColor(AppThemeKeys.mainTextColor),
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
              color: _themeColor(AppThemeKeys.itemSubtitleTextColor),
            ),
          ),
          SizedBox(height: AppSpacing.space4),
          // Chain coverage row
          Row(
            children: [
              Icon(
                isCurrentChainSupported ? Icons.check_circle : Icons.cancel,
                size: ScreenUtil().setWidth(20),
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
                    color: _themeColor(AppThemeKeys.itemSubtitleTextColor),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Spacer(),
              // Supported chain chips
              _buildChainChips(supportedChains, blueColor),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChainChips(List<String> chains, Color blueColor) {
    final currentSymbol = _resolvedSymbol.toUpperCase();

    return Row(
      children: chains.take(5).map((sym) {
        final isCurrent = sym.toUpperCase() == currentSymbol;
        return Container(
          margin: EdgeInsets.only(left: ScreenUtil().setWidth(4)),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.space2,
            vertical: AppSpacing.space2,
          ),
          decoration: BoxDecoration(
            color: isCurrent
                ? blueColor.withAlpha(30)
                : AppColorTokens.of(context).textTertiary.withAlpha(20),
            borderRadius: AppRadius.brSm,
            border: isCurrent
                ? Border.all(color: blueColor.withAlpha(80))
                : null,
          ),
          child: Text(
            sym,
            style: AppTypography.captionSm.copyWith(
              fontWeight: isCurrent ? FontWeight.w600 : FontWeight.normal,
              color: isCurrent
                  ? blueColor
                  : _themeColor(AppThemeKeys.itemSubtitleTextColor),
            ),
          ),
        );
      }).toList(),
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
              color: _themeColor(AppThemeKeys.itemSubtitleTextColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.space8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: ScreenUtil().setWidth(64),
              color: AppColorTokens.of(context).danger,
            ),
            SizedBox(height: AppSpacing.space4),
            Text(
              S.of(context).g_key_aa_paymaster_load_failed,
              style: AppTypography.body.copyWith(
                fontWeight: FontWeight.w600,
                color: _themeColor(AppThemeKeys.mainTextColor),
              ),
            ),
            SizedBox(height: AppSpacing.space6),
            ElevatedButton.icon(
              onPressed: _loadPaymasterOptions,
              icon: const Icon(Icons.refresh),
              label: Text(S.of(context).g_key_aa_paymaster_retry),
            ),
          ],
        ),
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
          padding: EdgeInsets.only(bottom: ScreenUtil().setWidth(12)),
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
        color: _themeColor(AppThemeKeys.itemBgColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(10),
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
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _confirm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColorTokens.of(context).brandFill,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
                  shape: RoundedRectangleBorder(borderRadius: AppRadius.brMd),
                ),
                child: Text(
                  S.of(context).g_key_78,
                  style: AppTypography.body.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedPreview() {
    final color = _getSelectedColor();
    return Container(
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        color: color.withAlpha(15),
        borderRadius: AppRadius.brMd,
        border: Border.all(color: color.withAlpha(30)),
      ),
      child: Row(
        children: [
          Icon(
            _getSelectedIcon(),
            size: ScreenUtil().setWidth(28),
            color: color,
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S.of(context).g_key_aa_selected,
                  style: AppTypography.captionSm.copyWith(
                    color: _themeColor(AppThemeKeys.itemSubtitleTextColor),
                  ),
                ),
                Text(
                  _getSelectedTitle(),
                  style: AppTypography.bodySm.copyWith(
                    fontWeight: FontWeight.w600,
                    color: _themeColor(AppThemeKeys.mainTextColor),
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
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space2,
        vertical: AppSpacing.space2,
      ),
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).success.withAlpha(30),
        borderRadius: AppRadius.brSm,
      ),
      child: Text(
        S.of(context).g_key_aa_free,
        style: AppTypography.captionSm.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColorTokens.of(context).success,
        ),
      ),
    );
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  Color _getSelectedColor() => switch (_selectedOption.type) {
    PaymasterType.none => _themeColor(AppThemeKeys.mainBlueColor),
    PaymasterType.sponsored => AppColorTokens.of(context).success,
    PaymasterType.erc20 => Colors.purple,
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
