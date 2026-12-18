// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

part of 'market_page.dart';

class _NewsTab extends StatelessWidget {
  final List<NewsArticle> articles;
  final bool loading;
  final String? error;
  final Future<void> Function() onRefresh;

  const _NewsTab({
    required this.articles,
    required this.loading,
    this.error,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 5,
        itemBuilder: (_, _) => const _NewsCardSkeleton(),
      );
    }
    if (articles.isEmpty) {
      return _EmptyState(
        icon: Icons.newspaper_outlined,
        message: S.of(context).g_news_empty,
        error: error,
        onRefresh: onRefresh,
      );
    }
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.builder(
        padding: EdgeInsets.only(top: AppSpacing.space2, bottom: 58.0),
        itemCount: articles.length,
        itemBuilder: (_, i) => _NewsCard(article: articles[i]),
      ),
    );
  }
}

class _NewsCard extends StatelessWidget {
  final NewsArticle article;
  const _NewsCard({required this.article});

  Widget _image(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    const size = 64.0;
    final fallback = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tokens.brand.withValues(alpha: 0.10),
        borderRadius: AppRadius.brMd,
        border: Border.all(color: tokens.border.withAlpha(60), width: 0.5),
      ),
      child: Icon(
        Icons.article_outlined,
        color: tokens.brandOnTint,
        size: 14.0,
      ),
    );
    final url = article.imageUrl;
    if (url == null || url.isEmpty) return fallback;
    return ClipRRect(
      borderRadius: AppRadius.brMd,
      child: ImageNetWork(
        imageUrl: url,
        width: size,
        height: size,
        fit: BoxFit.cover,
        builder: (context, imageUrl, placeholder) => CachedNetworkImage(
          imageUrl: imageUrl,
          width: size,
          height: size,
          fit: BoxFit.cover,
          placeholder: (_, _) => fallback,
          errorWidget: (_, _, _) => fallback,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    final textColor = tokens.textPrimary;
    final subColor = tokens.textSecondary;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space2,
      ),
      child: Material(
        color: tokens.bgSurface,
        borderRadius: AppRadius.brLg,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            final uri = Uri.tryParse(article.url);
            if (uri != null &&
                (uri.isScheme('https') || uri.isScheme('http'))) {
              InAppBrowser.open(context, article.url);
            }
          },
          borderRadius: AppRadius.brLg,
          highlightColor: tokens.brand.withValues(alpha: 0.08),
          child: Container(
            padding: EdgeInsets.all(AppSpacing.space6),
            decoration: BoxDecoration(
              border: Border.all(
                color: tokens.border.withAlpha(50),
                width: 0.5,
              ),
              borderRadius: AppRadius.brLg,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _image(context),
                SizedBox(width: AppSpacing.space6),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        article.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.caption.copyWith(
                          fontWeight: FontWeight.w600,
                          color: textColor,
                          height: 1.35,
                        ),
                      ),
                      SizedBox(height: AppSpacing.space4),
                      Row(
                        children: [
                          Flexible(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: AppSpacing.space4,
                                vertical: 1.0,
                              ),
                              decoration: BoxDecoration(
                                color: tokens.brand.withValues(alpha: 0.10),
                                borderRadius: AppRadius.brSm,
                              ),
                              child: Text(
                                article.sourceName,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTypography.captionSm.copyWith(
                                  color: tokens.brandOnTint,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: AppSpacing.space4),
                          Text(
                            article.timeAgo(),
                            style: AppTypography.captionSm.copyWith(
                              color: subColor,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                Container(
                  width: AppSpacing.space6,
                  height: AppSpacing.space6,
                  decoration: BoxDecoration(
                    color: tokens.bgBase,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.arrow_forward_ios,
                    size: 7.0,
                    color: subColor,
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

class _NewsCardSkeleton extends StatelessWidget {
  const _NewsCardSkeleton();

  @override
  Widget build(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    final fill = tokens.border.withAlpha(50);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space2,
      ),
      child: Container(
        padding: EdgeInsets.all(AppSpacing.space6),
        decoration: BoxDecoration(
          color: tokens.bgSurface,
          borderRadius: AppRadius.brLg,
          border: Border.all(color: tokens.border.withAlpha(50), width: 0.5),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: AppSpacing.space16,
              height: AppSpacing.space16,
              decoration: BoxDecoration(
                color: fill,
                borderRadius: AppRadius.brMd,
              ),
            ),
            SizedBox(width: AppSpacing.space6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    height: AppSpacing.space2,
                    decoration: BoxDecoration(
                      color: fill,
                      borderRadius: AppRadius.brSm,
                    ),
                  ),
                  SizedBox(height: AppSpacing.space2),
                  Container(
                    width: 80.0,
                    height: AppSpacing.space2,
                    decoration: BoxDecoration(
                      color: fill,
                      borderRadius: AppRadius.brSm,
                    ),
                  ),
                  SizedBox(height: AppSpacing.space4),
                  Container(
                    width: 36.0,
                    height: AppSpacing.space2,
                    decoration: BoxDecoration(
                      color: fill,
                      borderRadius: AppRadius.brSm,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
