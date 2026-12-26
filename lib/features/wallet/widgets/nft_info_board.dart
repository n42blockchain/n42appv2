// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/ens_address_display.dart';
import 'package:n42_wallet/features/widgets/prompt_widget.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

/// NFT 信息展示板
///
/// 在 NFT 详情页显示 NFT 信息和操作按钮（包括销毁）
class NftInfoBoard extends StatelessWidget {
  final String? address;
  final String? coinType; // 链类型（用于 ENS 解析）
  final String? tokenName;
  final String? tokenId;
  final String? contractAddress;
  final String? imageUrl;
  final String? nftType; // 'ERC721' or 'ERC1155'
  final String? balance; // ERC1155 的数量
  final String? description;
  final String? floorPriceDisplay; // 已格式化的地板价，如 "0.05 ETH"
  final int? inscriptionNumber; // BTC Ordinals 铭文编号
  final String? collectionName;
  final Widget? mediaWidget; // 自定义媒体区域（视频播放器等）
  final GestureTapCallback? receiveTap;
  final GestureTapCallback? browserTap;
  final GestureTapCallback? burnTap;

  const NftInfoBoard({
    super.key,
    required this.address,
    this.coinType,
    this.tokenName,
    this.tokenId,
    this.contractAddress,
    this.imageUrl,
    this.nftType,
    this.balance,
    this.description,
    this.floorPriceDisplay,
    this.inscriptionNumber,
    this.collectionName,
    this.mediaWidget,
    this.receiveTap,
    this.browserTap,
    this.burnTap,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final facts = [
      if (floorPriceDisplay != null)
        FactRow(label: s.g_key_nft_floor_price, value: floorPriceDisplay!),
      if (nftType == 'ERC1155' && balance != null)
        FactRow(label: s.g_key_nft_balance, value: balance!),
      if (tokenId != null && tokenId!.isNotEmpty)
        FactRow(label: s.g_key_nft_token_id, value: '#$tokenId'),
      if (nftType != null && nftType!.isNotEmpty)
        FactRow(label: s.g_key_nft_type, value: nftType!),
      if (inscriptionNumber != null)
        FactRow(
          label: s.g_key_nft_inscription,
          value: inscriptionNumber.toString(),
        ),
      if (contractAddress != null && contractAddress!.isNotEmpty)
        FactRow(
          label: s.g_key_nft_contract,
          value: contractAddress!,
          stacked: true,
          trailing: IconButton(
            tooltip: MaterialLocalizations.of(context).copyButtonLabel,
            icon: Icon(Icons.copy, size: 20, color: c.textSecondary),
            onPressed: () => _copyToClipboard(context, contractAddress!),
          ),
        ),
    ];
    return Padding(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: AppRadius.brXl,
            child: AspectRatio(
              aspectRatio: mediaWidget != null ? 16 / 9 : 1,
              child: mediaWidget ?? _buildImage(context),
            ),
          ),
          SizedBox(height: AppSpacing.space8),
          if (collectionName != null && collectionName!.isNotEmpty)
            Text(
              collectionName!,
              style: AppTypography.subheadline.copyWith(color: c.textSecondary),
            ),
          Text(
            tokenName ?? 'NFT #${tokenId ?? "—"}',
            style: AppTypography.titleLg.copyWith(color: c.textPrimary),
          ),
          SizedBox(height: AppSpacing.space8),
          Row(
            children: [
              Expanded(
                child: RoundAction(
                  icon: Icons.qr_code,
                  label: s.g_key_33,
                  onTap: receiveTap,
                ),
              ),
              Expanded(
                child: RoundAction(
                  icon: Icons.open_in_browser,
                  label: s.g_key_196,
                  onTap: browserTap,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space12),
          EnsAddressDisplay(
            address: address ?? '',
            coinType: coinType ?? 'ETH',
            style: EnsDisplayStyle.compact,
            showAvatar: true,
            showCopy: true,
            fontSize: AppTypography.footnote.fontSize,
          ),
          if (facts.isNotEmpty) ...[
            SizedBox(height: AppSpacing.space6),
            SectionGroup(indent: AppSpacing.space8, children: facts),
          ],
          if (description != null && description!.isNotEmpty) ...[
            SizedBox(height: AppSpacing.space12),
            SectionTitle(s.g_key_nft_description),
            Text(
              description!,
              style: AppTypography.subheadline.copyWith(color: c.textSecondary),
            ),
          ],
          if (burnTap != null) ...[
            SizedBox(height: AppSpacing.space12),
            TextButton.icon(
              onPressed: burnTap,
              style: TextButton.styleFrom(
                foregroundColor: c.danger,
                minimumSize: Size.fromHeight(AppTouch.target),
              ),
              icon: const Icon(Icons.local_fire_department, size: 20),
              label: Text(
                s.g_key_nft_burn_title,
                style: AppTypography.subheadline,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildImage(BuildContext context) {
    final c = AppColorTokens.of(context);
    final placeholder = ColoredBox(
      color: c.disabledBg,
      child: Icon(Icons.image_outlined, size: 48, color: c.textTertiary),
    );
    if (imageUrl == null || imageUrl!.isEmpty) return placeholder;
    return LayoutBuilder(
      builder: (context, box) => CachedNetworkImage(
        imageUrl: imageUrl!,
        fit: BoxFit.cover,
        memCacheWidth: (box.maxWidth * MediaQuery.devicePixelRatioOf(context))
            .ceil(),
        placeholder: (context, url) => placeholder,
        errorWidget: (context, url, error) => placeholder,
      ),
    );
  }

  void _copyToClipboard(BuildContext context, String text) {
    ToastUtils.init(context);
    Clipboard.setData(ClipboardData(text: text));
    ToastUtils.showFtToast(
      child: successViewV1(S.of(context).copy),
      duration: 3,
    );
  }
}
