part of 'wallet_coin_add_all.dart';

/// Search-tab UI widgets for [_WalletCoinAddAllState].
extension _WalletCoinAddAllSearchUI on _WalletCoinAddAllState {
  Widget coinListWidget() {
    if (_catalogError != null) return _buildCatalogError();
    if (load == Load.loading && coinlist.isEmpty) {
      return const SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: TransactionRowsSkeleton(rows: 8),
      );
    }

    if (_filtering) {
      if (coinlistSeach.isEmpty) {
        return AppEmptyState(
          icon: Icons.search_off_rounded,
          title: S.of(context).g_market_no_results,
        );
      }
      return ListView.builder(
        itemCount: coinlistSeach.length,
        itemBuilder: (context, int index) => coinItem(coinlistSeach[index]),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        if (load == Load.finish) await getChainList();
      },
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          if (_popularTokens.isNotEmpty)
            SliverToBoxAdapter(child: _buildPopularSection()),
          if (_visibleCoins.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: AppEmptyState(
                icon: Icons.toll_outlined,
                title: S.of(context).g_key_132,
              ),
            ),
          SliverList.builder(
            itemCount: _visibleCoins.length,
            itemBuilder: (context, index) => coinItem(_visibleCoins[index]),
          ),
        ],
      ),
    );
  }

  /// Catalog failures used to be a bare toast of the backend's raw message
  /// ("unauthorized"), leaving a blank page with no way forward. Show a
  /// localized explanation and a retry instead; Custom Token remains usable.
  Widget _buildCatalogError() {
    return SingleChildScrollView(
      child: AppEmptyState(
        icon: Icons.cloud_off_outlined,
        title: _catalogError ?? S.of(context).g_key_5,
        action: AppButton(
          label: S.of(context).g_key_retry,
          variant: AppButtonVariant.secondary,
          expand: false,
          onPressed: load == Load.loading ? null : () => getChainList(),
          loading: load == Load.loading,
        ),
      ),
    );
  }

  Widget _buildPopularSection() {
    final sectionTitle = AppTypography.footnote.copyWith(
      color: AppColorTokens.of(context).textSecondary,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(S.of(context).g_ui_popular_tokens, style: sectionTitle),
        SizedBox(height: AppSpacing.space4),
        // Grows with Dynamic Type so the two-line chips do not clip.
        SizedBox(
          height: MediaQuery.textScalerOf(context).scale(52),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _popularTokens.length,
            itemBuilder: (context, index) =>
                _popularChip(_popularTokens[index]),
          ),
        ),
        SizedBox(height: AppSpacing.space12),
        Text(S.of(context).g_key_9, style: sectionTitle),
        SizedBox(height: AppSpacing.space4),
      ],
    );
  }

  Widget _popularChip(Map<String, dynamic> item) {
    final c = AppColorTokens.of(context);
    final bool isAdded = item['isAdd'] == true;
    final String sym = item['coin_name']?.toString() ?? '';
    final String chainName = item['chain_name']?.toString() ?? '';
    final String fullname = item['fullname']?.toString() ?? sym;

    return Padding(
      padding: EdgeInsetsDirectional.only(end: AppSpacing.space4),
      child: Material(
        color: c.bgSurface,
        borderRadius: AppRadius.brPill,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: isAdded
              ? null
              : () {
                  if (item['edit'] == true) return;
                  addCoinToken(item);
                },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TokenIcon(
                  'https://api.n42.world/market/v1/r/coinImage/$fullname.png',
                  size: 28,
                ),
                SizedBox(width: AppSpacing.space4),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sym,
                      style: AppTypography.subheadline.copyWith(
                        fontWeight: FontWeight.w600,
                        color: c.textPrimary,
                      ),
                    ),
                    Text(
                      chainName,
                      style: AppTypography.footnote.copyWith(
                        color: c.textSecondary,
                      ),
                    ),
                  ],
                ),
                SizedBox(width: AppSpacing.space6),
                if (item['edit'] == true)
                  const SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                else
                  Icon(
                    isAdded ? Icons.check : Icons.add,
                    size: 18,
                    color: isAdded ? c.success : c.brandOnTint,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget coinItem(Map<String, dynamic> rowValue) {
    final String fullname =
        (rowValue['fullname'] ?? rowValue['coin_name'] ?? '--').toString();
    final String symbol = (rowValue['coin_name'] ?? '').toString();
    final bool isAdded = rowValue['isAdd'] == true;
    final bool isContract = rowValue['contract'].toString().isNotEmpty;

    return TokenListRow(
      iconUrl: switch (fullname) {
        'LoveCoin' => rowValue['icon']?.toString() ?? '',
        'Base' =>
          "${AppConfig.apiUrl['n42Browser']}/static/${rowValue['coin_name']}.png",
        _ => 'https://api.n42.world/market/v1/r/coinImage/$fullname.png',
      },
      name: fullname,
      detail: isContract
          ? '$symbol · ${rowValue['chain_name']}(${rowValue['rules']})'
          : symbol,
      trailing: rowValue['canEdit'] != true && rowValue['edit'] != true
          ? null
          : TokenToggleButton(
              added: isAdded,
              busy: rowValue['edit'] == true,
              onTap: () {
                if (isAdded) {
                  isContract ? removeCoinToken(rowValue) : removeCoin(rowValue);
                } else {
                  isContract ? addCoinToken(rowValue) : addCoin(rowValue);
                }
              },
            ),
    );
  }
}
