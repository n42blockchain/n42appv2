import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/browser/api/browser_api.dart';
import 'package:n42_wallet/features/browser/models/browser_collection_model.dart';
import 'package:n42_wallet/features/browser/pages/browser_collection_info.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/generated/l10n.dart';

class BrowserCollectionList extends StatefulWidget {
  final int type; //0点击列表项，立刻返回上一页，并带回地址；1点击列表项，跳转收藏详情页
  const BrowserCollectionList({this.type = 0, super.key});

  @override
  State<BrowserCollectionList> createState() => _BrowserCollectionListState();
}

class _BrowserCollectionListState extends State<BrowserCollectionList> {
  late final BrowserApi browserApi = BrowserApi();

  List<BrowserCollectionModel> collectionList = [];
  int pageSize = 20;
  int pageNum = 1;
  bool lastPage = false;
  Load loading = Load.finish;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    refreshCollectionList();
  }

  Future<void> refreshCollectionList() async {
    await _loadCollectionPage(pageToLoad: 1, replace: true);
  }

  Future<void> moreCollectionList() async {
    await _loadCollectionPage(pageToLoad: pageNum + 1, replace: false);
  }

  Future<void> _loadCollectionPage({
    required int pageToLoad,
    required bool replace,
  }) async {
    if (loading == Load.loading || (!replace && lastPage)) return;
    final requestId = ++_requestId;
    loading = Load.loading;
    if (mounted) {
      setState(() {});
    }

    try {
      final cList = await browserApi.selectBrowserCollection(
        pageNum: pageToLoad,
        pageSize: pageSize,
      );
      if (requestId != _requestId) return;
      if (!mounted) return;
      if (replace) {
        collectionList.clear();
        lastPage = false;
      }
      pageNum = pageToLoad;
      lastPage = cList.length < pageSize;
      collectionList.addAll(cList);
    } catch (e) {
      AppLogger.w('BrowserCollection', 'load failed: $e');
    } finally {
      if (mounted) {
        loading = Load.finish;
        setState(() {});
      }
    }
  }

  Future<void> deleteCollection(int index) async {
    if (index < 0 || index >= collectionList.length) return;
    BrowserCollectionModel bcm = collectionList[index];
    final confirmed = await AppDialog.confirm(
      context,
      title: S.of(context).g_key_113,
      message: S.of(context).g_ui3_delete_bookmark_confirm,
      confirmText: S.of(context).g_key_113,
      danger: true,
    );
    if (!confirmed || !mounted) return;
    _requestId++;
    await browserApi.deleteBrowserCollection(bcm.id!);
    if (!mounted) return;
    collectionList.removeWhere((element) => element.id == bcm.id);
    setState(() {});
    ToastUtils.show(S.of(context).g_key_address_5);
  }

  /// 导航到收藏详情页并处理返回结果
  Future<void> _navigateToInfo(BrowserCollectionModel bcm, int index) async {
    String? edit = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => BrowserCollectionInfo(bcm)),
    );
    if (!mounted) return;
    if (edit != null) {
      _requestId++;
      if (edit == "delete") {
        collectionList.removeWhere((element) => element.id == bcm.id);
      }
      setState(() {});
    }
  }

  /// Cached site initial per URL so list rebuilds don't re-parse every URI.
  static final Map<String, String> _siteLetterCache = {};

  String _siteLetter(String? url, String? name) {
    final trimmedName = (name ?? '').trim();
    final fallback = trimmedName.isEmpty ? '?' : trimmedName.substring(0, 1).toUpperCase();
    if (url == null || url.isEmpty) return fallback;
    return _siteLetterCache.putIfAbsent(url, () {
      final host = Uri.tryParse(url)?.host.replaceFirst(RegExp(r'^www\.'), '') ?? '';
      return host.isEmpty ? fallback : host.substring(0, 1).toUpperCase();
    });
  }

  TextStyle _subtitleStyle(BuildContext context) {
    return AppTypography.bodySm.copyWith(
      color: AppColorTokens.of(context).textSubtitle,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_browser_key3),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: refreshCollectionList,
          backgroundColor: AppColorTokens.of(context).bgSurface,
          color: AppColorTokens.of(context).brandFill,
          displacement: 36.0,
          child: collectionList.isEmpty ? noDataWidget() : listWidget(),
        ),
      ),
    );
  }

  Widget listWidget() {
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification is ScrollEndNotification &&
            notification.metrics.pixels >=
                notification.metrics.maxScrollExtent - 50 &&
            !lastPage &&
            loading != Load.loading) {
          moreCollectionList();
        }
        return false;
      },
      child: ListView.builder(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space8,
          vertical: AppSpacing.space4,
        ),
        itemCount: collectionList.length + 1,
        itemBuilder: (context, int index) {
          if (index == collectionList.length) {
            final isLoadingMore =
                loading == Load.loading && collectionList.isNotEmpty;
            return Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.space8),
              child: Container(
                alignment: Alignment.center,
                child: lastPage
                    ? Text(
                        S.of(context).g_key_105,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: _subtitleStyle(context),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (isLoadingMore)
                            Container(
                              margin: EdgeInsets.only(right: AppSpacing.space2),
                              height: 20.0,
                              width: 20.0,
                              child: const CircularProgressIndicator(),
                            ),
                          Text(
                            S.of(context).g_key_106,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: _subtitleStyle(context),
                          ),
                        ],
                      ),
              ),
            );
          }
          return _bookmarkCard(collectionList[index], index);
        },
      ),
    );
  }

  Widget _bookmarkCard(BrowserCollectionModel bcm, int index) {
    final tokens = AppColorTokens.of(context);
    final s = S.of(context);
    final desc = (bcm.desc ?? '').trim();

    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      child: RepaintBoundary(
        child: Material(
          color: tokens.bgSurface,
          borderRadius: AppRadius.brXl,
          child: InkWell(
            onTap: () {
              if (widget.type == 0) {
                Navigator.pop(context, bcm.url);
              } else {
                _navigateToInfo(bcm, index);
              }
            },
            borderRadius: AppRadius.brXl,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.space4,
                vertical: AppSpacing.space4,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 40.0,
                    height: 40.0,
                    decoration: BoxDecoration(
                      color: tokens.brandSubtle,
                      borderRadius: AppRadius.brMd,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _siteLetter(bcm.url, bcm.name),
                      style: AppTypography.bodyStrong.copyWith(
                        color: tokens.brandOnTint,
                      ),
                    ),
                  ),
                  SizedBox(width: AppSpacing.space4),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          bcm.name ?? '',
                          style: AppTypography.body.copyWith(
                            color: tokens.textPrimary,
                            fontWeight: FontWeight.w600,
                            height: 1.3,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: AppSpacing.space2),
                        Text(
                          bcm.url ?? '',
                          style: AppTypography.caption.copyWith(
                            color: tokens.textSubtitle,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (desc.isNotEmpty) ...[
                          SizedBox(height: AppSpacing.space2),
                          Text(
                            desc,
                            style: AppTypography.caption.copyWith(
                              color: tokens.textTertiary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                  SizedBox(width: AppSpacing.space2),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _bookmarkAction(
                        icon: Icons.delete,
                        tooltip: s.g_key_113,
                        tokens: tokens,
                        onTap: () => deleteCollection(index),
                      ),
                      SizedBox(width: AppSpacing.space2),
                      _bookmarkAction(
                        icon: Icons.edit_note,
                        tooltip: s.Edit,
                        tokens: tokens,
                        onTap: () => _navigateToInfo(bcm, index),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _bookmarkAction({
    required IconData icon,
    required String tooltip,
    required AppColorTokens tokens,
    required VoidCallback onTap,
  }) {
    return AppTapArea(
      onTap: onTap,
      tooltip: tooltip,
      borderRadius: AppRadius.brPill,
      child: Container(
        width: 36.0,
        height: 36.0,
        decoration: BoxDecoration(
          color: tokens.brandSubtle,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: Icon(icon, size: 18.0, color: tokens.brandOnTint),
      ),
    );
  }

  Widget noDataWidget() {
    return AppEmptyState(
      icon: Icons.bookmark_border_rounded,
      title: S.of(context).g_key_132,
      action: AppButton(
        label: S.of(context).g_key_retry,
        variant: AppButtonVariant.secondary,
        expand: false,
        onPressed: () => refreshCollectionList(),
      ),
    );
  }
}
