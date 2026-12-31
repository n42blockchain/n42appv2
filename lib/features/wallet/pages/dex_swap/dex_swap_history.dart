import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show Clipboard, ClipboardData;

import 'package:easy_refresh/easy_refresh.dart';
import 'package:date_format/date_format.dart' as dformat;

import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/api/dex_swap_api.dart';
import 'package:n42_wallet/features/wallet/api/dex_session.dart';
import 'package:n42_wallet/features/wallet/models/dex/dex_history_model.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/base_list.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// DEX swap history.
///
/// The old version handed an empty list to [BaseList] and rendered nothing:
/// `BaseList.emptyView` is declared but never used. Feedback states now live
/// in an overlay, matching the Swap-to-N history page.
class DexSwapHistory extends StatefulWidget {
  const DexSwapHistory({super.key, this.api, this.uuidForTesting});

  /// Injectable API for widget tests.
  final DexSwapApi? api;

  /// Test hook for the current user's uuid. Production uses [AppGlobals].
  final String? uuidForTesting;

  @override
  State<DexSwapHistory> createState() => _DexSwapHistoryState();
}

class _DexSwapHistoryState extends State<DexSwapHistory> {
  late final DexSwapApi _api = widget.api ?? DexSwapApi();
  late final EasyRefreshController _refreshController = EasyRefreshController(
    controlFinishRefresh: true,
    controlFinishLoad: true,
  );

  // Describes the first page only; BaseList owns the items themselves.
  bool _initialLoading = true;
  bool _loadFailed = false;
  bool _hasItems = false;

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  static const _dateFormat = [
    dformat.yyyy,
    '/',
    dformat.mm,
    '/',
    dformat.dd,
    ' ',
    dformat.hh,
    ':',
    dformat.nn,
  ];

