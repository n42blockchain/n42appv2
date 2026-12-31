import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/api/dex_swap_api.dart';
import 'package:n42_wallet/features/wallet/models/dex/dex_limit_order_model.dart';
import 'package:n42_wallet/features/wallet/pages/dex_swap/dex_swap_home.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';

/// 限价单列表页面
class DexLimitOrdersPage extends ConsumerWidget {
  final DexSwapApi? api;
  const DexLimitOrdersPage({super.key, this.api});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userId = ref.watch(currentUserProvider)?.uuid ?? '';
    return _LimitOrdersView(key: ValueKey(userId), userId: userId, api: api);
  }
}

class _LimitOrdersView extends StatefulWidget {
  final String userId;
  final DexSwapApi? api;
  const _LimitOrdersView({super.key, required this.userId, this.api});
  @override
  State<_LimitOrdersView> createState() => _DexLimitOrdersPageState();
}

class _DexLimitOrdersPageState extends State<_LimitOrdersView> {
  late final DexSwapApi _api = widget.api ?? DexSwapApi();
  int _generation = 0;
  String? _error;
  List<DexLimitOrderModel> _orders = [];
  bool _loading = true;
  final Set<String> _cancelling = {};

  @override
  void initState() {
    super.initState();
    _loadOrders();
  }

