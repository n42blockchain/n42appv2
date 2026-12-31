// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/nft_sender.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/nft_model.dart';
import 'package:n42_wallet/features/wallet/pages/nft/nft_batch_transfer_utils.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart'
    show getPathWithIndex;
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';
import 'package:n42_wallet/generated/l10n.dart';

class NftBatchSendPage extends StatefulWidget {
  final List<NftModel> nfts;
  final CoinModel coinModel;

  const NftBatchSendPage(this.nfts, this.coinModel, {super.key});

  @override
  State<NftBatchSendPage> createState() => _NftBatchSendPageState();
}

enum _NftBatchStatus { pending, sending, success, failed }

class _NftBatchItem {
  final NftModel nft;
  _NftBatchStatus status;
  String? error;
  String? txHash;

  _NftBatchItem(this.nft) : status = _NftBatchStatus.pending;
}

class _NftBatchSendPageState extends State<NftBatchSendPage> {
  final _formKey = GlobalKey<FormState>();
  final _addressCtrl = TextEditingController();
  late final List<_NftBatchItem> _items;
  bool _sending = false;

  CoinModel get coinModel => widget.coinModel;

  @override
  void initState() {
    super.initState();
    _items = widget.nfts
        .where(NftBatchTransferUtils.isBatchTransferable)
        .map(_NftBatchItem.new)
        .toList();
  }

  @override
  void dispose() {
    _addressCtrl.dispose();
    super.dispose();
  }

  int get _successCount =>
      _items.where((i) => i.status == _NftBatchStatus.success).length;

  int get _failedCount =>
      _items.where((i) => i.status == _NftBatchStatus.failed).length;

  bool get _allSucceeded => _items.isNotEmpty && _successCount == _items.length;

  List<_NftBatchItem> get _retryScope => _items
      .where((i) => i.status == _NftBatchStatus.failed)
      .toList(growable: false);

  /// Set for the whole of [_send], including the address check that runs
  /// before [_sending]; a second tap in that window would send twice.
  bool _inFlight = false;

  Future<void> _send({bool retryFailedOnly = false}) async {
    if (_inFlight || _sending) return;
    _inFlight = true;
    try {
      await _sendInner(retryFailedOnly: retryFailedOnly);
    } finally {
      _inFlight = false;
    }
  }

  Future<void> _sendInner({bool retryFailedOnly = false}) async {
    if (_sending) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_items.isEmpty) return;

    final toAddress = _addressCtrl.text.trim();
    final configCoinType = coinModel.config.coinType;
    final coinType = configCoinType.isNotEmpty ? configCoinType : 'ETH';

    final valid = await Trustdart().validateAddress(coinType, toAddress);
    if (!mounted) return;
    if (!valid) {
      ToastUtils.showWarning(S.of(context).g_key_nft_address_invalid);
      return;
    }

    final scope = retryFailedOnly ? _retryScope : _items;
    if (scope.isEmpty) return;

    setState(() {
      _sending = true;
      for (final item in scope) {
        item.status = _NftBatchStatus.pending;
        item.error = null;
        item.txHash = null;
      }
    });

    final sender = NftSender();
    for (final item in scope) {
      if (!mounted) return;
      setState(() => item.status = _NftBatchStatus.sending);
      try {
        final result = await sender.send(
          SendParams(
            coinType: coinType,
            fromAddress: coinModel.address.toString(),
            toAddress: toAddress,
            amount: 0.0,
            decimals: (coinModel.coin['decimals'] as num?)?.toInt() ?? 18,
            path: _derivePath(),
            isTest: coinModel.isTest,
            contractAddress: item.nft.contractAddress,
            nftTokenId: item.nft.tokenId,
            nftStandard: item.nft.nftType,
            nftQuantity: NftBatchTransferUtils.quantityForBatch(item.nft),
            privateKey: coinModel.privateKey,
            chainConfig: coinModel.coin,
          ),
        );
        if (!mounted) return;
        setState(() {
          if (result.success) {
            item.status = _NftBatchStatus.success;
            item.txHash = result.txHash;
          } else {
            item.status = _NftBatchStatus.failed;
            item.error = result.error ?? S.of(context).g_key_175;
          }
        });
      } catch (e) {
        if (!mounted) return;
        setState(() {
          item.status = _NftBatchStatus.failed;
          item.error = e.toString();
        });
      }
    }