  ({IconData icon, String label, AppBadgeTone tone}) _statusInfo(
    BuildContext context,
    int status,
  ) {
    final s = S.of(context);
    return switch (status) {
      1 => (
        icon: Icons.schedule,
        label: s.g_key_dex_status_pending,
        tone: AppBadgeTone.warning,
      ),
      2 => (
        icon: Icons.check_circle_outline,
        label: s.g_key_dex_status_confirmed,
        tone: AppBadgeTone.success,
      ),
      3 => (
        icon: Icons.error_outline,
        label: s.g_key_dex_status_failed,
        tone: AppBadgeTone.danger,
      ),
      _ => (
        icon: Icons.hourglass_empty,
        label: s.g_key_dex_status_quoted,
        tone: AppBadgeTone.info,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final session = _api;
    if (session is! DexSession) return _history(context);
    return FutureBuilder<void>(
      future: session.ended,
      builder: (context, _) => session.active
          ? _history(context)
          : Scaffold(
              appBar: AppBarWidget(text: S.of(context).g_key_dex_history_title),
            ),
    );
  }

  Widget _history(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_dex_history_title),
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(AppSpacing.space8),
              child: BaseList(
                refreshController: _refreshController,
                firstRefresh: true,
                pageIndex: 1,
                pageSize: 20,
                requestBegin: () {
                  if (mounted) setState(() => _initialLoading = true);
                },
                requestCompleted: (_) {
                  if (mounted) setState(() => _initialLoading = false);
                },
                getData: (int page, int pageSize) async {
                  final uuid =
                      (widget.uuidForTesting ?? AppGlobals.userInfo?.uuid ?? '')
                          .trim();
                  // No logged-in user: skip a request the backend would reject
                  // with code=400, and show the empty state instead.
                  if (uuid.isEmpty && _api is! DexSession) {
                    if (page == 1 && mounted) {
                      setState(() {
                        _loadFailed = false;
                        _hasItems = false;
                      });
                    }
                    return [];
                  }
                  final res = await _api.getHistory(
                    uuid,
                    page: page,
                    size: pageSize,
                  );
                  if (res.error) {
                    if (page == 1 && mounted) {
                      setState(() => _loadFailed = true);
                    }
                    return [];
                  }
                  if (page == 1 && mounted) {
                    setState(() => _loadFailed = false);
                  }
                  final data = res.data;
                  if (data is! List) return [];
                  final items = data
                      .whereType<Map>()
                      .map(
                        (e) => DexHistoryModel.fromJson(
                          e.map(
                            (key, value) => MapEntry(key.toString(), value),
                          ),
                        ),
                      )
                      .toList();
                  if (page == 1 && mounted) {
                    setState(() => _hasItems = items.isNotEmpty);
                  }
                  return items;
                },
                buildItem:
                    (BuildContext context, List<dynamic> results, int index) {
                      return _buildOrderCard(
                        context,
                        tokens,
                        results[index] as DexHistoryModel,
                      );
                    },
              ),
            ),
            if (_initialLoading)
              const _HistorySkeleton()
            else if (_loadFailed)
              AppEmptyState(
                icon: Icons.cloud_off_outlined,
                title: S.of(context).g_audit_activity_error,
                action: SizedBox(
                  width: 130.0,
                  child: AppButton(
                    label: S.of(context).g_key_retry,
                    onPressed: () => _refreshController.callRefresh(),
                  ),
                ),
              )
            else if (!_hasItems)
              AppEmptyState(
                icon: Icons.receipt_long_outlined,
                title: S.of(context).g_key_132,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderCard(
    BuildContext context,
    AppColorTokens tokens,
    DexHistoryModel item,
  ) {
    final s = S.of(context);
    final status = _statusInfo(context, item.status);
    final pairIn = item.tokenInSymbol.isEmpty ? '—' : item.tokenInSymbol;
    final pairOut = item.tokenOutSymbol.isEmpty ? '—' : item.tokenOutSymbol;
    final amount = item.amountOut.isEmpty ? '—' : item.amountOut;

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      child: AppCard(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.space8,
          AppSpacing.space6,
          AppSpacing.space8,
          item.txHash.isEmpty ? AppSpacing.space6 : AppSpacing.space2,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '$pairIn → $pairOut',
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.body.copyWith(
                      color: tokens.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                SizedBox(width: AppSpacing.space2),
                AppBadge(
                  label: status.label,
                  tone: status.tone,
                  icon: status.icon,
                ),
              ],
            ),
            SizedBox(height: AppSpacing.space2),
            // The amount moves to its own line instead of breaking in two.
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: AppSpacing.space4,
              children: [
                Text(
                  '${item.chain} · ${_formatTime(item.createdAt)}',
                  style: AppTypography.footnote.copyWith(
                    color: tokens.textSubtitle,
                  ),
                ),
                Text(
                  // Only a confirmed swap has added this amount.
                  '${item.status == 2 ? '+' : ''}$amount $pairOut',
                  style: AppTypography.bodyStrong.copyWith(
                    color: item.status == 2
                        ? tokens.textOnTintOf(tokens.success)
                        : tokens.textPrimary,
                  ),
                ),
              ],
            ),
            if (item.txHash.isNotEmpty) ...[
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Tx  ${_shortHash(item.txHash)}',
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.footnote.copyWith(
                        color: tokens.textSubtitle,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                  AppTapArea(
                    onTap: () => _copyHash(item.txHash),
                    tooltip: s.g_key_119,
                    customBorder: const CircleBorder(),
                    child: Padding(
                      padding: EdgeInsets.all(AppSpacing.space2),
                      child: Icon(
                        Icons.copy_outlined,
                        size: 16.0,
                        color: tokens.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  static String _shortHash(String hash) {
    if (hash.length <= 16) return hash;
    return '${hash.substring(0, 10)}…${hash.substring(hash.length - 6)}';
  }

  static String _formatTime(int raw) {
    if (raw <= 0) return '—';
    // Tolerate both seconds and milliseconds from the backend.
    final millis = raw >= 100000000000 ? raw : raw * 1000;
    return dformat.formatDate(
      DateTime.fromMillisecondsSinceEpoch(millis),
      _dateFormat,
    );
  }

  Future<void> _copyHash(String hash) async {
    await Clipboard.setData(ClipboardData(text: hash));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(S.of(context).g_key_119),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}

/// Three muted rows shown while the first page is loading.
class _HistorySkeleton extends StatelessWidget {
  const _HistorySkeleton();

  @override
  Widget build(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    final bar = BoxDecoration(
      color: tokens.border.withValues(alpha: 0.5),
      borderRadius: AppRadius.brSm,
    );
    return Padding(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        children: [
          for (int i = 0; i < 3; i++) ...[
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 140,
                    height: 14.0,
                    child: DecoratedBox(decoration: bar),
                  ),
                  SizedBox(height: AppSpacing.space4),
                  SizedBox(
                    height: AppSpacing.space6,
                    child: DecoratedBox(decoration: bar),
                  ),
                ],
              ),
            ),
            SizedBox(height: AppSpacing.space4),
          ],
        ],
      ),
    );
  }
}
