import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:n42_wallet/shared/utils/in_app_browser.dart';
import 'package:n42_wallet/features/news/api/news_api.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/app_home_top_bar.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';

class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  final NewsApi _newsApi = NewsApi();
  List<dynamic> _items = const [];
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (_failed) {
      setState(() {
        _loading = true;
        _failed = false;
      });
    }
    // The API keeps the merged feed (at most 120 items) in memory, so there is
    // nothing to gain from paging it again here.
    final data = await LocalAnalytics.instance.measure(
      ProductMetric.newsLoad,
      () => _newsApi.newsList(skip: 0, limit: 120),
      outcome: (data) => data['code'] != 200 || data['data'] is! List
          ? ProductResult.failed
          : (data['data'] as List).isEmpty
          ? ProductResult.empty
          : ProductResult.success,
    );
    if (!mounted) return;
    setState(() {
      _failed = data['code'] != 200;
      if (!_failed) _items = data['data'] as List<dynamic>;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppHomeTopBar(
            title: S.of(context).g_home_key2,
            onLeftImageClick: () {
              Scaffold.of(context).openDrawer();
            },
            onLeftImageUri: "assets/img/menu.png",
          ),
          Expanded(
            child: _loading
                ? const _NewsSkeleton()
                : RefreshIndicator(onRefresh: _load, child: _buildList()),
          ),
        ],
      ),
    );
  }

  Widget _buildList() {
    if (_items.isEmpty) {
      final s = S.of(context);
      return CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: AppEmptyState(
              icon: _failed ? Icons.cloud_off_outlined : Icons.article_outlined,
              title: _failed ? s.g_key_5 : s.g_news_empty,
              message: _failed ? s.g_iap_check_network : null,
              action: AppButton(
                label: s.g_key_retry,
                variant: AppButtonVariant.secondary,
                expand: false,
                onPressed: _load,
              ),
            ),
          ),
        ],
      );
    }
    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.only(bottom: AppSpacing.space16),
      itemCount: _items.length,
      itemBuilder: (context, index) {
        final item = _items[index] as Map<String, dynamic>;
        final link = item["link"] as String? ?? '';
        return _buildItem(
          item["title"] as String? ?? '',
          item["image"] as String? ?? '',
          _parsePubDate(item["pubDate"]),
          onTap: link.isNotEmpty
              ? () => InAppBrowser.open(context, link)
              : null,
        );
      },
    );
  }

  /// 解析 pubDate 字符串，提取日期时间部分
  String _parsePubDate(dynamic pubDate) {
    if (pubDate == null || pubDate is! String) return '';
    final dateStrList = pubDate.split(" ");
    if (dateStrList.length < 5) return pubDate;
    return dateStrList.sublist(1, 5).join(" ");
  }

  Widget _buildItem(
    String title,
    String imageUrl,
    String time, {
    GestureTapCallback? onTap,
  }) {
    final c = AppColorTokens.of(context);
    return InkWell(
      onTap: onTap,
      child: _NewsRow(
        text: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.headline.copyWith(color: c.textPrimary),
            ),
            SizedBox(height: AppSpacing.space2),
            Text(
              time,
              style: AppTypography.footnote.copyWith(color: c.textSecondary),
            ),
          ],
        ),
        image: imageUrl.isEmpty
            ? null
            : ImageNetWork(
                key: ValueKey(imageUrl),
                imageUrl: imageUrl,
                // The size also bounds the decoded bitmap.
                width: _NewsRow.imageSize.width,
                height: _NewsRow.imageSize.height,
                fit: BoxFit.cover,
                placeholder: "assets/img/default_img.png",
              ),
      ),
    );
  }
}

class _NewsRow extends StatelessWidget {
  const _NewsRow({required this.text, this.image});

  static const imageSize = Size(96, 72);

  final Widget text;
  final Widget? image;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(
      horizontal: AppSpacing.space8,
      vertical: AppSpacing.space6,
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: text),
        if (image != null) ...[
          SizedBox(width: AppSpacing.space6),
          ClipRRect(
            borderRadius: AppRadius.brMd,
            child: SizedBox.fromSize(size: imageSize, child: image),
          ),
        ],
      ],
    ),
  );
}

/// Static rows with the shape of [_NewsRow].
class _NewsSkeleton extends StatelessWidget {
  const _NewsSkeleton();

  @override
  Widget build(BuildContext context) {
    final fill = AppColorTokens.of(context).disabledBg;
    Widget bar(double width) => Container(
      width: width,
      height: 14,
      margin: EdgeInsets.only(bottom: AppSpacing.space4),
      decoration: BoxDecoration(color: fill, borderRadius: AppRadius.brPill),
    );
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: 8,
      itemBuilder: (_, _) => _NewsRow(
        text: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [bar(double.infinity), bar(160), bar(96)],
        ),
        image: ColoredBox(color: fill),
      ),
    );
  }
}
