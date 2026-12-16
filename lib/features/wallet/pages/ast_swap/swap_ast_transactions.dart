import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/features/wallet/api/swap_ast_api.dart';
import 'package:n42_wallet/features/wallet/models/ast_swap/swap_ast_order_model.dart';
import 'package:n42_wallet/features/wallet/pages/ast_swap/swap_ast_price_utils.dart';
import 'package:n42_wallet/features/wallet/pages/ast_swap/swap_ast_transaction_detail.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/base_list.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:date_format/date_format.dart' as dformat;

class SwapAstTransactions extends StatefulWidget {
  /// Injectable API so widget tests can drive empty/error/data states.
  @visibleForTesting
  final SwapAstApi? swapAstApiForTesting;

  /// Test hook for the current user's uuid. Production uses AppGlobals.
  @visibleForTesting
  final String? uuidForTesting;

  const SwapAstTransactions({
    super.key,
    this.swapAstApiForTesting,
    this.uuidForTesting,
  });

  @override
  State<SwapAstTransactions> createState() => _SwapAstTransactionsState();
}

class _SwapAstTransactionsState extends State<SwapAstTransactions> {
  late final SwapAstApi _swapAstApi =
      widget.swapAstApiForTesting ?? SwapAstApi();

  /// Controls pull-to-refresh so the error state can offer Retry.
  late final EasyRefreshController _refreshController = EasyRefreshController(
    controlFinishRefresh: true,
    controlFinishLoad: true,
  );

  // BaseList keeps its own items; these flags only describe the *first*
  // page so we can render loading / empty / error feedback instead of a
  // blank screen (BaseList.emptyView is never rendered by BaseList).
  bool _initialLoading = true;
  bool _loadFailed = false;
  bool _hasItems = false;

  static const _dateFormat = [
    dformat.yyyy,
    '/',
    dformat.mm,
    '/',
    dformat.dd,
    ' ',
    dformat.am,
    ' ',
    dformat.hh,
    ':',
    dformat.nn,
  ];

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  ({IconData icon, String label, AppBadgeTone tone}) _orderStateInfo(
    BuildContext context,
    SwapAstOrderModel order,
  ) {
    final s = S.of(context);
    return switch (order.orderState) {
      1 => (
        icon: Icons.error_outline,
        label: s.g_swap_key_22,
        tone: AppBadgeTone.danger,
      ),
      2 => (
        icon: Icons.cancel_outlined,
        label: s.g_key_79,
        tone: AppBadgeTone.danger,
      ),
      0 => (
        icon: Icons.schedule,
        label: (order.payTx?.contains("0x") ?? false)
            ? s.g_swap_key_24
            : s.g_swap_key_23,
        tone: AppBadgeTone.warning,
      ),
      5 => (
        icon: Icons.check_circle_outline,
        label: s.g_swap_key_18,
        tone: AppBadgeTone.success,
      ),
      _ => (
        icon: Icons.hourglass_empty,
        label: s.g_swap_key_25,
        tone: AppBadgeTone.info,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_tran_1),
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(AppSpacing.space8),
              child: BaseList(
                refreshController: _refreshController,
                firstRefresh: true,
                pageIndex: 1,
                pageSize: 15,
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
                  // No logged-in user yet: skip a request the backend would
                  // reject with code=400, and show the empty state instead.
                  if (uuid.isEmpty) {
                    if (page == 1 && mounted) {
                      setState(() {
                        _loadFailed = false;
                        _hasItems = false;
                      });
                    }
                    return [];
                  }
                  final rData = await _swapAstApi.getNftOrAstOrderList(
                    2,
                    uuid,
                    page: page,
                    pageSize: pageSize,
                  );
                  if (rData.error) {
                    if (page == 1 && mounted) {
                      setState(() => _loadFailed = true);
                    }
                    return [];
                  }
                  if (page == 1 && mounted) {
                    setState(() => _loadFailed = false);
                  }
                  final data = rData.data;
                  if (data is! List) return [];
                  final items = data
                      .whereType<Map>()
                      .map(
                        (e) => SwapAstOrderModel.fromJson(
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
                      final order = results[index] as SwapAstOrderModel;
                      return _buildOrderCard(context, tokens, order);
                    },
              ),
            ),
            // Feedback layers — a first load with no data used to be blank.
            if (_initialLoading)
              const _SkeletonList()
            else if (_loadFailed)
              AppEmptyState(
                icon: Icons.cloud_off_outlined,
                title: S.of(context).g_audit_activity_error,
                action: SizedBox(
                  width: ScreenUtil().setWidth(260),
                  child: AppButton(
                    label: S.of(context).g_key_retry,
                    variant: AppButtonVariant.secondary,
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
    SwapAstOrderModel order,
  ) {
    final state = _orderStateInfo(context, order);
    // created is a UNIX seconds timestamp (see detail page); multiplying by
    // 1000 avoids showing 1970 dates in the list.
    final timeStr = dformat.formatDate(
      DateTime.fromMillisecondsSinceEpoch((order.created ?? 0) * 1000),
      _dateFormat,
    );
    final pair = "${order.payCoin ?? 'USDT'}/${CoinType.N.name}";
    final amount =
        "+${formatSwapAmount(order.orderNum ?? 0)} ${CoinType.N.name}";

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      child: AppCard(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => SwapAstTransactionDetail(order)),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space6,
          vertical: AppSpacing.space4,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: ScreenUtil().setWidth(72),
                  height: ScreenUtil().setWidth(72),
                  decoration: BoxDecoration(
                    color: tokens.brand.withValues(alpha: 0.12),
                    borderRadius: AppRadius.brMd,
                  ),
                  child: Icon(
                    Icons.swap_horiz,
                    color: tokens.brandOnTint,
                    size: ScreenUtil().setWidth(40),
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        pair,
                        style: AppTypography.body.copyWith(
                          color: tokens.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: AppSpacing.space2),
                      Text(
                        timeStr,
                        style: AppTypography.caption.copyWith(
                          color: tokens.textSubtitle,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      amount,
                      style: AppTypography.bodyStrong.copyWith(
                        color: tokens.success,
                      ),
                    ),
                    SizedBox(height: AppSpacing.space2),
                    AppBadge(
                      label: state.label,
                      tone: state.tone,
                      icon: state.icon,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Three muted rows shown while the first page is loading.
class _SkeletonList extends StatelessWidget {
  const _SkeletonList();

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
            DecoratedBox(
              decoration: BoxDecoration(
                color: tokens.bgSurface,
                borderRadius: AppRadius.brXl,
                border: Border.all(color: tokens.border),
              ),
              child: Padding(
                padding: AppSpacing.cardInset,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: ScreenUtil().setWidth(28),
                      width: 140,
                      child: DecoratedBox(decoration: bar),
                    ),
                    SizedBox(height: AppSpacing.space4),
                    SizedBox(
                      height: ScreenUtil().setWidth(24),
                      child: DecoratedBox(decoration: bar),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: AppSpacing.space4),
          ],
        ],
      ),
    );
  }
}
