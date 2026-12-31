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
    if (loading && articles.isEmpty) {
      return const _RowsSkeleton();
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
        padding: EdgeInsets.only(
          top: AppSpacing.space4,
          bottom: AppSpacing.space16,
        ),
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
        color: tokens.disabledBg,
        borderRadius: AppRadius.brMd,
      ),
      child: Icon(
        Icons.article_outlined,
        color: tokens.textSecondary,
        size: 24,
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
      padding: EdgeInsets.only(
        left: AppSpacing.space8,
        right: AppSpacing.space8,
        bottom: AppSpacing.space4,
      ),
      child: AppCard(
        onTap: () {
          final uri = Uri.tryParse(article.url);
          if (uri != null && (uri.isScheme('https') || uri.isScheme('http'))) {
            InAppBrowser.open(context, article.url);
          }
        },
        padding: EdgeInsets.all(AppSpacing.space6),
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
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.subheadline.copyWith(
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                  SizedBox(height: AppSpacing.space4),
                  Text(
                    '${article.sourceName} · ${article.timeAgo()}',
                    style: AppTypography.footnote.copyWith(color: subColor),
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
