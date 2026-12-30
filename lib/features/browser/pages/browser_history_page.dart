import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/browser/api/browser_api.dart';
import 'package:n42_wallet/features/browser/models/browser_history_model.dart';
import 'package:n42_wallet/features/browser/pages/browser_list_states.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/generated/l10n.dart';

class BrowserHistoryPage extends StatefulWidget {
  const BrowserHistoryPage({super.key});

  @override
  State<BrowserHistoryPage> createState() => _BrowserHistoryPageState();
}

class _BrowserHistoryPageState extends State<BrowserHistoryPage> {
  late final BrowserApi browserApi = BrowserApi();

  List<BrowserHistoryModel> historyList = [];
  int pageSize = 20;
  int pageNum = 1;
  bool lastPage = false;
  Load loading = Load.finish;
  bool _failed = false;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    refreshHistoryList();
  }

  Future<void> refreshHistoryList() async {
    await _loadHistoryPage(pageToLoad: 1, replace: true);
  }

  Future<void> moreHistoryList() async {
    await _loadHistoryPage(pageToLoad: pageNum + 1, replace: false);
  }

  Future<void> _loadHistoryPage({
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
      final list = await browserApi.selectBrowserHistory(
        pageNum: pageToLoad,
        pageSize: pageSize,
      );
      if (requestId != _requestId) return;
      if (!mounted) return;
      if (replace) {
        historyList.clear();
        lastPage = false;
      }
      pageNum = pageToLoad;
      lastPage = list.length < pageSize;
      historyList.addAll(list);
    } catch (e) {
      AppLogger.w('BrowserHistory', 'load failed: $e');
      _failed = true;
    } finally {
      if (mounted) {
        loading = Load.finish;
        setState(() {});
      }
    }
  }

  Future<void> deleteHistory(BrowserHistoryModel item) async {
    _requestId++;
    // Drop the row first: a dismissed row may not be built again.
    setState(() => historyList.remove(item));
    if (item.id != null) {
      await browserApi.deleteBrowserHistoryById(item.id!);
    }
  }

  Future<void> clearAllHistory() async {
    final s = S.of(context);
    final confirmed = await AppDialog.confirm(
      context,
      title: s.g_browser_key19,
      message: s.g_browser_key20,
      confirmText: s.g_key_78,
      cancelText: s.g_key_79,
      danger: true,
    );
    if (!mounted) return;
    if (confirmed != true) return;

    _requestId++;
    await browserApi.clearBrowserHistory();
    if (!mounted) return;
    historyList.clear();
    setState(() {});
    ToastUtils.show(s.g_browser_key21);
  }

  /// Parse the timestamp string into a DateTime, or null if invalid.
  DateTime? _parseTimestamp(BrowserHistoryModel item) {
    if (item.time == null) return null;
    final ts = int.tryParse(item.time!);
    if (ts == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(ts * 1000);
  }

  /// Group label for a history entry based on its timestamp
  String _dateLabel(BrowserHistoryModel item) {
    final date = _parseTimestamp(item);
    if (date == null) return '';
    final s = S.of(context);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final itemDay = DateTime(date.year, date.month, date.day);
    if (itemDay == today) return s.g_browser_key22;
    if (itemDay == yesterday) return s.g_browser_key23;
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  String _timeLabel(BrowserHistoryModel item) {
    final date = _parseTimestamp(item);
    if (date == null) return '';
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    return Scaffold(
      appBar: AppBarWidget(
        text: s.g_browser_key18,
        actions: [
          if (historyList.isNotEmpty)
            AppTapArea(
              tooltip: s.g_browser_key19,
              onTap: clearAllHistory,
              child: Icon(
                Icons.delete_sweep,
                color: AppColorTokens.of(context).brand,
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: refreshHistoryList,
          backgroundColor: AppColorTokens.of(context).bgSurface,
          color: AppColorTokens.of(context).brandFill,
          displacement: 36.0,
          child: historyList.isEmpty
              ? BrowserListPlaceholder(
                  loading: loading == Load.loading,
                  failed: _failed,
                  icon: Icons.history,
                  onRetry: refreshHistoryList,
                )
              : _listWidget(),
        ),
      ),
    );
  }

  Widget _listWidget() {
    final c = AppColorTokens.of(context);
    final note = AppTypography.footnote.copyWith(color: c.textSecondary);
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification is ScrollEndNotification &&
            notification.metrics.pixels >=
                notification.metrics.maxScrollExtent - 50 &&
            !lastPage &&
            loading != Load.loading) {
          moreHistoryList();
        }
        return false;
      },
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
        itemCount: historyList.length + 1,
        itemBuilder: (context, int index) {
          if (index == historyList.length) {
            return BrowserListFooter(
              lastPage: lastPage,
              loading: loading == Load.loading,
            );
          }

          final item = historyList[index];
          final date = _dateLabel(item);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (index == 0 || date != _dateLabel(historyList[index - 1]))
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.space8,
                    index == 0 ? 0 : AppSpacing.space8,
                    AppSpacing.space8,
                    AppSpacing.space2,
                  ),
                  child: Text(date, style: note),
                ),
              Dismissible(
                key: Key('history_${item.id ?? index}'),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: AppSpacing.pageHorizontal,
                  color: c.danger,
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (_) => deleteHistory(item),
                child: InkWell(
                  onTap: () => Navigator.pop(context, item.url),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.space8,
                      vertical: AppSpacing.space6,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                (item.title?.isNotEmpty ?? false)
                                    ? item.title!
                                    : (item.url ?? ''),
                                style: AppTypography.headline.copyWith(
                                  color: c.textPrimary,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                item.url ?? '',
                                style: note,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: AppSpacing.space4),
                        Text(_timeLabel(item), style: note),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
