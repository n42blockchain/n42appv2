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
    final isActive = index == bValue.wListIndex;
    final title = bValue.wInfoList[index]['title'] as String? ?? '';
    final host = _tabHost(bValue.wInfoList[index]);
    return Dismissible(
      key: ValueKey('tab_${bValue.wvcList[index].hashCode}'),
      direction: DismissDirection.up,
      onDismissed: (_) {
        bValue.wListDelete(index);
      },
      background: Container(
        alignment: Alignment.center,
        child: Icon(
          Icons.close,
          color: AppColorTokens.of(context).textSubtitle,
          size: AppSpacing.space12,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            bValue.wListShow(index);
          },
          borderRadius: AppRadius.brXl,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            clipBehavior: Clip.antiAlias,
            foregroundDecoration: BoxDecoration(
              borderRadius: AppRadius.brXl,
              border: isActive
                  ? Border.all(
                      color: AppColorTokens.of(context).brand,
                      width: 1.5,
                    )
                  : null,
            ),
            decoration: BoxDecoration(
              borderRadius: AppRadius.brXl,
              color: isActive
                  ? AppColorTokens.of(context).brandSubtle
                  : AppColorTokens.of(context).bgSurface,
            ),
            child: _buildTabPreview(bValue, index, isActive, title, host),
          ),
        ),
      ),
    );
  }

  Widget _buildTabPreview(
    BrowserProvider bValue,
    int index,
    bool isActive,
    String title,
    String host,
  ) {
    final c = AppColorTokens.of(context);
    final info = bValue.wInfoList[index];
    final openUrl = info['openUrl'] as String? ?? '';
    final progress = (info['progress'] as num?)?.toDouble() ?? 0;

    return Padding(
      padding: EdgeInsets.fromLTRB(AppSpacing.space6, 0, 0, AppSpacing.space6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isActive ? Icons.check_circle : Icons.language,
                size: 20,
                color: isActive ? c.brandOnTint : c.textSecondary,
              ),
              const Spacer(),
              AppTapArea(
                onTap: () => bValue.wListDelete(index),
                tooltip: S.of(context).g_a11y_close,
                child: Image.asset(
                  "assets/browser/close.png",
                  color: isActive ? c.brand : c.textPrimary,
                  width: 14.0,
                  height: 14.0,
                ),
              ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: AppSpacing.space6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title.isNotEmpty ? title : host,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.headline.copyWith(
                      color: c.textPrimary,
                    ),
                  ),
                  SizedBox(height: AppSpacing.space2),
                  Flexible(
                    child: Text(
                      openUrl,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.footnote.copyWith(
                        color: c.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (info['load'] == true)
            Padding(
              padding: EdgeInsets.only(right: AppSpacing.space6),
              child: LinearProgressIndicator(
                value: progress > 0 ? progress : null,
                backgroundColor: c.disabledBg,
                color: c.brandFill,
              ),
            ),
        ],
      ),
    );
  }
}
