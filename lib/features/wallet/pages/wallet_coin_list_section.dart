import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/features/wallet/token_discovery/discovered_token.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/token_discovery/token_discovery_page.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_page_helpers.dart';
import 'package:n42_wallet/features/widgets/empty.dart';
import 'package:n42_wallet/features/wallet/provider/wallet_action_provider.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

class WalletCoinListSliver extends StatelessWidget {
  const WalletCoinListSliver({
    super.key,
    required this.waValue,
    required this.smallAssetsThreshold,
    required this.searchQuery,
    required this.discoveredTokens,
    required this.onDiscoveryDismiss,
    required this.onDiscoveryAdded,
    required this.onShowAllTap,
    required this.coinItemBuilder,
  });

  final WalletActionProvider waValue;
  final double smallAssetsThreshold;

  /// 搜索词以 listenable 传入：每个按键只重建下方列表，不惊动整页
  /// （行情、资产总览等 sliver 与搜索无关）。
  final ValueListenable<String> searchQuery;
  final List<DiscoveredToken> discoveredTokens;
  final VoidCallback onDiscoveryDismiss;
  final VoidCallback onDiscoveryAdded;
  final VoidCallback onShowAllTap;

  /// 由 State 提供，负责构建单个代币行 Widget
  final Widget Function(CoinModel coin, String key, String group)
  coinItemBuilder;

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, _) => ValueListenableBuilder<String>(
          valueListenable: searchQuery,
          builder: (context, query, _) => _CoinListBody(
            waValue: waValue,
            smallAssetsThreshold: smallAssetsThreshold,
            searchQuery: query,
            discoveredTokens: discoveredTokens,
            onDiscoveryDismiss: onDiscoveryDismiss,
            onDiscoveryAdded: onDiscoveryAdded,
            onShowAllTap: onShowAllTap,
            coinItemBuilder: coinItemBuilder,
          ),
        ),
        childCount: 1,
      ),
    );
  }
}

class _CoinListBody extends StatelessWidget {
  const _CoinListBody({
    required this.waValue,
    required this.smallAssetsThreshold,
    required this.searchQuery,
    required this.discoveredTokens,
    required this.onDiscoveryDismiss,
    required this.onDiscoveryAdded,
    required this.onShowAllTap,
    required this.coinItemBuilder,
  });

  final WalletActionProvider waValue;
  final double smallAssetsThreshold;
  final String searchQuery;
  final List<DiscoveredToken> discoveredTokens;
  final VoidCallback onDiscoveryDismiss;
  final VoidCallback onDiscoveryAdded;
  final VoidCallback onShowAllTap;
  final Widget Function(CoinModel coin, String key, String group)
  coinItemBuilder;

