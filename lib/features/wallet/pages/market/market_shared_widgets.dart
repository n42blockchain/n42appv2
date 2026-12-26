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

  Widget _coinAvatar(BuildContext context, String url, String symbol) {
    const size = 40.0;
    final tokens = AppColorTokens.of(context);
    final initial = symbol.trim().isEmpty
        ? '?'
        : symbol.trim()[0].toUpperCase();
    final fallback = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tokens.brandSubtle,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          initial,
          style: AppTypography.headline.copyWith(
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
    final price = source.priceOf(coin);
    final change = source.changeOf(coin);
    final detailStyle = AppTypography.footnote.copyWith(
      color: tokens.textSecondary,
    );

    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.space8,
        right: AppSpacing.space8,
        bottom: AppSpacing.space4,
      ),
      child: AppCard(
        onTap: onTap,
        padding: EdgeInsetsDirectional.only(
          start: AppSpacing.space6,
          top: AppSpacing.space6,
          bottom: AppSpacing.space6,
        ),
        child: Row(
          children: [
            _coinAvatar(context, _imageUrl, _symbol),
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
                      style: AppTypography.subheadline.copyWith(
                        fontWeight: FontWeight.w600,
                        color: tokens.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          _symbol.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: detailStyle,
                        ),
                      ),
                      if (_rank != null) ...[
                        SizedBox(width: AppSpacing.space2),
                        Text('#$_rank', style: detailStyle),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            if (source != _CoinSource.search) ...[
              SizedBox(width: AppSpacing.space4),
              // Only a price longer than this is scaled down, never cut off.
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 128),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerEnd,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        price == null
                            ? '—'
                            : '\$${formatMarketPriceDisplay(price)}',
                        style: AppTypography.subheadline.copyWith(
                          fontFeatures: const [FontFeature.tabularFigures()],
                          fontWeight: FontWeight.w600,
                          color: tokens.textPrimary,
                        ),
                      ),
                      if (change == null)
                        Text('—', style: detailStyle)
                      else
                        AppBadge(
                          label: fmtPct(change),
                          tone: change >= 0
                              ? AppBadgeTone.success
                              : AppBadgeTone.danger,
                        ),
                    ],
                  ),
                ),
              ),
            ],
            if (_coinId.isNotEmpty)
              AppTapArea(
                tooltip: S.of(context).g_alert_set,
                onTap: () => onSetAlert(context, coin),
                child: Icon(
                  alertActive
                      ? Icons.notifications_active_rounded
                      : Icons.notifications_none_rounded,
                  color: alertActive ? tokens.brand : tokens.textSecondary,
                  size: 20,
                ),
              ),
            AppTapArea(
              tooltip: S.of(context).g_market_watchlist,
              onTap: () => onToggleWatchlist(_symbol),
              child: Icon(
                inWatchlist ? Icons.star_rounded : Icons.star_outline_rounded,
                color: inWatchlist
                    ? AppColorTokens.highlight
                    : tokens.textSecondary,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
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
    final isError = error != null && error!.isNotEmpty;

    Widget body = AppEmptyState(
      icon: isError ? Icons.error_outline_rounded : icon,
      title: isError ? S.of(context).g_key_5 : message,
      message: isError ? error : null,
      action: isError
          ? AppButton(
              key: const ValueKey<String>('market_retry_button'),
              label: S.of(context).g_key_retry,
              onPressed: onRefresh == null
                  ? null
                  : () => unawaited(onRefresh!()),
              icon: Icons.refresh,
              variant: AppButtonVariant.secondary,
              expand: false,
            )
          : null,
    );

    if (onRefresh != null) {
      body = RefreshIndicator(
        onRefresh: onRefresh!,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [SliverFillRemaining(hasScrollBody: false, child: body)],
        ),
      );
    }

    return body;
  }
}

class _RowsSkeleton extends StatelessWidget {
  const _RowsSkeleton();

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    physics: const NeverScrollableScrollPhysics(),
    padding: EdgeInsets.all(AppSpacing.space8),
    child: const TransactionRowsSkeleton(rows: 8),
  );
}

/// First row of a coin list: how fresh the prices are, and why they could not
/// be refreshed when the last request failed.
class _ListHeader extends StatelessWidget {
  const _ListHeader({this.updatedLabel, this.error, this.child});

  final String? updatedLabel;
  final String? error;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final label = [
      if (error != null) S.of(context).g_key_5,
      ?updatedLabel,
    ].join(' · ');
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ?child,
          if (label.isNotEmpty)
            Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
              child: Text(
                label,
                style: AppTypography.footnote.copyWith(
                  color: AppColorTokens.of(context).textSecondary,
                ),
              ),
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

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_ui_fear_greed,
            style: AppTypography.footnote.copyWith(color: tokens.textSecondary),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '${data.value}',
                style: AppTypography.displayLg.copyWith(
                  color: tokens.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Text(
                  data.classification,
                  style: AppTypography.subheadline.copyWith(
                    color: tokens.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space4),
          ClipRRect(
            borderRadius: AppRadius.brPill,
            child: LinearProgressIndicator(
              value: data.value / 100,
              minHeight: 6,
              color: Color(data.level.colorValue),
              backgroundColor: tokens.disabledBg,
            ),
          ),
        ],
      ),
    );
  }
}
