part of 'wallet_list.dart';

mixin _WalletListTilesMixin on _WalletListActionsMixin {
  Widget _buildList() {
    final state = this as _WalletListState;
    final allWallets = state.walletList;
    final filteredWallets = state._filteredWalletList;
    if (filteredWallets.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: AppEmptyState(
          icon: Icons.account_balance_wallet_outlined,
          title: S.of(context).g_key_132,
          action: AppButton(
            label: S.of(context).g_key_wallet_c32,
            expand: false,
            onPressed: state._openAddWalletSheet,
          ),
        ),
      );
    }

    // Pre-build index map for O(1) lookup
    final indexMap = {
      for (var i = 0; i < allWallets.length; i++) allWallets[i]: i,
    };

    final hdWallets = <_IndexedWallet>[];
    final singleWallets = <_IndexedWallet>[];
    for (final info in filteredWallets) {
      final w = _IndexedWallet(info, indexMap[info] ?? 0);
      if (info.hasMnemonic) {
        hdWallets.add(w);
      } else {
        singleWallets.add(w);
      }
    }

    final rows = <Object>[
      if (hdWallets.isNotEmpty) S.of(context).g_wallet_group_hd,
      ...hdWallets,
      if (singleWallets.isNotEmpty) S.of(context).g_wallet_group_single,
      ...singleWallets,
    ];
    return SliverPadding(
      padding: AppSpacing.pageHorizontal,
      sliver: SliverList.builder(
        itemCount: rows.length,
        itemBuilder: (_, i) => switch (rows[i]) {
          final _IndexedWallet w => _walletTile(w.info, w.index),
          final label => Padding(
            padding: EdgeInsets.only(top: AppSpacing.space6),
            child: WalletGroupLabel('$label'),
          ),
        },
      ),
    );
  }

  Widget _walletTile(WalletInfo info, int index) {
    final c = AppColorTokens.of(context);
    final isActive = ref.read(wapBridgeProvider).walletIndex == index;

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      child: Slidable(
        key: ValueKey('wallet_$index'),
        endActionPane: ActionPane(
          motion: const DrawerMotion(),
          extentRatio: 0.45,
          children: [
            SlidableAction(
              onPressed: (_) => _onManage(info, index),
              backgroundColor: c.brandFill,
              foregroundColor: c.onBrandFill,
              icon: Icons.edit_outlined,
              label: S.of(context).g_key_110,
              borderRadius: AppRadius.brXl,
            ),
            if (!isActive && info.mainWallet != true)
              SlidableAction(
                onPressed: (_) => _onDelete(info),
                backgroundColor: c.dangerFill,
                foregroundColor: c.onBrandFill,
                icon: Icons.delete_outline,
                label: S.of(context).g_key_113,
                borderRadius: AppRadius.brXl,
              ),
          ],
        ),
        child: _walletCard(info, index, isActive),
      ),
    );
  }

  Widget _walletCard(WalletInfo info, int index, bool isActive) {
    final c = AppColorTokens.of(context);
    final (icon, kind) = walletKind(context, info);
    final chains = info.coinInfo?.keys.toList() ?? const <String>[];
    final more = chains.length > 3 ? ' +${chains.length - 3}' : '';
    return AppCard(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space6,
        AppSpacing.space2,
        AppSpacing.space6,
      ),
      onTap: () => isActive ? _onManage(info, index) : _switchWallet(index),
      child: Row(
        spacing: AppSpacing.space6,
        children: [
          Semantics(
            label: kind,
            selected: isActive,
            child: isActive
                ? CircleAvatar(
                    radius: 20,
                    backgroundColor: c.brandFill,
                    foregroundColor: c.onBrandFill,
                    child: const Icon(Icons.check_rounded, size: 22),
                  )
                : WalletRowIcon(icon),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  info.walletName ?? '-',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.headline.copyWith(color: c.textPrimary),
                ),
                Text(
                  [
                    if (info.watchOnly || info.isMpc) kind,
                    if (chains.isNotEmpty) '${chains.take(3).join(' · ')}$more',
                  ].join(' · '),
                  style: AppTypography.footnote.copyWith(
                    color: c.textSecondary,
                  ),
                ),
                if (info.tags.isNotEmpty) ...[
                  SizedBox(height: AppSpacing.space2),
                  Wrap(
                    spacing: AppSpacing.space2,
                    runSpacing: AppSpacing.space2,
                    children: [
                      for (final tag in info.tags) AppBadge(label: tag),
                    ],
                  ),
                ],
              ],
            ),
          ),
          AppTapArea(
            tooltip: S.of(context).g_key_110,
            customBorder: const CircleBorder(),
            onTap: () => _onManage(info, index),
            child: Icon(Icons.more_horiz_rounded, color: c.textSecondary),
          ),
        ],
      ),
    );
  }
}