  @override
  Widget build(BuildContext context) {
    final bgColor = AppColorTokens.of(context).bgBase;
    final visibleCoins = waValue.coinList
        .where(
          (coin) => !{
            'hidden',
            'quarantined',
          }.contains(waValue.assetVisibilityState(coin)),
        )
        .toList();
    final thresholdList = smallAssetsThreshold > 0
        ? visibleCoins.where((c) => c.value >= smallAssetsThreshold).toList()
        : visibleCoins;
    final normalizedQuery = searchQuery.trim().toLowerCase();
    final displayList = normalizedQuery.isEmpty
        ? thresholdList
        : thresholdList.where((coin) {
            final config = coin.config;
            return config.miniName.toLowerCase().contains(normalizedQuery) ||
                config.name.toLowerCase().contains(normalizedQuery) ||
                config.coinType.toLowerCase().contains(normalizedQuery) ||
                config.symbol.toLowerCase().contains(normalizedQuery);
          }).toList();
    final showSkeleton = waValue.coinList.isEmpty && waValue.buildwallet;

    return Container(
      width: double.infinity,
      alignment: Alignment.topCenter,
      decoration: BoxDecoration(color: bgColor),
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      margin: EdgeInsets.only(bottom: AppSpacing.space4),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (waValue.assetVisibilityRecords.isNotEmpty)
            AppButton(
              label: S.of(context).g_ui3_asset_hidden_reviewed,
              icon: Icons.visibility_outlined,
              variant: AppButtonVariant.text,
              expand: false,
              onPressed: () {
                final owner = waValue.walletInfo;
                AppDialog.show(
                  context,
                  title: S.of(context).g_ui3_asset_display_controls,
                  cancelText: S.of(context).g_key_9,
                  content: SizedBox(
                    width: 360,
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        Text(S.of(context).g_ui3_asset_display_local_note),
                        for (final entry in owner.assetVisibility.entries)
                          if (entry.value is Map)
                            ListTile(
                              title: Text(
                                '${entry.value['name'] ?? entry.key} · ${_assetStateLabel(context, entry.value['state'])}',
                              ),
                              subtitle: Text(
                                '${entry.value['source']}\n${entry.value['updatedAt']}',
                              ),
                              trailing: AppButton(
                                label: S.of(context).g_ui3_asset_restore,
                                variant: AppButtonVariant.text,
                                expand: false,
                                onPressed: () async {
                                  if (!identical(waValue.walletInfo, owner)) {
                                    Navigator.pop(context);
                                    return;
                                  }
                                  final saved = await waValue
                                      .restoreAssetVisibility(entry.key);
                                  if (!context.mounted) return;
                                  if (!saved) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          S
                                              .of(context)
                                              .g_ui3_asset_restore_failed,
                                        ),
                                      ),
                                    );
                                    return;
                                  }
                                  Navigator.pop(context);
                                },
                              ),
                            ),
                      ],
                    ),
                  ),
                );
              },
            ),
          if (discoveredTokens.isNotEmpty)
            _DiscoveryBanner(
              count: discoveredTokens.length,
              discoveredTokens: discoveredTokens,
              onDismiss: onDiscoveryDismiss,
              onAdded: onDiscoveryAdded,
            ),
          if (showSkeleton) const WalletCoinListSkeleton(),
          if (!showSkeleton && displayList.isEmpty)
            Container(
              height: 150.0,
              color: bgColor,
              child:
                  smallAssetsThreshold > 0 &&
                      waValue.coinList.isNotEmpty &&
                      normalizedQuery.isEmpty
                  ? _AllHiddenHint(onShowAll: onShowAllTap)
                  : _NoSearchResults(
                      hasSearchQuery: normalizedQuery.isNotEmpty,
                    ),
            ),
          if (!showSkeleton && displayList.isNotEmpty)
            _CoinListView(list: displayList, coinItemBuilder: coinItemBuilder),
        ],
      ),
    );
  }
}

/// Localized name of a stored asset display state; unknown values as-is.
String _assetStateLabel(BuildContext context, Object? state) => switch (state) {
  'warning' => S.of(context).g_ui3_asset_mark_review,
  'hidden' => S.of(context).g_ui3_asset_state_hidden,
  'quarantined' => S.of(context).g_ui3_asset_state_quarantined,
  _ => '$state',
};

class _NoSearchResults extends StatelessWidget {
  const _NoSearchResults({required this.hasSearchQuery});

  final bool hasSearchQuery;

