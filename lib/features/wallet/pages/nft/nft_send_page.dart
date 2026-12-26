// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/nft_sender.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart'
    show getPathWithIndex;
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/nft_model.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

/// NFT 发送页
///
/// 字段：收款地址 + 数量（仅 ERC1155 显示）。
/// 地址校验通过后直接调用 [TransferApi.transferEth721]。
/// Solana NFT 暂不支持，显示 toast。
class NftSendPage extends StatefulWidget {
  final NftModel nft;
  final CoinModel coinModel;

  const NftSendPage(this.nft, this.coinModel, {super.key});

  @override
  State<NftSendPage> createState() => _NftSendPageState();
}

class _NftSendPageState extends State<NftSendPage> {
  final _formKey = GlobalKey<FormState>();
  final _addressCtrl = TextEditingController();
  final _quantityCtrl = TextEditingController(text: '1');
  bool _sending = false;

  NftModel get nft => widget.nft;
  CoinModel get coinModel => widget.coinModel;

  @override
  void dispose() {
    _addressCtrl.dispose();
    _quantityCtrl.dispose();
    super.dispose();
  }

  /// Set for the whole of [_send], including the address check that runs
  /// before [_sending]; a second tap in that window would send twice.
  bool _inFlight = false;

  Future<void> _send() async {
    if (_inFlight || _sending) return;
    _inFlight = true;
    try {
      await _sendInner();
    } finally {
      _inFlight = false;
    }
  }

  Future<void> _sendInner() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final toAddress = _addressCtrl.text.trim();
    final configCoinType = coinModel.config.coinType;
    final coinType = configCoinType.isNotEmpty ? configCoinType : 'ETH';

    // 地址校验
    final valid = await Trustdart().validateAddress(coinType, toAddress);
    if (!mounted) return;
    if (!valid) {
      ToastUtils.showWarning(S.of(context).g_key_nft_address_invalid);
      return;
    }

    // 数量校验（ERC1155）
    int quantity = 1;
    if (nft.isErc1155) {
      quantity = int.tryParse(_quantityCtrl.text.trim()) ?? 1;
      if (quantity <= 0 || quantity > nft.balance) {
        ToastUtils.showWarning(S.of(context).g_key_t_43);
        return;
      }
    }

    bool completedWithExit = false;
    setState(() => _sending = true);

    try {
      final addrType = coinModel.addrType;
      final basePath =
          coinModel.config.pathForAddrType(addrType) ?? "m/44'/60'/0'/0/0";
      final path = getPathWithIndex(basePath, coinModel.pathIndex);

      final result = await NftSender().send(
        SendParams(
          coinType: coinType,
          fromAddress: coinModel.address.toString(),
          toAddress: toAddress,
          amount: 0.0,
          decimals: (coinModel.coin['decimals'] as num?)?.toInt() ?? 18,
          path: path,
          isTest: coinModel.isTest,
          contractAddress: nft.contractAddress,
          nftTokenId: nft.tokenId,
          nftStandard: nft.nftType,
          nftQuantity: quantity,
          privateKey: coinModel.privateKey,
          chainConfig: coinModel.coin,
        ),
      );

      if (!mounted) return;

      if (!result.success) {
        ToastUtils.showWarning(result.error ?? S.of(context).g_key_175);
      } else {
        ToastUtils.showSuccess(S.of(context).g_key_nft_41);
        completedWithExit = true;
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) ToastUtils.showWarning(e.toString());
    } finally {
      if (mounted && !completedWithExit) {
        setState(() => _sending = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final c = AppColorTokens.of(context);

    return Scaffold(
      appBar: AppBarWidget(text: l10n.g_key_nft_send),
      bottomNavigationBar: PageActionBar(
        child: AppButton(
          label: l10n.g_key_48,
          onPressed: _sending ? null : _send,
          loading: _sending,
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.all(AppSpacing.space8),
          children: [
            _buildNftInfo(c),
            SizedBox(height: AppSpacing.space12),
            TextFormField(
              controller: _addressCtrl,
              enabled: !_sending,
              // The whole address stays visible while it is checked.
              minLines: 1,
              maxLines: 4,
              keyboardType: TextInputType.text,
              decoration: sectionFieldDecoration(
                context,
                label: l10n.g_key_38,
                hint: l10n.g_key_41,
                suffix: IconButton(
                  tooltip: l10n.g_key_166,
                  icon: Icon(Icons.paste, color: c.brand),
                  onPressed: _sending
                      ? null
                      : () async {
                          final data = await Clipboard.getData('text/plain');
                          if (!mounted) return;
                          if (data?.text != null) {
                            _addressCtrl.text = data!.text!;
                          }
                        },
                ),
              ),
              style: AppTypography.body.copyWith(color: c.textPrimary),
              validator: (v) {
                if (v == null || v.trim().isEmpty) {
                  return S.of(context).g_key_41;
                }
                return null;
              },
            ),
            if (nft.isErc1155) ...[
              SizedBox(height: AppSpacing.space8),
              TextFormField(
                controller: _quantityCtrl,
                enabled: !_sending,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: sectionFieldDecoration(
                  context,
                  label: l10n.g_key_nft_quantity,
                  hint: '1 ~ ${nft.balance}',
                ),
                style: AppTypography.body.copyWith(color: c.textPrimary),
                validator: (v) {
                  final n = int.tryParse(v ?? '');
                  if (n == null || n <= 0) {
                    return S.of(context).g_key_t_43;
                  }
                  if (n > nft.balance) return S.of(context).g_key_47;
                  return null;
                },
              ),
              SizedBox(height: AppSpacing.space4),
              Text(
                '${l10n.g_key_nft_balance}: ${nft.balance}',
                style: AppTypography.footnote.copyWith(color: c.textSecondary),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildNftInfo(AppColorTokens c) {
    final placeholder = ColoredBox(
      color: c.disabledBg,
      child: Icon(Icons.image_outlined, size: 28, color: c.textTertiary),
    );
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space6),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: AppRadius.brLg,
            child: SizedBox.square(
              dimension: 72,
              child: nft.imageUrl != null && nft.imageUrl!.isNotEmpty
                  ? Image.network(
                      nft.imageUrl!,
                      // Decode at display size, not the full-resolution image.
                      cacheWidth: (72 * MediaQuery.devicePixelRatioOf(context))
                          .round(),
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stack) => placeholder,
                    )
                  : placeholder,
            ),
          ),
          SizedBox(width: AppSpacing.space6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nft.name,
                  style: AppTypography.headline.copyWith(color: c.textPrimary),
                ),
                SizedBox(height: AppSpacing.space2),
                Text(
                  '${S.of(context).g_key_nft_token_id}: #${nft.tokenId}',
                  style: AppTypography.footnote.copyWith(
                    color: c.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
