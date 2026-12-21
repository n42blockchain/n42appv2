// ignore_for_file: invalid_use_of_protected_member

part of 'nft_list_page.dart';

extension _NftListPageWidgets on _NftListPageState {
  Widget buildSearchBar(BuildContext context) {
    final subtitleColor = AppColorTokens.of(context).textSubtitle;
    final borderRadius = BorderRadius.circular(6.0);
    final borderSide = BorderSide(color: subtitleColor.withAlpha(60));

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space4,
        6.0,
        AppSpacing.space4,
        2.0,
      ),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: S.of(context).g_key_nft_search_hint,
          hintStyle: AppTypography.bodySm.copyWith(color: subtitleColor),
          prefixIcon: Icon(Icons.search, size: 14.0, color: subtitleColor),
          suffixIcon: _query.isNotEmpty
              ? IconButton(
                  tooltip: MaterialLocalizations.of(context).clearButtonTooltip,
                  icon: const Icon(Icons.clear),
                  iconSize: AppSpacing.space6,
                  onPressed: () {
                    _searchController.clear();
                    _updateView(() => _query = '');
                  },
                )
              : null,
          contentPadding: EdgeInsets.symmetric(
            vertical: 6.0,
            horizontal: AppSpacing.space4,
          ),
          border: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: borderSide,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: borderRadius,
            borderSide: borderSide,
          ),
          filled: true,
          fillColor: AppColorTokens.of(context).bgBase,
        ),
        style: AppTypography.bodySm,
      ),
    );
  }

  Widget buildFilterChips(BuildContext context) {
    final filters = [
      (_NftFilter.all, S.of(context).g_key_nft_filter_all),
      if (_nfts.any((n) => n.hasVideo))
        (_NftFilter.video, S.of(context).g_key_nft_filter_video),
      if (!_hasOrdinals && _nfts.any((n) => n.nftType == 'ERC721'))
        (_NftFilter.erc721, 'ERC721'),
      if (!_hasOrdinals && _nfts.any((n) => n.isErc1155))
        (_NftFilter.erc1155, 'ERC1155'),
      if (_hasOrdinals || _nfts.any((n) => n.isOrdinal))
        (_NftFilter.ordinals, S.of(context).g_key_nft_ordinals),
    ];

    final hasNfts = _nfts.any((n) => n.balance > 0);
    final showTypeFilters = filters.length > 1;
    final showSpamToggle = hasNfts && _spamCount > 0;
    if (!hasNfts) return const SizedBox.shrink();

    final accentColor = AppColorTokens.of(context).brand;

    return SizedBox(
      // 44pt bar so each chip/toggle gets a 44pt hit area (chips unchanged).
      height: AppTouch.target,
      child: Row(
        children: [
          if (showTypeFilters)
            Expanded(
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
                itemCount: filters.length,
                separatorBuilder: (ctx, i) =>
                    SizedBox(width: AppSpacing.space2),
                itemBuilder: (context, i) {
                  final (type, label) = filters[i];
                  final selected = _filter == type;
                  return AppTapArea(
                    onTap: () => _updateView(() => _filter = type),
                    borderRadius: AppRadius.brMd,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.space4,
                        vertical: AppSpacing.space2,
                      ),
                      decoration: BoxDecoration(
                        // Brand fill shade: white label reaches 4.5:1.
                        color: selected
                            ? AppColorTokens.of(context).brandFill
                            : accentColor.withAlpha(20),
                        borderRadius: AppRadius.brMd,
                      ),
                      child: Text(
                        label,
                        style: AppTypography.caption.copyWith(
                          fontWeight: selected
                              ? FontWeight.w600
                              : FontWeight.normal,
                          color: selected
                              ? AppColorTokens.of(context).onBrandFill
                              : AppColorTokens.of(context).textPrimary,
                        ),
                      ),
                    ),
                  );
                },
              ),
            )
          else
            const Spacer(),
          _buildGroupToggle(context),
          SizedBox(width: AppSpacing.space2),
          if (showSpamToggle) _buildSpamToggle(context),
          SizedBox(width: AppSpacing.space4),
        ],
      ),
    );
  }

  /// S4 v2: 按系列分组视图开关。
  Widget _buildGroupToggle(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    final active = _groupByCollection;
    final color = active ? tokens.brand : tokens.textSubtitle;
    return AppTapArea(
      onTap: () => _updateView(() => _groupByCollection = !_groupByCollection),
      tooltip: S.of(context).g_a11y_group_by_collection,
      borderRadius: AppRadius.brMd,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space2,
        ),
        decoration: BoxDecoration(
          color: active ? tokens.brand.withAlpha(20) : Colors.transparent,
          borderRadius: AppRadius.brMd,
          border: Border.all(color: color.withAlpha(60)),
        ),
        child: Icon(
          active ? Icons.dashboard : Icons.dashboard_outlined,
          size: AppSpacing.space4,
          color: color,
        ),
      ),
    );
  }

  /// S4: 隐藏/显示疑似垃圾 NFT 的开关。
  Widget _buildSpamToggle(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    final active = _hideSpam;
    final color = active ? tokens.brand : tokens.textSubtitle;
    return AppTapArea(
      onTap: () => _updateView(() => _hideSpam = !_hideSpam),
      borderRadius: AppRadius.brMd,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space2,
        ),
        decoration: BoxDecoration(
          color: active ? tokens.brand.withAlpha(20) : Colors.transparent,
          borderRadius: AppRadius.brMd,
          border: Border.all(color: color.withAlpha(60)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              active ? Icons.shield : Icons.shield_outlined,
              size: AppSpacing.space4,
              color: color,
            ),
            SizedBox(width: AppSpacing.space2),
            Text(
              '${S.of(context).g_key_nft_hide_spam} ($_spamCount)',
              style: AppTypography.captionSm.copyWith(
                color: active ? tokens.brandOnTint : color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildError(BuildContext context) {
    final subtitleColor = AppColorTokens.of(context).textSubtitle;
    return Center(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _retry,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.refresh,
                size: 30.0,
                color: AppColorTokens.of(context).brand,
              ),
              SizedBox(height: AppSpacing.space4),
              Text(
                _loadErrorMessage?.isNotEmpty == true
                    ? _loadErrorMessage!
                    : S.of(context).g_key_nft_error_retry,
                style: AppTypography.body.copyWith(color: subtitleColor),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildEmpty(BuildContext context) {
    final subtitleColor = AppColorTokens.of(context).textSubtitle;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.collections_outlined, size: 40.0, color: subtitleColor),
          SizedBox(height: AppSpacing.space4),
          Text(
            S.of(context).g_key_nft_no_items,
            style: AppTypography.headline.copyWith(
              fontWeight: FontWeight.w400,
              color: subtitleColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildGrid(BuildContext context, List<NftModel> nfts) {
    return GridView.builder(
      padding: EdgeInsets.all(AppSpacing.space4),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 6.0,
        mainAxisSpacing: 6.0,
        childAspectRatio: 0.75,
      ),
      itemCount: nfts.length,
      itemBuilder: (context, index) => _buildNftCard(context, nfts[index]),
    );
  }

  /// S4 v2: 按系列分组渲染（每组系列标题 + 2 列网格）。
  Widget buildGroupedView(BuildContext context, List<NftModel> nfts) {
    final groups = NftGalleryUtils.groupByCollection(nfts);

    return CustomScrollView(
      slivers: [
        for (final g in groups) ...[
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.space4,
              AppSpacing.space4,
              AppSpacing.space4,
              AppSpacing.space2,
            ),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      g.name == NftGalleryUtils.uncategorized
                          ? S.of(context).g_key_nft_uncategorized
                          : g.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.bodyStrong.copyWith(
                        color: AppColorTokens.of(context).textPrimary,
                      ),
                    ),
                  ),
                  Text(
                    '${g.items.length}',
                    style: AppTypography.caption.copyWith(
                      color: AppColorTokens.of(context).textSubtitle,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 6.0,
                mainAxisSpacing: 6.0,
                childAspectRatio: 0.75,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, i) => _buildNftCard(context, g.items[i]),
                childCount: g.items.length,
              ),
            ),
          ),
        ],
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.space8)),
      ],
    );
  }

  Widget _buildNftCard(BuildContext context, NftModel nft) {
    final radius = BorderRadius.circular(AppSpacing.space2);
    final selected = _isSelected(nft);
    final selectable = NftBatchTransferUtils.isBatchTransferable(nft);
    return GestureDetector(
      onLongPress: () => _toggleSelection(nft),
      onTap: () {
        if (_selectionMode) {
          _toggleSelection(nft);
          return;
        }
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => NftDetailPage(nft, widget.coinModel),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColorTokens.of(context).bgBase,
          borderRadius: radius,
          border: Border.all(
            color: selected
                ? AppColorTokens.of(context).brand
                : AppColorTokens.of(context).textSubtitle.withAlpha(40),
            width: selected ? 2 : 1,
          ),
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _buildImageSection(nft)),
                _buildInfoSection(context, nft),
              ],
            ),
            if (_selectionMode)
              Positioned(
                top: AppSpacing.space2,
                right: AppSpacing.space2,
                child: _buildSelectionBadge(
                  context,
                  selected: selected,
                  enabled: selectable,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectionBadge(
    BuildContext context, {
    required bool selected,
    required bool enabled,
  }) {
    final tokens = AppColorTokens.of(context);
    final color = selected
        ? tokens.brand
        : enabled
        ? AppColorTokens.overlay
        : tokens.textSubtitle.withAlpha(130);
    return Container(
      width: 14.0,
      height: 14.0,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        border: Border.all(color: AppColorTokens.onOverlayPrimary, width: 1.5),
      ),
      child: selected
          ? Icon(
              Icons.check,
              color: AppColorTokens.onOverlayPrimary,
              size: AppSpacing.space4,
            )
          : null,
    );
  }

  Widget _buildImageSection(NftModel nft) {
    final badgeRadius = BorderRadius.circular(AppSpacing.space2);
    return Stack(
      fit: StackFit.expand,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(6.0),
            topRight: Radius.circular(6.0),
          ),
          child: _buildThumbnail(nft),
        ),
        if (nft.hasVideo)
          Positioned(
            top: AppSpacing.space2,
            right: AppSpacing.space2,
            child: Container(
              padding: EdgeInsets.all(2.0),
              decoration: BoxDecoration(
                color: AppColorTokens.overlay,
                borderRadius: badgeRadius,
              ),
              child: Icon(
                Icons.play_circle_outline,
                color: AppColorTokens.onOverlayPrimary,
                size: AppSpacing.space6,
              ),
            ),
          ),
        if (nft.isOrdinal)
          Positioned(
            top: AppSpacing.space2,
            left: AppSpacing.space2,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.space2,
                vertical: 1.5,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFF7931A).withAlpha(220),
                borderRadius: badgeRadius,
              ),
              child: Text(
                'BTC',
                style: AppTypography.captionSm.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColorTokens.onOverlayPrimary,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildInfoSection(BuildContext context, NftModel nft) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space2,
        vertical: AppSpacing.space2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            nft.name,
            style: AppTypography.caption.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColorTokens.of(context).textPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          if (nft.floorPriceDisplay != null) ...[
            SizedBox(height: 2.0),
            Row(
              children: [
                Flexible(
                  flex: 0,
                  child: Text(
                    '${S.of(context).g_key_nft_floor_price}: ',
                    style: AppTypography.captionSm.copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppColorTokens.of(context).textSubtitle,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
                Expanded(
                  child: Text(
                    nft.floorPriceDisplay!,
                    style: AppTypography.captionSm.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppColorTokens.of(context).brand,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildThumbnail(NftModel nft) {
    if (nft.imageUrl != null && nft.imageUrl!.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: nft.imageUrl!,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        placeholder: (context, url) => _buildPlaceholder(nft),
        errorWidget: (context, url, error) => _buildPlaceholder(nft),
      );
    }
    return _buildPlaceholder(nft);
  }

  Widget _buildPlaceholder(NftModel nft) {
    final blueColor = AppColorTokens.of(context).brand;
    return Container(
      color: blueColor.withAlpha(20),
      child: Center(
        child: Icon(
          nft.isOrdinal ? Icons.currency_bitcoin : Icons.image_outlined,
          size: AppSpacing.space12,
          color: nft.isOrdinal ? const Color(0xFFF7931A) : blueColor,
        ),
      ),
    );
  }
}
