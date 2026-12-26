import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/ens_address_display.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/market/market_price_format_utils.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:n42_wallet/generated/l10n.dart';

/// USD unit price of [cm], or null when no quote is known.
String? assetUnitPriceText(CoinModel cm) =>
    cm.coinPrice > 0 ? '\$${formatMarketPriceDisplay(cm.coinPrice)}' : null;

/// USD value of the balance of [cm], or null when it cannot be known.
String? assetValueText(CoinModel cm) {
  if (cm.balance == BigInt.zero) return '\$0.00';
  if (cm.coinPrice <= 0) return null;
  return cm.value < 0.01
      ? '< \$0.01'
      : '\$${NumberFormat('#,##0.00', 'en_US').format(cm.value)}';
}

/// Head of an asset page: identity, balance, shortcuts, then the key facts.
class WalletChainInfoBoard extends StatelessWidget {
  final String? address; //地址
  final String? coinType; // 链类型（用于 ENS 解析）
  final String? iconUrl;
  final String? balanceStr; //token 余额

  /// USD value of the balance; null when the price is unknown.
  final String? balanceDollarStr;

  /// USD unit price; null when the price is unknown.
  final String? marketValueStr;

  /// The last balance read failed, so [balanceStr] may be outdated.
  final bool balanceStale;
  final String? lockAmountStr; //锁定额度
  final GestureTapCallback? xmlLockInfoTap; // xml(ripple)锁定额度详情点击事件
  final GestureTapCallback? sendTap; //交易点击
  final GestureTapCallback? receiveTap; //收款码点击
  final GestureTapCallback? browserTap; //浏览器点击
  const WalletChainInfoBoard({
    required this.address,
    this.coinType,
    this.iconUrl,
    required this.balanceStr,
    required this.balanceDollarStr,
    required this.marketValueStr,
    this.balanceStale = false,
    required this.lockAmountStr,
    required this.sendTap,
    required this.receiveTap,
    required this.browserTap,
    required this.xmlLockInfoTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    const defaultIcon = 'assets/img/list_default.png';
    final secondary = AppTypography.subheadline.copyWith(
      color: c.textSecondary,
    );

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      child: Column(
        children: [
          ExcludeSemantics(
            child: ClipOval(
              child: SizedBox.square(
                dimension: 56,
                child: (iconUrl ?? '').isEmpty
                    ? Image.asset(defaultIcon)
                    : ImageNetWork(
                        imageUrl: iconUrl!,
                        placeholder: defaultIcon,
                        width: 56,
                        height: 56,
                      ),
              ),
            ),
          ),
          SizedBox(height: AppSpacing.space4),
          // A truncated amount reads as a different amount: shrink instead.
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              balanceStr ?? '—',
              maxLines: 1,
              style: AppTypography.hero.copyWith(color: c.textPrimary),
            ),
          ),
          Text(
            balanceDollarStr == null
                ? '— · ${s.g_wallet_prices_unavailable}'
                : '≈ $balanceDollarStr',
            textAlign: TextAlign.center,
            style: secondary,
          ),
          if (balanceStale)
            Padding(
              padding: EdgeInsets.only(top: AppSpacing.space4),
              child: AppBadge(
                label: s.g_wallet_balance_warning,
                tone: AppBadgeTone.warning,
                icon: Icons.error_outline,
              ),
            ),
          SizedBox(height: AppSpacing.space8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                child: _AssetAction(
                  label: s.g_key_48,
                  icon: Icons.arrow_upward_rounded,
                  onTap: sendTap,
                  primary: true,
                ),
              ),
              Flexible(
                child: _AssetAction(
                  label: s.g_key_33,
                  icon: Icons.arrow_downward_rounded,
                  onTap: receiveTap,
                ),
              ),
              Flexible(
                child: _AssetAction(
                  label: s.g_key_196,
                  icon: Icons.travel_explore_rounded,
                  onTap: browserTap,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space8),
          AppCard(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space8,
              vertical: AppSpacing.space2,
            ),
            child: Column(
              children: [
                _Fact(
                  label: s.g_key_address,
                  child: EnsAddressDisplay(
                    address: address ?? '',
                    coinType: coinType ?? 'ETH',
                    style: EnsDisplayStyle.compact,
                    showAvatar: true,
                    showCopy: true,
                    fontSize: AppTypography.subheadline.fontSize,
                    subtitleColor: c.textPrimary,
                  ),
                ),
                _Fact(
                  label: s.g_wallet_coin_unit_price,
                  child: Text(
                    marketValueStr ?? '—',
                    textAlign: TextAlign.end,
                    style: AppTypography.subheadline.copyWith(
                      color: c.textPrimary,
                    ),
                  ),
                ),
                if (xmlLockInfoTap != null)
                  _Fact(
                    label: s.g_key_xml_0,
                    trailing: AppTapArea(
                      onTap: xmlLockInfoTap,
                      tooltip: s.g_key_aa_details,
                      child: Icon(
                        Icons.info_outline,
                        color: c.brand,
                        size: 20.0,
                      ),
                    ),
                    child: Text(
                      lockAmountStr ?? '—',
                      textAlign: TextAlign.end,
                      style: AppTypography.subheadline.copyWith(
                        color: c.textPrimary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact({required this.label, required this.child, this.trailing});

  final String label;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: AppTouch.minTarget),
    child: Row(
      children: [
        Text(
          label,
          style: AppTypography.subheadline.copyWith(
            color: AppColorTokens.of(context).textSecondary,
          ),
        ),
        SizedBox(width: AppSpacing.space8),
        Expanded(
          child: Align(alignment: AlignmentDirectional.centerEnd, child: child),
        ),
        ?trailing,
      ],
    ),
  );
}

/// Same round shortcut as the wallet home board.
class _AssetAction extends StatelessWidget {
  const _AssetAction({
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
            padding: EdgeInsets.all(AppSpacing.space2),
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