  Future<void> _loadOrders() async {
    final generation = ++_generation;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      if (widget.userId.isEmpty) {
        _orders = [];
        return;
      }
      final result = await _api.getLimitOrders(widget.userId);
      if (!mounted || generation != _generation) return;
      if (result.error || result.data is! List) throw StateError('Load failed');
      final orders = (result.data as List)
          .map((e) => DexLimitOrderModel.fromJson(e as Map<String, dynamic>))
          .toList();
      setState(() => _orders = orders);
    } catch (_) {
      if (mounted && generation == _generation) {
        setState(() => _error = S.of(context).g_ui_orders_load_failed);
      }
    } finally {
      if (mounted && generation == _generation) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _cancelOrder(DexLimitOrderModel order) async {
    if (_cancelling.contains(order.orderId) || widget.userId.isEmpty) return;
    setState(() => _cancelling.add(order.orderId));
    try {
      final result = await _api.cancelLimitOrder(order.orderId, widget.userId);
      if (!mounted) return;
      if (result.error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              result.data?.toString() ?? S.of(context).g_ui_order_cancel_failed,
            ),
          ),
        );
      } else {
        await _loadOrders();
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).g_ui_order_cancelled)),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).g_ui_order_cancel_failed)),
        );
      }
    } finally {
      if (mounted) setState(() => _cancelling.remove(order.orderId));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_ui_limit_orders),
      body: RefreshIndicator(
        onRefresh: _loadOrders,
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(AppSpacing.space8),
          itemCount: _loading
              ? 3
              : _error != null || _orders.isEmpty
              ? 1
              : _orders.length,
          separatorBuilder: (_, _) => SizedBox(height: AppSpacing.space4),
          itemBuilder: (context, index) {
            if (_loading) {
              return const _OrderSkeleton();
            }
            if (_error != null) {
              return AppEmptyState(
                icon: Icons.error_outline,
                title: _error!,
                action: AppButton(
                  label: S.of(context).g_key_retry,
                  onPressed: _loadOrders,
                  expand: false,
                ),
              );
            }
            if (_orders.isEmpty) {
              return AppEmptyState(
                icon: Icons.receipt_long_outlined,
                title: S.of(context).g_ui_no_limit_orders,
              );
            }
            return _buildOrderCard(_orders[index]);
          },
        ),
      ),
    );
  }

  Widget _buildOrderCard(DexLimitOrderModel order) {
    final textColor = AppColorTokens.of(context).textPrimary;
    final subColor = AppColorTokens.of(context).textSubtitle;

    final expiryDate = DateTime.fromMillisecondsSinceEpoch(
      order.expiresAt * 1000,
    );
    final createdDate = DateTime.fromMillisecondsSinceEpoch(
      order.createdAt * 1000,
    );

    return AppCard(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: pair + status
          Row(
            children: [
              Expanded(
                child: Text(
                  '${order.symbolIn} → ${order.symbolOut}',
                  style: AppTypography.headline.copyWith(
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              AppBadge(
                label: switch (order.status) {
                  0 => S.of(context).g_key_airdrop_active,
                  1 => S.of(context).g_ui_order_triggered,
                  2 => S.of(context).g_ui_order_executed,
                  3 => S.of(context).g_iap_cancelled,
                  4 => S.of(context).g_key_ens_expired,
                  _ => S.of(context).g_ui_unknown_status,
                },
                tone: switch (order.status) {
                  0 => AppBadgeTone.brand,
                  1 => AppBadgeTone.warning,
                  2 => AppBadgeTone.success,
                  _ => AppBadgeTone.neutral,
                },
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space2),

          // Details
          _detailRow(
            S.of(context).g_key_44,
            '${order.amountIn} ${order.symbolIn}',
            textColor,
            subColor,
          ),
          _detailRow(
            S.of(context).g_ui_limit_price,
            '${order.limitPrice} ${order.symbolOut}/${order.symbolIn}',
            textColor,
            subColor,
          ),
          _detailRow(
            S.of(context).g_key_dex_chain,
            order.chain,
            textColor,
            subColor,
          ),
          _detailRow(
            S.of(context).g_key_aa_created,
            _formatDate(createdDate),
            textColor,
            subColor,
          ),
          if (order.isActive)
            _detailRow(
              S.of(context).g_key_ens_expires,
              _formatDate(expiryDate),
              textColor,
              subColor,
            ),
          if (order.txHash.isNotEmpty)
            _detailRow(
              'Tx',
              order.txHash.length > 10
                  ? '${order.txHash.substring(0, 10)}...'
                  : order.txHash,
              textColor,
              subColor,
            ),

          // Cancel button for active orders
          if (order.isActive) ...[
            SizedBox(height: AppSpacing.space4),
            AppButton(
              label: S.of(context).g_ui_cancel_order,
              onPressed: _cancelling.contains(order.orderId)
                  ? null
                  : () async {
                      final ok = await AppDialog.confirm(
                        context,
                        title: S.of(context).g_ui_cancel_order,
                        danger: true,
                      );
                      if (ok) _cancelOrder(order);
                    },
              variant: AppButtonVariant.secondary,
              loading: _cancelling.contains(order.orderId),
            ),
          ],

          // 到价订单:提供手动兑换入口(接线复审第二轮 P1——此前 triggered 只
          // 显示状态标签、无任何执行路径,与通知"open the app to swap"不符)。
          // 非托管钱包无自动成交,跳转 Swap 页由用户手动完成。
          if (order.isTriggered) ...[
            SizedBox(height: AppSpacing.space4),
            AppButton(
              label: S.of(context).g_key_stake_go_to_swap,
              variant: AppButtonVariant.secondary,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DexSwapHome()),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _detailRow(
    String label,
    String value,
    Color textColor,
    Color subColor,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      child: Row(
        children: [
          Text(
            label,
            style: AppTypography.bodySm.copyWith(
              color: subColor,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: AppTypography.bodySm.copyWith(
                color: textColor,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime dt) {
    return '${dt.month}/${dt.day} ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }
}

class _OrderSkeleton extends StatelessWidget {
  const _OrderSkeleton();

  @override
  Widget build(BuildContext context) {
    final color = AppColorTokens.of(context).disabledBg;
    return Semantics(
      label: S.of(context).g_key_106,
      child: AppCard(
        padding: EdgeInsets.all(AppSpacing.space8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final width in const [140.0, 220.0, 180.0, 200.0])
              Container(
                width: width,
                height: 14,
                margin: EdgeInsets.symmetric(vertical: AppSpacing.space2),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: AppRadius.brSm,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
