import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/browser/api/browser_api.dart';
import 'package:n42_wallet/features/browser/models/browser_collection_model.dart';
import 'package:n42_wallet/features/browser/pages/browser_collection_info.dart';
import 'package:n42_wallet/features/browser/pages/browser_list_states.dart';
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
  bool _failed = false;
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
    _failed = false;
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
      _failed = true;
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_browser_key3),
      body: RefreshIndicator(
        onRefresh: refreshCollectionList,
        backgroundColor: AppColorTokens.of(context).bgSurface,
        color: AppColorTokens.of(context).brandFill,
        displacement: 36.0,
        child: collectionList.isEmpty
            ? BrowserListPlaceholder(
                loading: loading == Load.loading,
                failed: _failed,
                icon: Icons.bookmark_border_rounded,
                onRetry: refreshCollectionList,
              )
            : listWidget(),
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
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
        itemCount: collectionList.length + 1,
        itemBuilder: (context, int index) {
          if (index == collectionList.length) {
            return BrowserListFooter(
              lastPage: lastPage,
              loading: loading == Load.loading,
            );
          }
          return _buildRow(collectionList[index], index);
        },
      ),
    );
  }

  Widget _buildRow(BrowserCollectionModel bcm, int index) {
    final c = AppColorTokens.of(context);
    final note = AppTypography.footnote.copyWith(color: c.textSecondary);
    return InkWell(
      onTap: () async {
        if (widget.type == 0) {
          Navigator.pop(context, bcm.url);
        } else {
          _navigateToInfo(bcm, index);
        }
      },
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.space8,
          AppSpacing.space6,
          AppSpacing.space4,
          AppSpacing.space6,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    bcm.name ?? "",
                    style: AppTypography.headline.copyWith(
                      color: c.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    bcm.url ?? "",
                    style: note,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if ((bcm.desc ?? "").isNotEmpty)
                    Text(
                      bcm.desc!,
                      style: note,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            IconButton(
              onPressed: () => deleteCollection(index),
              tooltip: S.of(context).g_key_113,
              icon: Icon(Icons.delete, size: 20, color: c.textSecondary),
            ),
            IconButton(
              onPressed: () => _navigateToInfo(bcm, index),
              tooltip: S.of(context).Edit,
              icon: Icon(Icons.edit_note, size: 24, color: c.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
