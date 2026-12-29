part of 'browser_page.dart';

/// Tab grid view builders for BrowserPage.
extension _BrowserPageTabs on _BrowserPageState {
  /// Host lookup is cached per URL on the mutable tab info map so rebuilding
  /// the grid (e.g. on a loading progress tick) never re-parses every URL.
  String _tabHost(Map<String, dynamic> info) {
    final url = info['openUrl'] as String? ?? '';
    if (info['hostUrl'] == url && info['host'] is String) {
      return info['host'] as String;
    }
    final host = Uri.tryParse(url)?.host ?? '';
    info['hostUrl'] = url;
    info['host'] = host;
    return host;
  }

  Widget _buildTabGridView(BrowserProvider bValue) {
    return GridView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      itemCount: bValue.wvcList.length,
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220,
        childAspectRatio: 0.82,
        crossAxisSpacing: AppSpacing.space6,
        mainAxisSpacing: AppSpacing.space6,
      ),
      itemBuilder: (context, int index) => _buildTabCard(bValue, index),
    );
  }

  Widget _buildTabCard(BrowserProvider bValue, int index) {
    final tokens = AppColorTokens.of(context);
    final isActive = index == bValue.wListIndex;
    final info = bValue.wInfoList[index];
    final title = info['title'] as String? ?? '';
    final openUrl = info['openUrl'] as String? ?? '';
    final host = _tabHost(info);
    final letter = host.isNotEmpty
        ? host.replaceFirst('www.', '')[0].toUpperCase()
        : '?';

    return RepaintBoundary(
      child: Dismissible(
        key: ValueKey('tab_${bValue.wvcList[index].hashCode}'),
        direction: DismissDirection.up,
        onDismissed: (_) => bValue.wListDelete(index),
        background: Container(
          decoration: BoxDecoration(
            color: tokens.brandSubtle,
            borderRadius: AppRadius.brXl,
          ),
          alignment: Alignment.center,
          child: Icon(
            Icons.close,
            color: tokens.brand,
            size: AppSpacing.space12,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => bValue.wListShow(index),
            borderRadius: AppRadius.brXl,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              decoration: BoxDecoration(
                borderRadius: AppRadius.brXl,
                color: isActive ? tokens.brandSubtle : tokens.bgSurface,
                boxShadow: Theme.of(context).brightness == Brightness.dark
                    ? null
                    : [
                        BoxShadow(
                          color: AppColorTokens.shadow.withValues(alpha: 0.08),
                          offset: const Offset(0, 2),
                          blurRadius: 8,
                        ),
                      ],
              ),
              // Paint the border above the clipped header so the rounded
              // corners stay continuous instead of being covered by the child.
              foregroundDecoration: BoxDecoration(
                borderRadius: AppRadius.brXl,
                border: isActive
                    ? Border.all(color: tokens.brand, width: 1.5)
                    : Theme.of(context).brightness == Brightness.dark
                    ? Border.all(color: tokens.border)
                    : null,
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildTabCardHeader(
                    bValue,
                    index,
                    isActive,
                    title,
                    host,
                    letter,
                  ),
                  Divider(height: 1, color: tokens.brandSubtle),
                  Expanded(child: _buildTabPreview(info, title, host, openUrl)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabPreview(
    Map<String, dynamic> info,
    String title,
    String host,
    String openUrl,
  ) {
    final tokens = AppColorTokens.of(context);
    final progress = (info['progress'] as num?)?.toDouble() ?? 0;
    final isLoading = info['load'] == true;
    final securityInfo = openUrl.isEmpty
        ? null
        : DAppSecurityService.check(openUrl);

    return Padding(
      padding: EdgeInsets.all(AppSpacing.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 52.0,
            decoration: BoxDecoration(
              borderRadius: AppRadius.brMd,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  tokens.brandSubtle,
                  tokens.brand.withValues(alpha: 0.04),
                ],
              ),
            ),
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
            child: Row(
              children: [
                DAppSecurityIcon(info: securityInfo, size: 22),
                SizedBox(width: AppSpacing.space2),
                Expanded(
                  child: Text(
                    host.isNotEmpty ? host : S.of(context).g_a11y_new_tab,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.captionSm.copyWith(
                      color: tokens.brandOnTint,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.space4),
          Text(
            title.isNotEmpty ? title : (host.isNotEmpty ? host : openUrl),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.bodySm.copyWith(
              color: tokens.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: AppSpacing.space2),
          Text(
            openUrl,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.captionSm.copyWith(color: tokens.textSubtitle),
          ),
          const Spacer(),
          if (isLoading)
            ClipRRect(
              borderRadius: BorderRadius.circular(499.5),
              child: LinearProgressIndicator(
                minHeight: AppSpacing.space2,
                value: progress > 0 ? progress : null,
                backgroundColor: tokens.brandSubtle,
                color: tokens.brand,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTabCardHeader(
    BrowserProvider bValue,
    int index,
    bool isActive,
    String title,
    String host,
    String letter,
  ) {
    final tokens = AppColorTokens.of(context);
    return Container(
      color: tokens.bgBase,
      padding: EdgeInsets.symmetric(
        vertical: AppSpacing.space2,
        horizontal: AppSpacing.space4,
      ),
      child: Row(
        children: [
          Container(
            width: AppSpacing.space8,
            height: AppSpacing.space8,
            decoration: BoxDecoration(
              color: isActive ? tokens.brand : tokens.brandSubtle,
              borderRadius: AppRadius.brSm,
            ),
            alignment: Alignment.center,
            child: Text(
              letter,
              style: AppTypography.captionSm.copyWith(
                color: isActive ? Colors.white : tokens.brandOnTint,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(width: AppSpacing.space2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title.isNotEmpty ? title : host,
                  style: AppTypography.captionSm.copyWith(
                    color: tokens.textPrimary,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (title.isNotEmpty && host.isNotEmpty)
                  Text(
                    host,
                    style: AppTypography.captionSm.copyWith(
                      color: tokens.textSubtitle,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          // 44pt hit area around the 14pt close icon.
          AppTapArea(
            onTap: () => bValue.wListDelete(index),
            tooltip: S.of(context).g_a11y_close,
            child: Container(
              width: 18.0,
              height: 18.0,
              padding: EdgeInsets.all(AppSpacing.space2),
              child: Image.asset(
                "assets/browser/close.png",
                color: tokens.brand,
                width: 14.0,
                height: 14.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