  @override
  Widget build(BuildContext context) {
    if (!hasSearchQuery) return const EmptyView();
    final color = AppColorTokens.of(context).textSubtitle;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off_rounded, color: color, size: 28.0),
          SizedBox(height: AppSpacing.space4),
          Text(
            S.of(context).g_market_no_results,
            style: AppTypography.body.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

class _DiscoveryBanner extends StatelessWidget {
  const _DiscoveryBanner({
    required this.count,
    required this.discoveredTokens,
    required this.onDismiss,
    required this.onAdded,
  });

  final int count;
  final List<DiscoveredToken> discoveredTokens;
  final VoidCallback onDismiss;
  final VoidCallback onAdded;

  @override
  Widget build(BuildContext context) {
    final blueColor = AppColorTokens.of(context).brand;
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () async {
            final added = await Navigator.push<bool>(
              context,
              MaterialPageRoute(
                builder: (_) => TokenDiscoveryPage(tokens: discoveredTokens),
              ),
            );
            if (added == true) onAdded();
          },
          borderRadius: AppRadius.brMd,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space6,
              vertical: AppSpacing.space4,
            ),
            decoration: BoxDecoration(
              color: blueColor.withValues(alpha: 0.12),
              borderRadius: AppRadius.brLg,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.manage_search_rounded,
                  color: AppColorTokens.of(context).brandOnTint,
                  size: 18.0,
                ),
                SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: Text(
                    S.of(context).g_key_token_discovery_banner(count),
                    style: AppTypography.bodySm.copyWith(
                      color: AppColorTokens.of(context).brandOnTint,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                AppTapArea(
                  onTap: onDismiss,
                  tooltip: S.of(context).g_a11y_close,
                  customBorder: const CircleBorder(),
                  child: Icon(
                    Icons.close_rounded,
                    // 70% brand on the tint was about 2.3:1; the on-tint
                    // brand shade keeps the glyph above 3:1.
                    color: AppColorTokens.of(context).brandOnTint,
                    size: AppSpacing.space8,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CoinListView extends StatelessWidget {
  const _CoinListView({required this.list, required this.coinItemBuilder});

  final List<dynamic> list;
  final Widget Function(CoinModel coin, String key, String group)
  coinItemBuilder;

  @override
  Widget build(BuildContext context) {
    final pinnedCount = list
        .cast<CoinModel>()
        .takeWhile((c) => c.isPinned)
        .length;

    final needsDivider = pinnedCount > 0 && pinnedCount < list.length;
    final itemCount = list.length + (needsDivider ? 1 : 0);

    return AppCard(
      padding: EdgeInsets.zero,
      child: Material(
        color: Colors.transparent,
        child: ListView.builder(
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: itemCount,
          itemBuilder: (context, index) {
            if (needsDivider && index == pinnedCount) {
              return const _PinnedDivider();
            }
            final coinIndex = (needsDivider && index > pinnedCount)
                ? index - 1
                : index;
            // 分隔线与代币名称左边缘对齐（12 行内距 + 36 图标 + 8 间距），与入口卡片内距一致。
            final showRowDivider =
                index > 0 && !(needsDivider && index == pinnedCount + 1);
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (showRowDivider)
                  Divider(
                    height: 1,
                    color: AppColorTokens.of(context).brandSubtle,
                    indent: 56,
                    endIndent: AppSpacing.space6,
                  ),
                coinItemBuilder(
                  list[coinIndex] as CoinModel,
                  "c$coinIndex",
                  "coin_list",
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _PinnedDivider extends StatelessWidget {
  const _PinnedDivider();

  @override
  Widget build(BuildContext context) {
    final color = AppColorTokens.of(context).brandSubtle;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space6,
        vertical: AppSpacing.space4,
      ),
      child: Row(
        children: [
          Expanded(child: Divider(height: 1, color: color)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
            child: Text(
              S.of(context).g_key_coin_list_separator,
              // Tertiary label was about 1.7:1; this separator is a label.
              style: AppTypography.captionSm.copyWith(
                color: AppColorTokens.of(context).textSubtitle,
              ),
            ),
          ),
          Expanded(child: Divider(height: 1, color: color)),
        ],
      ),
    );
  }
}

class _AllHiddenHint extends StatelessWidget {
  const _AllHiddenHint({required this.onShowAll});

  final VoidCallback onShowAll;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.visibility_off_outlined,
            size: 30.0,
            color: AppColorTokens.of(context).textSubtitle,
          ),
          SizedBox(height: AppSpacing.space4),
          Text(
            S.of(context).g_key_coin_list_all_hidden,
            style: AppTypography.body.copyWith(
              color: AppColorTokens.of(context).textSubtitle,
            ),
          ),
          SizedBox(height: AppSpacing.space2),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onShowAll,
              borderRadius: AppRadius.brSm,
              child: Container(
                constraints: BoxConstraints(
                  minHeight: AppTouch.target,
                  minWidth: AppTouch.target,
                ),
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
                child: Text(
                  S.of(context).g_key_coin_list_show_all,
                  style: AppTypography.bodySm.copyWith(
                    color: AppColorTokens.of(context).brand,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
