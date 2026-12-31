// Copyright 2021-2026 N42 Inc. All rights reserved.

import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:n42_wallet/core/security/address_label_service.dart';
import 'package:n42_wallet/core/security/signature_decoder.dart';
import 'package:n42_wallet/core/security/tx_risk_analyzer.dart';
import 'package:n42_wallet/core/security/tx_simulation_result.dart';
import 'package:n42_wallet/features/wallet/services/tx_simulation_service.dart';
import 'package:n42_wallet/features/wallet/api/chain_data_enhanced_api.dart';
import 'package:n42_wallet/features/wallet/utils/decimal_amount.dart';
import 'package:n42_wallet/core/security/dapp_security_service.dart';
import 'package:n42_wallet/features/widgets/dapp_security_badge.dart';
import 'package:n42_wallet/features/wallet_connect/provider/wallet_connect_provider.dart';
import 'package:n42_wallet/features/wallet_connect/widgets/tx_risk_banner_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:n42_wallet/features/widgets/signing_payload_details.dart';
import 'package:n42_wallet/features/widgets/tx_simulation_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:n42_wallet/features/wallet_connect/presentation/providers/wallet_connect_providers.dart';
import 'package:reown_walletkit/reown_walletkit.dart' as wallet_connect;
import 'package:n42_wallet/generated/l10n.dart';

/// Local risk analysis of a request: a pure function, no I/O.
TxRiskAnalysis? walletConnectRiskAnalysis(Map<String, dynamic> request) {
  final data = request['data'] as String?;
  if (request['signType'] == 'transaction') {
    return TxRiskAnalyzer.analyze(
      calldata: data,
      ethValue: request['value'] as String?,
      toAddress: request['to'] as String?,
    );
  }
  return switch (request['method']) {
    'eth_signTypedData' || 'eth_signTypedData_v3' || 'eth_signTypedData_v4' =>
      TxRiskAnalyzer.analyzeTypedData(data) ??
          TxRiskAnalyzer.unavailableTypedPreview,
    'personal_sign' => SignatureDecoder.decodePersonalSign(
      data ?? '',
    ).toRiskAnalysis(),
    _ => null,
  };
}

/// Parse a quantity the way signing does (hex with 0x, else decimal), returning null
/// if the string is absent, zero, or unparseable.
BigInt? _parseHexValue(dynamic raw) {
  if (raw == null) return null;
  final s = raw.toString();
  if (s.isEmpty || s == '0x' || s == '0x0' || s == '0') return null;
  try {
    final hex = s.toLowerCase().startsWith('0x');
    final v = BigInt.parse(hex ? s.substring(2) : s, radix: hex ? 16 : 10);
    return v > BigInt.zero ? v : null;
  } catch (_) {
    return null;
  }
}

/// Native coins sent along with an EVM contract call, or null. The risk banner
/// only names the amount of a plain transfer.
String? walletConnectCallAmount(Map<String, dynamic> request) {
  final value = _parseHexValue(request['value']);
  final data = request['data']?.toString() ?? '';
  if (value == null || data.isEmpty || data == '0x') return null;
  return bigIntToDecimalString(value, 18);
}

/// WalletConnect signing confirmation bottom sheet.
///
/// Shows a risk analysis banner and an on-chain simulation result above the
/// approve/reject buttons for all transaction requests. For typed-data
/// (EIP-712) requests, detects Permit patterns and surfaces appropriate warnings.
class WalletConnectAlertWidget extends ConsumerStatefulWidget {
  final wallet_connect.PairingMetadata metadata;
  final Map<String, dynamic> actionDataMap;

  const WalletConnectAlertWidget(
    this.metadata,
    this.actionDataMap, {
    super.key,
  });

  @override
  ConsumerState<WalletConnectAlertWidget> createState() =>
      _WalletConnectAlertWidgetState();
}

