// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

part of 'market_page.dart';

// ─── Shared coin tile ────────────────────────────────────────────────────────

class _CoinTile extends StatelessWidget {
  final Map<String, dynamic> coin;
  final _CoinSource source;
  final bool inWatchlist;
  final bool alertActive;
  final VoidCallback onTap;
  final ValueChanged<String> onToggleWatchlist;
  final void Function(BuildContext ctx, Map<String, dynamic> coin) onSetAlert;

  const _CoinTile({
    required this.coin,
    required this.source,
    required this.inWatchlist,
    required this.alertActive,
    required this.onTap,
    required this.onToggleWatchlist,
    required this.onSetAlert,
  });

  String get _coinId => switch (source) {
    _CoinSource.trending || _CoinSource.search => coin['id']?.toString() ?? '',
    _CoinSource.watchlist => coin['coin_gecko_id']?.toString() ?? '',
  };

  String get _symbol => switch (source) {
    _CoinSource.trending ||
    _CoinSource.search => (coin['symbol'] ?? '').toString().toLowerCase(),
    _CoinSource.watchlist => (coin['coin'] ?? '').toString().toLowerCase(),
  };

  String get _name => (coin['name'] ?? '').toString();

  String get _imageUrl => switch (source) {
    _CoinSource.trending ||
    _CoinSource.search => coin['large'] ?? coin['thumb'] ?? '',
    _CoinSource.watchlist => coin['image'] ?? '',
  };

  int? get _rank {
    final r = coin['market_cap_rank'];
    if (r == null) return null;
    if (r is int) return r;
    if (r is num) return r.toInt();
    return int.tryParse(r.toString());
  }

  double get _price => switch (source) {
    _CoinSource.trending =>
      double.tryParse(
            (coin['data']?['price'] ?? '')
                .toString()
                .replaceAll(r'$', '')
                .replaceAll(',', ''),
          ) ??
          0.0,
    _CoinSource.search => 0.0,
    _CoinSource.watchlist => _toDouble(coin['price']),
  };

  double get _pct24h => switch (source) {
    _CoinSource.trending => _toDouble(
      coin['data']?['price_change_percentage_24h']?['usd'],
    ),
    _CoinSource.search => 0.0,
    _CoinSource.watchlist => _toDouble(coin['price_change_per_24h']),
  };

  static double _toDouble(dynamic v) {
    if (v is num) return v.toDouble();
    return double.tryParse(v?.toString() ?? '') ?? 0.0;
  }

