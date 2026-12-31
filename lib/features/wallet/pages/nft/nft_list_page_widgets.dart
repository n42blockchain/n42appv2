// ignore_for_file: invalid_use_of_protected_member

part of 'nft_list_page.dart';

final _gridDelegate = SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisCount: 2,
  crossAxisSpacing: AppSpacing.space6,
  mainAxisSpacing: AppSpacing.space6,
  childAspectRatio: 0.75,
);

extension _NftListPageWidgets on _NftListPageState {
  Widget buildSearchBar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space4,
      ),
      child: AppTextField(
        controller: _searchController,
        hint: S.of(context).g_key_nft_search_hint,
        prefix: Icon(
          Icons.search,
          size: 20,
          color: AppColorTokens.of(context).textSecondary,
        ),
        suffix: _query.isNotEmpty
            ? IconButton(
                tooltip: MaterialLocalizations.of(context).clearButtonTooltip,
                icon: const Icon(Icons.clear, size: 20),
                onPressed: () {
                  _searchController.clear();
                  _updateView(() => _query = '');
                },
              )
            : null,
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

    if (!_nfts.any((n) => n.balance > 0)) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        0,
        AppSpacing.space4,
        AppSpacing.space4,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Wrap(
              spacing: AppSpacing.space4,
              runSpacing: AppSpacing.space4,
              children: [
                if (filters.length > 1)
                  for (final (type, label) in filters)
                    AppFilterChip(
                      label: label,
                      selected: _filter == type,
                      onSelected: (_) => _updateView(() => _filter = type),
                    ),
                if (_spamCount > 0) _buildSpamToggle(context),
              ],
            ),
          ),
          _buildGroupToggle(context),
        ],
      ),
    );
  }

  /// S4 v2: 按系列分组视图开关。
  Widget _buildGroupToggle(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    return IconButton(
      onPressed: () =>
          _updateView(() => _groupByCollection = !_groupByCollection),
      tooltip: S.of(context).g_a11y_group_by_collection,
      isSelected: _groupByCollection,
      color: tokens.textSecondary,
      selectedIcon: Icon(Icons.dashboard, color: tokens.brand),
      icon: const Icon(Icons.dashboard_outlined),
    );
  }

  /// S4: 隐藏/显示疑似垃圾 NFT 的开关。
  Widget _buildSpamToggle(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    final color = _hideSpam ? tokens.brandOnTint : tokens.textSecondary;
    return Semantics(
      toggled: _hideSpam,
      child: Material(
        color: _hideSpam ? tokens.brandSubtle : tokens.disabledBg,
        borderRadius: AppRadius.brPill,
        child: InkWell(
          onTap: () => _updateView(() => _hideSpam = !_hideSpam),
          borderRadius: AppRadius.brPill,
          child: Container(
            constraints: BoxConstraints(minHeight: AppTouch.target),
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _hideSpam ? Icons.shield : Icons.shield_outlined,
                  size: 18,
                  color: color,
                ),
                SizedBox(width: AppSpacing.space2),
                Flexible(
                  child: Text(
                    '${S.of(context).g_key_nft_hide_spam} ($_spamCount)',
                    style: AppTypography.footnote.copyWith(color: color),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildLoading(BuildContext context) {
    final c = AppColorTokens.of(context);
    return ExcludeSemantics(
      child: GridView.builder(
        padding: EdgeInsets.all(AppSpacing.space8),
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: _gridDelegate,
        itemCount: 6,
        itemBuilder: (context, _) => DecoratedBox(
          decoration: BoxDecoration(
            color: c.bgSurface,
            borderRadius: AppRadius.brXl,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: c.disabledBg,
                    borderRadius: AppRadius.brXl,
                  ),
                ),
              ),
              Container(
                width: 90,
                height: 14,
                margin: EdgeInsets.all(AppSpacing.space6),
                decoration: BoxDecoration(
                  color: c.disabledBg,
                  borderRadius: AppRadius.brSm,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildError(BuildContext context) => _buildMessage(
    context,
    Icons.cloud_off_outlined,
    S.of(context).g_key_nft_error_retry,
  );

  // The gallery service reports a failed load as an empty list, so the empty
  // state offers a retry too.
  Widget buildEmpty(BuildContext context) => _buildMessage(
    context,
    Icons.collections_outlined,
    S.of(context).g_key_nft_no_items,
    retry: _nfts.isEmpty,
  );

  Widget _buildMessage(
    BuildContext context,
    IconData icon,
    String title, {
    bool retry = true,
  }) => Center(
    child: SingleChildScrollView(
      child: AppEmptyState(
        icon: icon,
        title: title,
        action: retry
            ? AppButton(
                label: S.of(context).g_key_aa_retry,
                variant: AppButtonVariant.secondary,
                expand: false,
                onPressed: _retry,
              )
            : null,
      ),
    ),
  );

  Widget buildGrid(BuildContext context, List<NftModel> nfts) {
    return GridView.builder(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space16,
      ),
      gridDelegate: _gridDelegate,
      itemCount: nfts.length,
      itemBuilder: (context, index) => _buildNftCard(context, nfts[index]),
    );
  }

  /// S4 v2: 按系列分组渲染（每组系列标题 + 2 列网格）。
  Widget buildGroupedView(BuildContext context, List<NftModel> nfts) {
    final groups = NftGalleryUtils.groupByCollection(nfts);
    final c = AppColorTokens.of(context);

    return CustomScrollView(
      slivers: [
        for (final g in groups) ...[
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.space8,
              AppSpacing.space4,
              AppSpacing.space8,
              AppSpacing.space4,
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
                      style: AppTypography.headline.copyWith(
                        color: c.textPrimary,
                      ),
                    ),
                  ),
                  Text(
                    '${g.items.length}',
                    style: AppTypography.footnote.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
            sliver: SliverGrid(
              gridDelegate: _gridDelegate,
              delegate: SliverChildBuilderDelegate(
                (context, i) => _buildNftCard(context, g.items[i]),
                childCount: g.items.length,
              ),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: AppSpacing.space4)),
        ],
        SliverToBoxAdapter(child: SizedBox(height: AppSpacing.space8)),
      ],
    );
  }

  Widget _buildNftCard(BuildContext context, NftModel nft) {
    final c = AppColorTokens.of(context);
    final selected = _isSelected(nft);
    final selectable = NftBatchTransferUtils.isBatchTransferable(nft);
    return Semantics(
      button: true,
      selected: _selectionMode ? selected : null,
      child: Material(
        color: c.bgSurface,
        borderRadius: AppRadius.brXl,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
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
            // In front of the image, so the ring does not move the content.
            foregroundDecoration: selected
                ? BoxDecoration(
                    borderRadius: AppRadius.brXl,
                    border: Border.all(color: c.brand, width: 2),
                  )
                : null,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _buildImageSection(nft, selected, selectable)),
                _buildInfoSection(context, nft),
              ],
            ),
          ),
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
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected
            ? tokens.brandFill
            : enabled
            ? AppColorTokens.overlay
            : tokens.disabledBg,
        border: enabled
            ? Border.all(color: AppColorTokens.onOverlayPrimary, width: 1.5)
            : null,
      ),
      child: selected
          ? Icon(Icons.check, color: tokens.onBrandFill, size: 16)
          : enabled
          ? null
          : Icon(Icons.block, color: tokens.textSecondary, size: 16),
    );
  }

  Widget _buildImageSection(NftModel nft, bool selected, bool selectable) {
    Widget badge(Widget child) => Container(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4, vertical: 2),
      decoration: BoxDecoration(
        color: AppColorTokens.overlay,
        borderRadius: AppRadius.brPill,
      ),
      child: child,
    );
    return Stack(
      fit: StackFit.expand,
      children: [
        _buildThumbnail(nft),
        if (_selectionMode)
          Positioned(
            top: AppSpacing.space4,
            right: AppSpacing.space4,
            child: _buildSelectionBadge(
              context,
              selected: selected,
              enabled: selectable,
            ),
          ),
        if (nft.hasVideo)
          Positioned(
            bottom: AppSpacing.space4,
            right: AppSpacing.space4,
            child: badge(
              const Icon(
                Icons.play_circle_outline,
                color: AppColorTokens.onOverlayPrimary,
                size: 18,
              ),
            ),
          ),
        if (nft.isOrdinal)
          Positioned(
            top: AppSpacing.space4,
            left: AppSpacing.space4,
            child: badge(
              Text(
                'BTC',
                style: AppTypography.caption.copyWith(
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
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space6,
        vertical: AppSpacing.space4,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            nft.name,
            style: AppTypography.subheadline.copyWith(
              fontWeight: FontWeight.w600,
              color: c.textPrimary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          if (nft.floorPriceDisplay != null)
            Wrap(
              spacing: AppSpacing.space2,
              children: [
                Text(
                  S.of(context).g_key_nft_floor_price,
                  style: AppTypography.footnote.copyWith(
                    color: c.textSecondary,
                  ),
                ),
                Text(
                  nft.floorPriceDisplay!,
                  style: AppTypography.footnote.copyWith(
                    fontWeight: FontWeight.w500,
                    color: c.textPrimary,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildThumbnail(NftModel nft) {
    if (nft.imageUrl != null && nft.imageUrl!.isNotEmpty) {
      return LayoutBuilder(
        builder: (context, cell) => CachedNetworkImage(
          imageUrl: nft.imageUrl!,
          fit: BoxFit.cover,
          // Decode at cell size; originals are often several thousand pixels.
          memCacheWidth:
              (cell.maxWidth * MediaQuery.devicePixelRatioOf(context)).ceil(),
          placeholder: (context, url) => _buildPlaceholder(nft),
          errorWidget: (context, url, error) => _buildPlaceholder(nft),
        ),
      );
    }
    return _buildPlaceholder(nft);
  }

  Widget _buildPlaceholder(NftModel nft) {
    final c = AppColorTokens.of(context);
    return ColoredBox(
      color: c.disabledBg,
      child: Center(
        child: Icon(
          nft.isOrdinal ? Icons.currency_bitcoin : Icons.image_outlined,
          size: 32,
          color: c.textTertiary,
        ),
      ),
    );
  }
}