class _WalletConnectAlertWidgetState
    extends ConsumerState<WalletConnectAlertWidget> {
  late final CompleteMetric _finishRequest;

  @override
  void dispose() {
    _finishRequest(ProductResult.cancelled);
    super.dispose();
  }

  TxSimulationResult _simResult = TxSimulationResult.simulating();
  ContractCreatorInfo? _contractCreatorInfo;
  AddressLabel? _toAddressLabel;

  @override
  void initState() {
    super.initState();
    _finishRequest = LocalAnalytics.instance.start(ProductMetric.wcRequest);
    if (widget.actionDataMap['signType'] == 'transaction') {
      _runSimulation();
      _fetchContractCreatorInfo();
    } else {
      _simResult = TxSimulationResult.unavailable();
    }
    _checkAddressLabels();
  }

  Future<void> _fetchContractCreatorInfo() async {
    final toAddr = widget.actionDataMap['to'] as String? ?? '';
    final coinType = widget.actionDataMap['coinType'] as String? ?? '';
    if (toAddr.isEmpty || coinType.isEmpty) return;

    final chain = _coinTypeToChain(coinType);
    if (chain == null) return;

    final info = await const ChainDataEnhancedApi().getContractCreator(
      chain,
      toAddr,
    );
    if (mounted && info != null && (info.creatorAddress?.isNotEmpty ?? false)) {
      setState(() => _contractCreatorInfo = info);
    }
  }

  void _checkAddressLabels() {
    final toAddr = widget.actionDataMap['to'] as String? ?? '';
    if (toAddr.isNotEmpty) {
      _toAddressLabel = AddressLabelService.getLabel(toAddr);
    }
  }

  static String? _coinTypeToChain(String coinType) =>
      switch (coinType.toUpperCase()) {
        'ETH' || 'N' => 'eth',
        'BNB' => 'bnb',
        'BASE' => 'base',
        'TRX' => 'trx',
        _ => null,
      };

  Future<void> _runSimulation() async {
    final coinType = widget.actionDataMap['coinType'] as String? ?? '';
    if (coinType.isEmpty) {
      if (mounted) {
        setState(() => _simResult = TxSimulationResult.unavailable());
      }
      return;
    }

    final result = await TxSimulationService.simulate(
      coinType: coinType,
      from: widget.actionDataMap['from'] as String? ?? '',
      to: widget.actionDataMap['to'] as String? ?? '',
      data: widget.actionDataMap['data'] as String? ?? '0x',
      value: _parseHexValue(widget.actionDataMap['value']),
      isTest: widget.actionDataMap['isTest'] == true,
    );

    if (mounted) setState(() => _simResult = result);
  }

  @override
  Widget build(BuildContext context) {
    final isTransaction = widget.actionDataMap['signType'] == 'transaction';
    final data = widget.actionDataMap['data'] as String?;

    final riskAnalysis = walletConnectRiskAnalysis(widget.actionDataMap);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // ── DApp metadata header ─────────────────────────────────────────────
        _buildHeader(context),

        // ── Section title ────────────────────────────────────────────────────
        _buildTitle(context, isTransaction),

        // ── Scrollable content ───────────────────────────────────────────────
        Flexible(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Risk first, then who is involved, then the raw request.
                if (riskAnalysis != null)
                  TxRiskBannerWidget(analysis: riskAnalysis),

                // Address label + contract creator info
                _buildSecurityInsights(context),

                // Simulation card — only for transactions
                if (isTransaction) TxSimulationCard(result: _simResult),

                // Data rows
                if (isTransaction)
                  _buildTransactionRows(context)
                else
                  _buildMessageRows(context),
                if (data != null && data.isNotEmpty && data != '0x')
                  SigningPayloadDetails(payload: data),
              ],
            ),
          ),
        ),

        // ── Action buttons — always visible at bottom ─────────────────────────
        _buildActionButtons(context, isTransaction),
      ],
    );
  }

  // ── Header ──────────────────────────────────────────────────────────────────

  Widget _buildHeader(BuildContext context) {
    final c = AppColorTokens.of(context);
    final url = widget.metadata.url;
    final host = Uri.tryParse(url)?.host ?? '';
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space6,
      ),
      child: Row(
        children: [
          ClipOval(
            child: ImageNetWork(
              imageUrl: widget.metadata.icons.isNotEmpty
                  ? widget.metadata.icons[0]
                  : '',
              height: 40.0,
              width: 40.0,
              placeholder: 'assets/img/list_default.png',
            ),
          ),
          SizedBox(width: AppSpacing.space6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.metadata.name,
                  style: AppTypography.bodyStrong.copyWith(
                    color: c.textPrimary,
                  ),
                ),
                if (url.isNotEmpty)
                  Text(
                    // Whole host: a cut-off domain can be spoofed.
                    host.isEmpty ? url : host,
                    style: AppTypography.bodySm.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
          if (url.isNotEmpty) ...[
            SizedBox(width: AppSpacing.space4),
            DAppSecurityBadge(
              info: DAppSecurityService.check(url),
              showReason: false,
            ),
          ],
        ],
      ),
    );
  }

  // ── Title ────────────────────────────────────────────────────────────────────

  Widget _buildTitle(BuildContext context, bool isTransaction) {
    final s = S.of(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        0,
        AppSpacing.space8,
        AppSpacing.space4,
      ),
      child: Text(
        isTransaction ? s.s_key_3 : s.g_connect_key12,
        style: AppTypography.titleLg.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColorTokens.of(context).textPrimary,
        ),
      ),
    );
  }

  // ── Data rows ─────────────────────────────────────────────────────────────────

  Widget _buildTransactionRows(BuildContext context) {
    final s = S.of(context);
    return _buildDataRows(context, [
      (s.g_mining_key84, 'network'),
      (s.g_key_75, 'from'),
      (s.g_key_38, 'to'),
      (s.g_key_t_7, 'gas'),
      (s.g_ui3_data, 'data'),
    ]);
  }

  Widget _buildMessageRows(BuildContext context) {
    final s = S.of(context);
    return _buildDataRows(context, [
      (s.g_mining_key84, 'network'),
      (s.g_key_address, 'from'),
      (s.g_ui3_data, 'data'),
    ]);
  }

  /// Build labeled data rows.
  Widget _buildDataRows(BuildContext context, List<(String, String)> fields) {
    final children = <Widget>[];
    for (var i = 0; i < fields.length; i++) {
      final (label, key) = fields[i];
      children.add(
        _itemWidget(context, label, widget.actionDataMap[key] ?? ''),
      );
    }
    final amount = walletConnectCallAmount(widget.actionDataMap);
    if (amount != null) {
      children.insert(1, _itemWidget(context, S.of(context).g_key_44, amount));
    }
    return Column(children: children);
  }

  // ── Buttons ───────────────────────────────────────────────────────────────────

  Widget _buildActionButtons(BuildContext context, bool isTransaction) {
    final s = S.of(context);
    final wcp = ref.read(wcpBridgeProvider);
    final cancelState = isTransaction
        ? WalletConnectState.transaction
        : WalletConnectState.messageSign;
    return _buttonRow(
      context,
      cancelLabel: s.g_connect_key3,
      onCancel: () {
        if (!_isTopRoute) return;
        _finishRequest(ProductResult.rejected);
        wcp.cancelTap(cancelState);
        Navigator.pop(context);
      },
      confirmLabel: s.g_key_78,
      onConfirm: () {
        // A fast double tap must not pop the page under this sheet.
        if (!_isTopRoute) return;
        _finishRequest(ProductResult.success);
        isTransaction ? wcp.transactionSignTap() : wcp.messageSignTap();
        Navigator.pop(context);
      },
    );
  }

  bool get _isTopRoute => ModalRoute.of(context)?.isCurrent ?? true;

  Widget _buttonRow(
    BuildContext context, {
    required String cancelLabel,
    required VoidCallback onCancel,
    required String confirmLabel,
    required VoidCallback onConfirm,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        bottom: AppSpacing.space8,
        top: AppSpacing.space6,
        left: AppSpacing.space8,
        right: AppSpacing.space8,
      ),
      child: Row(
        children: [
          Expanded(
            child: AppButton(
              label: cancelLabel,
              variant: AppButtonVariant.secondary,
              onPressed: onCancel,
            ),
          ),
          SizedBox(width: AppSpacing.space6),
          Expanded(
            child: AppButton(label: confirmLabel, onPressed: onConfirm),
          ),
        ],
      ),
    );
  }

  // ── Shared helpers ────────────────────────────────────────────────────────────

  Widget _itemWidget(BuildContext context, String title, String value) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTypography.bodySm.copyWith(
              color: AppColorTokens.of(context).textSecondary,
            ),
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              value,
              style: AppTypography.bodySm.copyWith(
                color: AppColorTokens.of(context).textPrimary,
              ),
              maxLines: 5,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  // ── Security insights ─────────────────────────────────────────────────────

  Widget _buildSecurityInsights(BuildContext context) {
    final items = <Widget>[];

    // Address label badge
    if (_toAddressLabel != null) {
      final Color tagColor;
      final IconData tagIcon;
      switch (_toAddressLabel!.riskLevel) {
        case 'danger':
          tagColor = AppColorTokens.of(context).danger;
          tagIcon = Icons.dangerous_outlined;
        case 'caution':
          tagColor = AppColorTokens.of(context).warning;
          tagIcon = Icons.warning_amber_outlined;
        default:
          tagColor = AppColorTokens.of(context).success;
          tagIcon = Icons.verified_outlined;
      }
      items.add(
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: 10.0,
            vertical: AppSpacing.space2,
          ),
          decoration: BoxDecoration(
            color: tagColor.withAlpha(15),
            borderRadius: BorderRadius.circular(6.0),
            border: Border.all(color: tagColor.withAlpha(40)),
          ),
          child: Row(
            children: [
              Icon(tagIcon, size: AppSpacing.space8, color: tagColor),
              SizedBox(width: AppSpacing.space2),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _toAddressLabel!.name,
                      style: AppTypography.caption.copyWith(
                        fontWeight: FontWeight.w600,
                        color: tagColor,
                      ),
                    ),
                    Text(
                      _toAddressLabel!.category.toUpperCase(),
                      style: AppTypography.captionSm.copyWith(
                        color: tagColor.withAlpha(180),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Contract creator info
    if (_contractCreatorInfo != null) {
      final isNew = _contractCreatorInfo!.isNewContract;
      final ageDays = _contractCreatorInfo!.contractAgeDays;
      final creatorAddr = _contractCreatorInfo!.creatorAddress ?? '';
      final c = AppColorTokens.of(context);
      final contractAccent = isNew ? c.warning : c.brand;

      items.add(
        Container(
          margin: EdgeInsets.only(top: AppSpacing.space2),
          padding: EdgeInsets.symmetric(
            horizontal: 10.0,
            vertical: AppSpacing.space2,
          ),
          decoration: BoxDecoration(
            color: contractAccent.withAlpha(15),
            borderRadius: BorderRadius.circular(6.0),
            border: Border.all(color: contractAccent.withAlpha(40)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.code, size: 14.0, color: contractAccent),
                  SizedBox(width: AppSpacing.space2),
                  Text(
                    S.of(context).g_ui_contract_info,
                    style: AppTypography.caption.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColorTokens.of(context).textPrimary,
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppSpacing.space2),
              if (creatorAddr.isNotEmpty)
                Text(
                  'Creator: ${creatorAddr.length > 16 ? '${creatorAddr.substring(0, 8)}...${creatorAddr.substring(creatorAddr.length - 8)}' : creatorAddr}',
                  style: AppTypography.caption.copyWith(
                    color: AppColorTokens.of(context).textSubtitle,
                  ),
                ),
              if (ageDays != null)
                Text(
                  'Age: ${ageDays >= 365
                      ? '${(ageDays / 365).toStringAsFixed(1)} years'
                      : ageDays >= 30
                      ? '${(ageDays / 30).toStringAsFixed(0)} months'
                      : '$ageDays days'}',
                  style: AppTypography.caption.copyWith(
                    color: AppColorTokens.of(context).textSubtitle,
                  ),
                ),
              if (isNew)
                Padding(
                  padding: EdgeInsets.only(top: AppSpacing.space2),
                  child: Text(
                    '⚠ New contract (< 7 days), proceed with caution',
                    style: AppTypography.caption.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColorTokens.of(context).warning,
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    }

    if (items.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: 6.0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items,
      ),
    );
  }
}
