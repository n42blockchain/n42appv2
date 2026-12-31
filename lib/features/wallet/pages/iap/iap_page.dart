import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';

import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

/// App Store / Google Play 内购商品 ID，按需在 App Store Connect 中配置
const Set<String> _kProductIds = {
  'ai.n42.www.n.4',
  'ai.n42.www.n.10',
  'ai.n42.www.n.20',
  'ai.n42.www.n.55',
  'ai.n42.www.n.120',
  'ai.n42.www.n.280',
  'ai.n42.www.n.700',
  'ai.n42.www.n.1600',
};

class IapPage extends StatefulWidget {
  const IapPage({super.key});

  @override
  State<IapPage> createState() => _IapPageState();
}

class _IapPageState extends State<IapPage> {
  final InAppPurchase _iap = InAppPurchase.instance;
  StreamSubscription<List<PurchaseDetails>>? _sub;

  bool _available = false;
  bool _loading = true;
  List<ProductDetails> _products = [];
  final Set<String> _pending = {};

  @override
  void initState() {
    super.initState();
    _sub = _iap.purchaseStream.listen(_onPurchaseUpdate, onError: (_) {});
    _init();
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  Future<void> _init() async {
    // A retry must show progress; a store error must end it.
    if (!_loading) setState(() => _loading = true);
    var available = false;
    try {
      available = await _iap.isAvailable();
    } catch (e) {
      AppLogger.w('IAP', 'store unavailable: $e');
    }
    if (!mounted) return;
    if (!available) {
      setState(() {
        _available = false;
        _loading = false;
      });
      return;
    }
    setState(() => _available = true);
    await _fetchProducts();
  }

  Future<void> _fetchProducts() async {
    setState(() => _loading = true);
    final ProductDetailsResponse response;
    try {
      response = await _iap.queryProductDetails(_kProductIds);
    } catch (e) {
      AppLogger.w('IAP', 'product query failed: $e');
      if (mounted) setState(() => _loading = false);
      return;
    }
    if (!mounted) return;
    setState(() {
      _products = response.productDetails
        ..sort((a, b) => a.rawPrice.compareTo(b.rawPrice));
      _loading = false;
    });
    if (response.notFoundIDs.isNotEmpty) {
      AppLogger.w('IAP', 'product not found: ${response.notFoundIDs}');
    }
  }

  void _onPurchaseUpdate(List<PurchaseDetails> purchases) {
    for (final p in purchases) {
      if (p.status == PurchaseStatus.pending) {
        if (mounted && !_pending.contains(p.productID)) {
          setState(() => _pending.add(p.productID));
        }
        continue;
      } else if (p.status == PurchaseStatus.purchased ||
          p.status == PurchaseStatus.restored) {
        _iap.completePurchase(p);
        if (mounted) {
          ToastUtils.show(
            p.status == PurchaseStatus.restored
                ? S.of(context).g_iap_restored(p.productID)
                : S.of(context).g_iap_purchased(p.productID),
          );
        }
      } else if (p.status == PurchaseStatus.error) {
        if (mounted) {
          ToastUtils.showError(
            S.of(context).g_iap_failed(p.error?.message ?? ''),
          );
        }
      } else if (p.status == PurchaseStatus.canceled) {
        if (mounted) ToastUtils.show(S.of(context).g_iap_cancelled);
      }
      if (mounted) {
        setState(() => _pending.remove(p.productID));
      }
    }
  }

  Future<void> _buy(ProductDetails product) async {
    if (_pending.contains(product.id)) return;
    setState(() => _pending.add(product.id));
    final param = PurchaseParam(productDetails: product);
    // 消耗型商品用 buyConsumable，非消耗型用 buyNonConsumable
    try {
      final started = await _iap.buyConsumable(purchaseParam: param);
      if (!started && mounted) {
        setState(() => _pending.remove(product.id));
        ToastUtils.showError(
          S
              .of(context)
              .g_iap_failed(S.of(context).g_ui3_iap_purchase_not_started),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _pending.remove(product.id));
      ToastUtils.showError(S.of(context).g_iap_failed(e.toString()));
    }
  }

  Future<void> _restore() async {
    await _iap.restorePurchases();
    if (mounted) ToastUtils.show(S.of(context).g_iap_restoring);
  }

  /// 下拉刷新：不触发全屏 loading，由 RefreshIndicator 自身管理指示器
  Future<void> _refresh() async {
    try {
      final available = await _iap.isAvailable();
      if (!mounted) return;
      setState(() => _available = available);
      if (!available) return;
      final response = await _iap.queryProductDetails(_kProductIds);
      if (!mounted) return;
      setState(() {
        _products = response.productDetails
          ..sort((a, b) => a.rawPrice.compareTo(b.rawPrice));
      });
    } catch (e) {
      // Keep the products already on screen.
      AppLogger.w('IAP', 'refresh failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Scaffold(
      backgroundColor: c.bgBase,
      appBar: AppBarWidget(
        text: S.of(context).g_iap_title,
        actions: [
          if (Platform.isIOS || Platform.isMacOS)
            TextButton(
              onPressed: _restore,
              child: Text(
                S.of(context).g_iap_restore,
                style: AppTypography.bodySm.copyWith(color: c.brandOnTint),
              ),
            ),
        ],
      ),
      body: _loading ? _buildSkeleton() : _buildBody(),
    );
  }

  Widget _buildBody() {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    return RefreshIndicator(
      onRefresh: _refresh,
      backgroundColor: c.brandFill,
      color: c.onBrandFill,
      child: !_available
          ? _buildEmpty(
              Icons.store_outlined,
              s.g_iap_store_unavailable,
              s.g_iap_check_network,
              _init,
            )
          : _products.isEmpty
          ? _buildEmpty(
              Icons.inventory_2_outlined,
              s.g_iap_no_products,
              null,
              _fetchProducts,
            )
          : ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(AppSpacing.space8),
              itemCount: _products.length,
              separatorBuilder: (_, _) => SizedBox(height: AppSpacing.space4),
              itemBuilder: (_, index) => _buildProductCard(_products[index]),
            ),
    );
  }

  Widget _buildEmpty(
    IconData icon,
    String title,
    String? description,
    VoidCallback onRetry,
  ) => LayoutBuilder(
    builder: (context, constraints) => SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: constraints.maxHeight),
        child: Center(
          child: AppEmptyState(
            icon: icon,
            title: title,
            message: description,
            action: AppButton(
              label: S.of(context).g_iap_retry,
              expand: false,
              onPressed: onRetry,
            ),
          ),
        ),
      ),
    ),
  );

  Widget _buildSkeleton() {
    final color = AppColorTokens.of(context).disabledBg;
    Widget bar(double width) => Container(
      width: width,
      height: 12,
      decoration: BoxDecoration(color: color, borderRadius: AppRadius.brSm),
    );
    return Semantics(
      label: S.of(context).g_key_106,
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.all(AppSpacing.space8),
        itemCount: 5,
        separatorBuilder: (_, _) => SizedBox(height: AppSpacing.space4),
        itemBuilder: (_, _) => AppCard(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: Row(
            children: [
              CircleAvatar(radius: 20, backgroundColor: color),
              SizedBox(width: AppSpacing.space6),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  bar(72),
                  SizedBox(height: AppSpacing.space4),
                  bar(140),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductCard(ProductDetails product) {
    final c = AppColorTokens.of(context);
    final isPending = _pending.contains(product.id);
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Row(
        children: [
          ClipOval(
            child: Image.asset(
              'assets/img/ast.png',
              width: 40,
              height: 40,
              cacheWidth: 120,
            ),
          ),
          SizedBox(width: AppSpacing.space6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.title,
                  style: AppTypography.bodyStrong.copyWith(
                    color: c.textPrimary,
                  ),
                ),
                if (product.description.isNotEmpty) ...[
                  SizedBox(height: AppSpacing.space2),
                  Text(
                    product.description,
                    style: AppTypography.footnote.copyWith(
                      color: c.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          SizedBox(width: AppSpacing.space4),
          Semantics(
            button: true,
            label: S.of(context).g_iap_title,
            child: Material(
              color: isPending ? c.disabledBg : c.brandSubtle,
              borderRadius: AppRadius.brPill,
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: isPending ? null : () => _buy(product),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minHeight: AppTouch.minTarget,
                    minWidth: 72,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.space6,
                      vertical: AppSpacing.space4,
                    ),
                    child: Center(
                      widthFactor: 1,
                      heightFactor: 1,
                      child: isPending
                          ? SizedBox.square(
                              dimension: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: c.textSecondary,
                              ),
                            )
                          : Text(
                              product.price,
                              style: AppTypography.bodySm.copyWith(
                                fontWeight: FontWeight.w600,
                                color: c.brandOnTint,
                              ),
                            ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
