part of 'address_book_list.dart';

/// Item builder mixin for [_AddressBookListState].
///
/// Builds list items including the contact card layout, avatar with
/// chain-icon badge, and swipe-to-delete / picker-mode behaviors.
mixin _AddressBookListItemMixin on State<AddressBookList> {
  // Provided by _AddressBookListState
  List<AddressBookModel> get filteredItems;
  bool get isPickerMode;
  Future<void> Function(AddressBookModel info) get navigateToEdit;
  Future<bool> Function(AddressBookModel info) get confirmDelete;
  Future<void> Function(AddressBookModel info) get deleteItem;

  Widget buildItem(BuildContext context, int index) {
    final info = filteredItems[index];

    if (isPickerMode) {
      return _buildItemContent(
        context,
        info,
        onTap: () => Navigator.pop(context, info.address),
      );
    }

    return Dismissible(
      key: ValueKey(info.id ?? '${info.address}_$index'),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) => confirmDelete(info),
      onDismissed: (_) => deleteItem(info),
      background: Padding(
        padding: _rowMargin,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppColorTokens.of(context).dangerFill,
            borderRadius: AppRadius.brXl,
          ),
          child: Align(
            alignment: AlignmentDirectional.centerEnd,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.space12),
              child: Icon(
                Icons.delete_outline,
                color: AppColorTokens.of(context).onBrandFill,
              ),
            ),
          ),
        ),
      ),
      child: _buildItemContent(
        context,
        info,
        onTap: () => navigateToEdit(info),
      ),
    );
  }

  EdgeInsets get _rowMargin => EdgeInsets.fromLTRB(
    AppSpacing.space8,
    0,
    AppSpacing.space8,
    AppSpacing.space4,
  );

  Widget _buildItemContent(
    BuildContext context,
    AddressBookModel info, {
    required VoidCallback onTap,
  }) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: _rowMargin,
      child: AppCard(
        onTap: onTap,
        child: Row(
          spacing: AppSpacing.space6,
          children: [
            _buildAvatar(info),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    spacing: AppSpacing.space4,
                    children: [
                      Flexible(
                        child: Text(
                          info.name ?? '',
                          style: AppTypography.headline.copyWith(
                            color: c.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (info.coinName?.isNotEmpty ?? false)
                        Text(
                          info.coinName!,
                          style: AppTypography.footnote.copyWith(
                            color: c.textSecondary,
                          ),
                        ),
                    ],
                  ),
                  EnsAddressText(
                    address: info.address ?? '',
                    coinType: info.coinName ?? 'ETH',
                    style: AppTypography.footnote.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
                  if (info.desc?.isNotEmpty ?? false)
                    Text(
                      info.desc!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.footnote.copyWith(
                        color: c.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
            if (!isPickerMode)
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: c.textTertiary,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(AddressBookModel info) {
    final c = AppColorTokens.of(context);
    final name = (info.name ?? '').trim();
    return Stack(
      clipBehavior: Clip.none,
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor: c.brandSubtle,
          child: Text(
            name.isEmpty ? '?' : name.characters.first.toUpperCase(),
            textScaler: TextScaler.noScaling,
            style: AppTypography.headline.copyWith(color: c.brandOnTint),
          ),
        ),
        Positioned(
          right: -4,
          bottom: -4,
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: c.bgSurface,
            ),
            padding: const EdgeInsets.all(2),
            child: ClipOval(
              child: info.coinName == CoinType.N.name
                  ? Image.asset('assets/img/ast.png', cacheWidth: 48)
                  : ImageNetWork(
                      imageUrl: info.coinIcon ?? '',
                      width: 16,
                      height: 16,
                      placeholder: 'assets/img/list_default.png',
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
