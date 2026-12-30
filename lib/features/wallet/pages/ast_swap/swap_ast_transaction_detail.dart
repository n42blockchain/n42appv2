import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';
import 'package:n42_wallet/features/wallet/api/swap_ast_api.dart';
import 'package:n42_wallet/features/wallet/models/ast_swap/swap_ast_order_model.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:date_format/date_format.dart' as dformat;
import 'package:n42_wallet/generated/l10n.dart';

class SwapAstTransactionDetail extends StatefulWidget {
  final SwapAstOrderModel orderModel;
  final SwapAstApi? swapAstApiForTesting;

  const SwapAstTransactionDetail(
    this.orderModel, {
    super.key,
    this.swapAstApiForTesting,
  });

  @override
  State<SwapAstTransactionDetail> createState() =>
      _SwapAstTransactionDetailState();
}

class _SwapAstTransactionDetailState extends State<SwapAstTransactionDetail> {
  String stateStr = "";
  AppBadgeTone stateTone = AppBadgeTone.info;
  IconData? iconData;
  late String createStr;
  late SwapAstOrderModel _orderModel;
  late final SwapAstApi _swapAstApi =
      widget.swapAstApiForTesting ?? SwapAstApi();

  @override
  void initState() {
    super.initState();
    _orderModel = widget.orderModel;
    final int tsMs = (_orderModel.created ?? 0) * 1000;
    createStr = tsMs == 0
        ? '—'
        : dformat.formatDate(DateTime.fromMillisecondsSinceEpoch(tsMs), [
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
          ]);
    _loadOrderDetail();
  }

  Future<void> _loadOrderDetail() async {
    try {
      final MessageModel rData = await _swapAstApi.getNftOrAstDetail(
        _orderModel.id ?? 0,
      );
      if (!mounted) return;
      if (!rData.error) {
        setState(() => _orderModel = SwapAstOrderModel.fromJson(rData.data));
      }
    } catch (e) {
      AppLogger.w('SwapAstTxDetail', '_loadOrderDetail error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_tran_4),
      body: _buildBody(),
    );
  }

  void _resolveStateDisplay() {
    final s = S.of(context);
    switch (_orderModel.orderState) {
      case 1:
        iconData = Icons.error;
        stateStr = s.g_swap_key_22;
        stateTone = AppBadgeTone.danger;
      case 2:
        iconData = Icons.error;
        stateStr = s.g_key_79;
        stateTone = AppBadgeTone.danger;
      case 0:
        final hasTx = (_orderModel.payTx?.contains("0x") ?? false);
        stateStr = hasTx ? s.g_swap_key_24 : s.g_swap_key_23;
        iconData = Icons.info_rounded;
        stateTone = AppBadgeTone.warning;
      case 5:
        iconData = Icons.check_circle;
        stateStr = s.g_swap_key_18;
        stateTone = AppBadgeTone.success;
      default:
        iconData = Icons.info_rounded;
        stateStr = s.g_swap_key_25;
        stateTone = AppBadgeTone.info;
    }
  }

  Widget _buildBody() {
    _resolveStateDisplay();
    return switch (_orderModel.orderState) {
      0 || null => processingWidget(),
      5 || 1 || 2 => successWidget(),
      _ => processingWidget(),
    };
  }

  Widget processingWidget() {
    final tokens = AppColorTokens.of(context);
    final int state = _orderModel.orderState ?? 0;
    final String pair =
        "${_orderModel.payCoin ?? 'USDT'}/${_orderModel.type == 1 ? "NFT" : CoinType.N.name}";
    final num? orderNum = _orderModel.orderNum;

    return ListView(
      padding: EdgeInsets.all(AppSpacing.space8),
      children: [
        AppCard(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                pair,
                style: AppTypography.bodySm.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
              SizedBox(height: AppSpacing.space2),
              Text(
                orderNum == null ? '—' : '+$orderNum',
                style: AppTypography.displayLg.copyWith(
                  color: tokens.textPrimary,
                  fontWeight: FontWeight.w600,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              SizedBox(height: AppSpacing.space6),
              AppBadge(label: stateStr, tone: stateTone, icon: iconData),
              SizedBox(height: AppSpacing.space4),
              Text(
                createStr,
                style: AppTypography.bodySm.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: AppSpacing.space6),
        AppCard(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: Column(
            children: [
              _step(_orderModel.payCoin ?? 'USDT', state >= 3),
              _step(S.of(context).g_swap_key_35, state == 3 || state == 4),
              _step(S.of(context).g_key_191, state == 5, last: true),
            ],
          ),
        ),
      ],
    );
  }

  Widget _step(String title, bool completed, {bool last = false}) {
    final tokens = AppColorTokens.of(context);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Icon(
                completed ? Icons.check_circle : Icons.radio_button_unchecked,
                color: completed ? tokens.success : tokens.textSubtitle,
                size: 20.0,
              ),
              if (!last)
                Expanded(
                  child: VerticalDivider(
                    width: 20.0,
                    thickness: 1,
                    color: tokens.border,
                  ),
                ),
            ],
          ),
          SizedBox(width: AppSpacing.space6),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: last ? 0 : AppSpacing.space12),
              child: Text(
                title,
                style: AppTypography.bodySm.copyWith(
                  color: completed ? tokens.textPrimary : tokens.textSecondary,
                  fontWeight: completed ? FontWeight.w600 : null,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget successWidget() {
    final tokens = AppColorTokens.of(context);
    final s = S.of(context);
    String known(num? value) => value == null ? '—' : '$value';

    return ListView(
      padding: EdgeInsets.all(AppSpacing.space8),
      children: [
        SizedBox(height: AppSpacing.space8),
        Center(
          child: Text.rich(
            TextSpan(
              text: known(_orderModel.orderPrice),
              style: AppTypography.displayXl.copyWith(
                color: tokens.textPrimary,
                fontWeight: FontWeight.w600,
              ),
              children: [
                TextSpan(
                  text: CoinType.N.name,
                  style: AppTypography.bodySm.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: AppSpacing.space4),
        Center(
          child: AppBadge(label: stateStr, tone: stateTone, icon: iconData),
        ),
        SizedBox(height: AppSpacing.space4),
        Text(
          s.g_key_tran_6,
          style: AppTypography.bodySm.copyWith(color: tokens.textSecondary),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: AppSpacing.space12),
        AppCard(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.space8,
            vertical: AppSpacing.space6,
          ),
          child: Column(
            children: [
              _rowWidget(
                s.g_key_tran_7,
                "${known(_orderModel.payNum)} ${_orderModel.payCoin ?? 'USDT'}",
              ),
              _rowWidget(
                s.g_key_tran_8,
                "${known(_orderModel.orderNum)} ${CoinType.N.name}",
              ),
              _rowWidget(s.g_key_wallet_k25, createStr),
            ],
          ),
        ),
      ],
    );
  }

  Widget _rowWidget(String title, String value) {
    final tokens = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              title,
              style: AppTypography.bodySm.copyWith(color: tokens.textSecondary),
            ),
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            flex: 2,
            child: Text(
              value,
              style: AppTypography.bodySm.copyWith(
                color: tokens.textPrimary,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }
}