  Widget _coinAvatar(BuildContext context, String url, String symbol) {
    final size = AppSpacing.space12;
    final tokens = AppColorTokens.of(context);
    final initial = symbol.trim().isEmpty
        ? '?'
        : symbol.trim()[0].toUpperCase();
    final fallback = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tokens.brand.withValues(alpha: 0.12),
        shape: BoxShape.circle,
        border: Border.all(color: tokens.border.withAlpha(60), width: 0.5),
      ),
      child: Center(
        child: Text(
          initial,
          style: AppTypography.caption.copyWith(
            color: tokens.brandOnTint,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
    if (url.isEmpty) return fallback;
    return ClipRRect(
      borderRadius: AppRadius.brPill,
      child: ImageNetWork(
        imageUrl: url,
        width: size,
        height: size,
        builder: (context, imageUrl, placeholder) => CachedNetworkImage(
          imageUrl: imageUrl,
          width: size,
          height: size,
          fit: BoxFit.cover,
          placeholder: (_, _) => fallback,
          errorWidget: (_, _, _) => fallback,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    final textColor = tokens.textPrimary;
    final subColor = tokens.textSecondary;
    final isPositive = _pct24h >= 0;
    final pctColor = isPositive ? tokens.success : tokens.danger;
    final showPrice = source != _CoinSource.search;

    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.brLg,
      highlightColor: tokens.brand.withValues(alpha: 0.08),
      child: Container(
        margin: EdgeInsets.symmetric(
          horizontal: AppSpacing.space8,
          vertical: AppSpacing.space2,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space4,
        ),
        decoration: BoxDecoration(
          color: tokens.bgSurface,
          borderRadius: AppRadius.brLg,
          border: Border.all(color: tokens.border.withAlpha(50), width: 0.5),
        ),
        child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                _coinAvatar(context, _imageUrl, _symbol),
                if (_rank != null)
                  Positioned(
                    left: -AppSpacing.space2,
                    top: -AppSpacing.space2,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.space2,
                        vertical: 0.5,
                      ),
                      decoration: BoxDecoration(
                        color: tokens.border.withAlpha(110),
                        borderRadius: AppRadius.brSm,
                      ),
                      child: Text(
                        '#$_rank',
                        style: AppTypography.captionSm.copyWith(
                          color: textColor.withAlpha(180),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(width: AppSpacing.space6),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Tooltip(
                    message: _name,
                    child: Text(
                      _name,
                      style: AppTypography.caption.copyWith(
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(height: 1.5),
                  Text(
                    _symbol.toUpperCase(),
                    style: AppTypography.captionSm.copyWith(
                      fontWeight: FontWeight.w400,
                      color: subColor,
                    ),
                  ),
                ],
              ),
            ),
            if (showPrice) ...[
              SizedBox(width: AppSpacing.space4),
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 52.0),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerRight,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _price > 0 ? '\$${_formatPrice(_price)}' : '--',
                        style: AppTypography.caption.copyWith(
                          fontFeatures: const [FontFeature.tabularFigures()],
                          fontWeight: FontWeight.w600,
                          color: textColor,
                        ),
                      ),
                      SizedBox(height: 1.5),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.space2,
                          vertical: 1.0,
                        ),
                        decoration: BoxDecoration(
                          color: pctColor.withValues(alpha: 0.12),
                          borderRadius: AppRadius.brSm,
                        ),
                        child: Text(
                          '${isPositive ? '+' : ''}${_pct24h.toStringAsFixed(2)}%',
                          style: AppTypography.captionSm.copyWith(
                            color: pctColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            SizedBox(width: AppSpacing.space2),
            if (_coinId.isNotEmpty)
              SizedBox(
                width: 20.0,
                height: 20.0,
                child: IconButton(
                  tooltip: S.of(context).g_alert_set,
                  onPressed: () => onSetAlert(context, coin),
                  icon: Icon(
                    alertActive
                        ? Icons.notifications_active_rounded
                        : Icons.notifications_none_rounded,
                    color: alertActive ? tokens.brand : subColor,
                    size: 12.0,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints.tightFor(
                    width: 20.0,
                    height: 20.0,
                  ),
                ),
              ),
            SizedBox(
              width: 20.0,
              height: 20.0,
              child: IconButton(
                tooltip: S.of(context).g_market_watchlist,
                onPressed: () => onToggleWatchlist(_symbol),
                icon: Icon(
                  inWatchlist ? Icons.star_rounded : Icons.star_outline_rounded,
                  color: inWatchlist ? AppColorTokens.highlight : subColor,
                  size: 13.0,
                ),
                padding: EdgeInsets.zero,
                constraints: BoxConstraints.tightFor(width: 20.0, height: 20.0),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatPrice(double price) {
    return formatMarketPriceDisplay(price);
  }
}

// ─── Empty state ─────────────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;
  final String? error;
  final Future<void> Function()? onRefresh;

  const _EmptyState({
    required this.icon,
    required this.message,
    this.error,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    final subColor = tokens.textPrimary.withAlpha(128);
    final isError = error != null && error!.isNotEmpty;

    Widget body = Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: AppTouch.target,
              height: AppTouch.target,
              decoration: BoxDecoration(
                color: isError
                    ? tokens.danger.withValues(alpha: 0.10)
                    : subColor.withAlpha(14),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isError ? Icons.error_outline_rounded : icon,
                size: 24.0,
                color: isError ? tokens.danger : subColor.withAlpha(160),
              ),
            ),
            SizedBox(height: AppSpacing.space4),
            Text(
              isError ? S.of(context).g_key_5 : message,
              textAlign: TextAlign.center,
              style: AppTypography.caption.copyWith(
                fontWeight: FontWeight.w500,
                color: isError ? tokens.textPrimary : subColor,
              ),
            ),
            if (isError) ...[
              SizedBox(height: AppSpacing.space2),
              Text(
                error!,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.captionSm.copyWith(color: subColor),
              ),
              SizedBox(height: AppSpacing.space6),
              AppButton(
                key: const ValueKey<String>('market_retry_button'),
                label: S.of(context).g_key_retry,
                onPressed: onRefresh == null
                    ? null
                    : () => unawaited(onRefresh!()),
                icon: Icons.refresh,
                variant: AppButtonVariant.secondary,
                expand: false,
              ),
            ],
          ],
        ),
      ),
    );

    if (onRefresh != null) {
      body = RefreshIndicator(
        onRefresh: onRefresh!,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.6,
            child: body,
          ),
        ),
      );
    }

    return body;
  }
}

class _CoinTileSkeleton extends StatelessWidget {
  const _CoinTileSkeleton();

  @override
  Widget build(BuildContext context) {
    final fill = AppColorTokens.of(context).border.withAlpha(50);
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space2,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space4,
        vertical: AppSpacing.space4,
      ),
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).bgSurface,
        borderRadius: AppRadius.brLg,
        border: Border.all(
          color: AppColorTokens.of(context).border.withAlpha(50),
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: AppSpacing.space12,
            height: AppSpacing.space12,
            decoration: BoxDecoration(color: fill, shape: BoxShape.circle),
          ),
          SizedBox(width: AppSpacing.space6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48.0,
                  height: AppSpacing.space2,
                  decoration: BoxDecoration(
                    color: fill,
                    borderRadius: AppRadius.brSm,
                  ),
                ),
                SizedBox(height: AppSpacing.space2),
                Container(
                  width: AppSpacing.space12,
                  height: AppSpacing.space2,
                  decoration: BoxDecoration(
                    color: fill,
                    borderRadius: AppRadius.brSm,
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 36.0,
            height: AppSpacing.space2,
            decoration: BoxDecoration(
              color: fill,
              borderRadius: AppRadius.brSm,
            ),
          ),
          SizedBox(width: AppSpacing.space6),
          Container(
            width: AppSpacing.space6,
            height: AppSpacing.space6,
            decoration: BoxDecoration(color: fill, shape: BoxShape.circle),
          ),
        ],
      ),
    );
  }
}

// ─── Fear & Greed Badge ───────────────────────────────────────────────────────

class _FearGreedStrip extends StatelessWidget {
  final FearGreedData data;
  const _FearGreedStrip({required this.data});

  @override
  Widget build(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    final level = data.level;
    final color = Color(level.colorValue);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space6,
        vertical: AppSpacing.space4,
      ),
      decoration: BoxDecoration(
        color: tokens.bgSurface,
        borderRadius: AppRadius.brLg,
        border: Border.all(color: tokens.border.withAlpha(50), width: 0.5),
      ),
      child: Row(
        children: [
          Text(
            level.emoji,
            style: AppTypography.caption.copyWith(fontWeight: FontWeight.w400),
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  S.of(context).g_ui_fear_greed,
                  style: AppTypography.captionSm.copyWith(
                    color: tokens.textSecondary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 1.0),
                Text(
                  '${data.classification} · ${data.value}',
                  style: AppTypography.caption.copyWith(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          SizedBox(width: AppSpacing.space6),
          SizedBox(
            width: 36.0,
            height: AppSpacing.space2,
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: tokens.border.withAlpha(60),
                    borderRadius: AppRadius.brPill,
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: FractionallySizedBox(
                    widthFactor: (data.value / 100).clamp(0.0, 1.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: AppRadius.brPill,
                      ),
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