    if (!mounted) return;
    setState(() => _sending = false);
    if (_failedCount == 0) {
      ToastUtils.showSuccess(S.of(context).g_key_nft_41);
    }
  }

  String _derivePath() {
    final addrType = coinModel.addrType;
    final basePath =
        coinModel.config.pathForAddrType(addrType) ?? "m/44'/60'/0'/0/0";
    return getPathWithIndex(basePath, coinModel.pathIndex);
  }

  void _finish() => Navigator.pop(context, true);

  @override
  Widget build(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_ui3_batch_nft_transfer),
      bottomNavigationBar: PageActionBar(child: _buildPrimaryButton()),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(AppSpacing.space8),
              child: Column(
                children: [
                  _buildAddressField(tokens),
                  SizedBox(height: AppSpacing.space8),
                  _buildProgress(tokens),
                ],
              ),
            ),
            Expanded(child: _buildList(tokens)),
          ],
        ),
      ),
    );
  }

  Widget _buildAddressField(AppColorTokens tokens) {
    return TextFormField(
      controller: _addressCtrl,
      enabled: !_sending && !_allSucceeded,
      minLines: 1,
      maxLines: 4,
      keyboardType: TextInputType.text,
      decoration: sectionFieldDecoration(
        context,
        label: S.of(context).g_key_38,
        hint: S.of(context).g_key_41,
        suffix: IconButton(
          tooltip: S.of(context).g_key_166,
          icon: Icon(Icons.paste, color: tokens.brand),
          onPressed: _sending || _allSucceeded
              ? null
              : () async {
                  final data = await Clipboard.getData(Clipboard.kTextPlain);
                  if (!mounted) return;
                  final text = data?.text?.trim();
                  if (text != null && text.isNotEmpty) {
                    _addressCtrl.text = text;
                  }
                },
        ),
      ),
      style: AppTypography.body.copyWith(color: tokens.textPrimary),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return S.of(context).g_key_41;
        }
        return null;
      },
    );
  }

  Widget _buildProgress(AppColorTokens tokens) {
    final total = _items.length;
    final style = AppTypography.footnote.copyWith(color: tokens.textSecondary);
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Text(S.of(context).g_key_nft_41, style: style)),
            Text('$_successCount/$total', style: style),
          ],
        ),
        SizedBox(height: AppSpacing.space2),
        LinearProgressIndicator(
          value: total == 0 ? 0 : _successCount / total,
          minHeight: 4,
          borderRadius: AppRadius.brPill,
          color: tokens.brand,
          backgroundColor: tokens.disabledBg,
        ),
        if (_failedCount > 0) ...[
          SizedBox(height: AppSpacing.space6),
          SectionNote(
            '${S.of(context).g_key_175}: $_failedCount',
            tone: tokens.danger,
            icon: Icons.error_outline,
          ),
        ],
      ],
    );
  }

  Widget _buildList(AppColorTokens tokens) {
    if (_items.isEmpty) {
      return Center(
        child: SingleChildScrollView(
          child: AppEmptyState(
            icon: Icons.collections_outlined,
            title: S.of(context).g_key_nft_no_items,
          ),
        ),
      );
    }
    final last = _items.length - 1;
    return ListView.builder(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        0,
        AppSpacing.space8,
        AppSpacing.space8,
      ),
      itemCount: _items.length,
      itemBuilder: (context, index) => Material(
        color: tokens.bgSurface,
        borderRadius: BorderRadius.vertical(
          top: index == 0 ? Radius.circular(AppRadius.xl) : Radius.zero,
          bottom: index == last ? Radius.circular(AppRadius.xl) : Radius.zero,
        ),
        child: Column(
          children: [
            _buildItem(_items[index], tokens),
            if (index != last)
              Divider(
                height: 1,
                thickness: 0.5,
                indent: 72,
                color: tokens.border,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(_NftBatchItem item, AppColorTokens tokens) {
    final statusColor = switch (item.status) {
      _NftBatchStatus.pending => tokens.textTertiary,
      _NftBatchStatus.sending => tokens.brand,
      _NftBatchStatus.success => tokens.success,
      _NftBatchStatus.failed => tokens.danger,
    };
    final statusIcon = switch (item.status) {
      _NftBatchStatus.pending => Icons.radio_button_unchecked,
      _NftBatchStatus.sending => Icons.sync,
      _NftBatchStatus.success => Icons.check_circle,
      _NftBatchStatus.failed => Icons.error,
    };
    return SectionRow(
      leading: ClipRRect(
        borderRadius: AppRadius.brMd,
        child: SizedBox.square(
          dimension: 44,
          child: item.nft.imageUrl?.isNotEmpty == true
              ? Image.network(
                  item.nft.imageUrl!,
                  fit: BoxFit.cover,
                  cacheWidth: (44 * MediaQuery.devicePixelRatioOf(context))
                      .round(),
                  errorBuilder: (context, error, stackTrace) =>
                      _buildThumbFallback(tokens),
                )
              : _buildThumbFallback(tokens),
        ),
      ),
      title: item.nft.name,
      detail: item.error,
      subtitle: '#${item.nft.tokenId}',
      trailing: Icon(statusIcon, color: statusColor),
    );
  }

  Widget _buildThumbFallback(AppColorTokens tokens) {
    return ColoredBox(
      color: tokens.disabledBg,
      child: Icon(Icons.image_outlined, color: tokens.textTertiary),
    );
  }

  Widget _buildPrimaryButton() {
    final canSend = !_sending && _items.isNotEmpty;
    final label = _allSucceeded
        ? S.of(context).g_key_batch_done
        : _failedCount > 0
        ? S.of(context).g_key_aa_retry
        : '${S.of(context).g_key_48} (${_items.length})';

    return AppButton(
      label: label,
      onPressed: !canSend
          ? null
          : _allSucceeded
          ? _finish
          : () => _send(retryFailedOnly: _failedCount > 0),
      loading: _sending,
    );
  }
}
