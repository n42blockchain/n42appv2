import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Brand gradient of the mining V3 hero card. Keeps the contrast-safe shade
/// logic: darker blends for light-on-surface text.
List<Color> heroGradient(AppColorTokens c) {
  Color shade(Color color) => Color.alphaBlend(
    AppColorTokens.overlay.withValues(
      alpha: color.computeLuminance() > .25 ? .6 : .2,
    ),
    color,
  );
  return [shade(c.brand), shade(AppColorTokens.brandOnOverlay)];
}

class WalletBoard extends StatefulWidget {
  final double accountPrice;
  final String? walletName;

  /// 动态 USD→CNY 汇率（由 WalletActionProvider 提供，备用值 7.3）
  final double usdToCnyRate;

  /// 最后成功更新价格的时间（用于展示"更新于 X 分钟前"）
  final DateTime? priceLastUpdated;
  final bool priceRefreshFailed;
  final bool hasPartialPrices;
  //swap
  final GestureTapCallback? swapTap;
  //send
  final GestureTapCallback? sendTap;
  //receive
  final GestureTapCallback? receiveTap;
  //buy (in-app purchase)
  final GestureTapCallback? buyTap;

  const WalletBoard({
    super.key,
    required this.accountPrice,
    this.usdToCnyRate = 7.3,
    this.priceLastUpdated,
    this.priceRefreshFailed = false,
    this.hasPartialPrices = false,
    this.swapTap,
    this.walletName,
    this.receiveTap,
    this.sendTap,
    this.buyTap,
  });

  @override
  State<WalletBoard> createState() => _WalletBoardState();
}

class _WalletBoardState extends State<WalletBoard> {
  final oCcy = NumberFormat("#,##0.0#", "en_US");
  final oCcyCny = NumberFormat("#,##0", "zh_CN");

  String _formatUsd(double usd) {
    if (usd == 0) return '\$0.00';
    if (usd > 0 && usd < 0.01) return '< \$0.01';
    if (usd >= 1e9) return '\$${(usd / 1e9).toStringAsFixed(2)}B';
    if (usd >= 1e6) return '\$${(usd / 1e6).toStringAsFixed(2)}M';
    return '\$${oCcy.format(usd)}';
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final cny = widget.accountPrice * widget.usdToCnyRate;
    // Without any quote the total is unknown, which is not the same as zero.
    final unknown = widget.accountPrice == 0 && widget.priceLastUpdated == null;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            S.of(context).g_key_29,
            textAlign: TextAlign.center,
            style: AppTypography.footnote.copyWith(color: c.textSecondary),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              unknown ? '—' : _formatUsd(widget.accountPrice),
              style: AppTypography.hero.copyWith(color: c.textPrimary),
            ),
          ),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppSpacing.space4,
            children: [
              if (widget.accountPrice > 0)
                Text(
                  '≈ ¥${oCcyCny.format(cny)}',
                  style: AppTypography.footnote.copyWith(
                    color: c.textSecondary,
                  ),
                ),
              WalletPriceStatus(
                updated: widget.priceLastUpdated,
                failed: widget.priceRefreshFailed,
                partial: widget.hasPartialPrices,
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [for (final a in _actions()) Flexible(child: a)],
          ),
        ],
      ),
    );
  }

  List<Widget> _actions() => [
    _QuickAction(
      key: const ValueKey<String>('wallet_action_send'),
      label: S.of(context).g_key_48,
      icon: Icons.arrow_upward_rounded,
      onTap: widget.sendTap,
      primary: true,
    ),
    _QuickAction(
      key: const ValueKey<String>('wallet_action_receive'),
      label: S.of(context).g_key_33,
      icon: Icons.arrow_downward_rounded,
      onTap: widget.receiveTap,
    ),
    // Swap 入口:iOS 商店审核对 DEX/交易所类功能审查严格(Guideline 3.1.5),
    // 该按钮在 iOS 上隐藏,仅 Android 保留(AppConfig.swapFeatureEnabled)。
    if (AppConfig.swapFeatureEnabled)
      _QuickAction(
        key: const ValueKey<String>('wallet_action_swap'),
        label: S.of(context).g_key_dex_swap_btn,
        icon: Icons.swap_horiz_rounded,
        onTap: widget.swapTap,
      ),
  ];
}

/// Round shortcut with its name below; only the page's main action is filled.
class _QuickAction extends StatelessWidget {
  const _QuickAction({
    super.key,
    required this.label,
    required this.icon,
    this.onTap,
    this.primary = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.brXl,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 96),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Ink(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: primary ? c.brandFill : c.brandSubtle,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: 24,
                    color: primary ? c.onBrandFill : c.brandOnTint,
                  ),
                ),
                SizedBox(height: AppSpacing.space2),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: AppTypography.footnote.copyWith(
                    color: c.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Advances only the age label; never requests quotes or rebuilds asset rows.
class WalletPriceStatus extends StatefulWidget {
  const WalletPriceStatus({
    super.key,
    this.updated,
    this.failed = false,
    this.partial = false,
    this.now,
  });

  final DateTime? updated;
  final bool failed;
  final bool partial;
  final DateTime Function()? now;

  @override
  State<WalletPriceStatus> createState() => _WalletPriceStatusState();
}

class _WalletPriceStatusState extends State<WalletPriceStatus>
    with WidgetsBindingObserver {
  Timer? _timer;

  DateTime get _now => (widget.now ?? DateTime.now)();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _schedule();
  }

  @override
  void didUpdateWidget(WalletPriceStatus oldWidget) {
    super.didUpdateWidget(oldWidget);
    _schedule();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _schedule();
    if (state == AppLifecycleState.resumed) setState(() {});
  }

  void _schedule() {
    _timer?.cancel();
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    if (widget.updated == null ||
        widget.partial ||
        widget.failed ||
        !TickerMode.of(context) ||
        (lifecycle != null && lifecycle != AppLifecycleState.resumed)) {
      return;
    }
    final age = _now.difference(widget.updated!);
    // Align to the displayed minute/hour boundary, including after resume.
    final unit = age.inHours >= 1
        ? const Duration(hours: 1)
        : const Duration(minutes: 1);
    final elapsed = age.isNegative ? 0 : age.inMicroseconds;
    final delay = Duration(
      microseconds: unit.inMicroseconds - elapsed % unit.inMicroseconds,
    );
    _timer = Timer(delay, () {
      if (!mounted) return;
      setState(() {});
      _schedule();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final minutes = widget.updated == null
        ? 0
        : _now.difference(widget.updated!).inMinutes;
    final label = widget.partial
        ? s.g_wallet_prices_partial
        : widget.updated == null
        ? s.g_wallet_prices_unavailable
        : widget.failed
        ? s.g_wallet_prices_cached
        : minutes < 1
        ? s.g_wallet_prices_just_updated
        : minutes < 60
        ? s.g_wallet_prices_minutes(minutes)
        : s.g_wallet_prices_hours(minutes ~/ 60);
    return Text(
      label,
      key: const ValueKey('wallet_price_status'),
      style: AppTypography.footnote.copyWith(
        color: AppColorTokens.of(context).textSecondary,
      ),
    );
  }
}
