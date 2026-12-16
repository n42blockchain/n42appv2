// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:n42_wallet/core/market/crypto_news_service.dart';
import 'package:n42_wallet/core/market/fear_greed_service.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/features/widgets/app_home_top_bar.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/api/market_api.dart';
import 'package:n42_wallet/features/wallet/api/market_api_payload_utils.dart';
import 'package:n42_wallet/features/wallet/pages/market/market_coin_info.dart';
import 'package:n42_wallet/features/wallet/pages/market/market_price_format_utils.dart';
import 'package:n42_wallet/features/wallet/pages/market/price_alert_sheet.dart';
import 'package:n42_wallet/features/wallet/services/coin_price_alert_service.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/widgets/image_network.dart'
    show ImageNetWork;
import 'package:n42_wallet/shared/utils/in_app_browser.dart';

import 'market_search_utils.dart';

part 'market_shared_widgets.dart';
part 'market_coin_tabs.dart';
part 'market_news_tab.dart';

// ─── Entry point ─────────────────────────────────────────────────────────────

class MarketPage extends ConsumerStatefulWidget {
  const MarketPage({super.key})
    : _loadInitialData = true,
      trendingLoader = null,
      searchLoader = null;

  @visibleForTesting
  const MarketPage.withoutInitialData({super.key})
    : _loadInitialData = false,
      trendingLoader = null,
      searchLoader = null;

  @visibleForTesting
  const MarketPage.withTrendingLoader({
    super.key,
    this.trendingLoader,
    this.searchLoader,
  }) : _loadInitialData = true;

  final bool _loadInitialData;

  /// 仅供测试注入：为空时走真实 CoinGecko + N42 fallback。
  final Future<List<Map<String, dynamic>>> Function()? trendingLoader;

  /// 仅供测试注入：为空时走真实 CoinGecko 搜索。
  final Future<List<Map<String, dynamic>>> Function(String query)? searchLoader;

  @override
  ConsumerState<MarketPage> createState() => _MarketPageState();
}

class _MarketPageState extends ConsumerState<MarketPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Trending
  List<Map<String, dynamic>> _trending = [];
  bool _trendingLoading = false;
  bool _trendingIsFallback = false; // true when using N42 backend fallback
  String? _trendingError;
  DateTime? _trendingUpdatedAt;

  // Search
  final _searchCtrl = TextEditingController();
  List<Map<String, dynamic>> _searchResults = [];
  bool _searchLoading = false;
  String? _searchError;
  Timer? _debounce;
  int _searchGeneration = 0;
  String _activeSearchQuery = '';

  // Watchlist
  List<String> _watchlistSymbols = [];
  List<Map<String, dynamic>> _watchlistCoins = [];
  bool _watchlistLoading = false;
  String? _watchlistError;
  DateTime? _watchlistUpdatedAt;
  int _watchlistGeneration = 0;

  // Price alerts (coinId → config)
  Map<String, CoinPriceAlertConfig> _priceAlerts = {};
  int _alertsGeneration = 0;

  // Price alert polling timer

  // Fear & Greed
  FearGreedData? _fearGreed;

  // News
  List<NewsArticle> _news = [];
  bool _newsLoading = false;
  String? _newsError;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _tabController.addListener(_onTabChanged);
    if (!widget._loadInitialData) return;
    _loadTrending();
    _loadWatchlist();
    _loadAlerts();
    // 价格提醒检查统一由 main.dart 全局 5 分钟循环负责——MarketPage 已
    // 恢复为常驻底部 tab(IndexedStack),若此处再起同周期轮询会造成
    // 行情请求翻倍 + 冷却读写竞态下同币重复弹通知(接线复审 P1)。
    // 页内仅保留 _loadAlerts 供铃铛 UI 状态。
    _loadFearGreed();
    _loadNews();
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    _searchCtrl.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onTabChanged() {
    setState(() {});
  }

  // ─── Fear & Greed + News loaders ────────────────────────────────────────

  Future<void> _loadFearGreed() async {
    try {
      final data = await FearGreedService.fetch();
      if (mounted && data != null) {
        setState(() => _fearGreed = data);
      }
    } catch (e) {
      AppLogger.w('MarketPage', 'failed to load fear & greed: $e');
    }
  }

  Future<void> _loadNews() async {
    if (_newsLoading) return;
    if (mounted) {
      setState(() {
        _newsLoading = true;
        _newsError = null;
      });
    }
    try {
      final list = await CryptoNewsService.fetchLatest();
      if (mounted) {
        setState(() {
          _news = list;
          _newsLoading = false;
        });
      }
    } catch (e) {
      AppLogger.w('MarketPage', 'failed to load news: $e');
      if (mounted) {
        setState(() {
          _newsLoading = false;
          _newsError = e.toString();
        });
      }
    }
  }

  // ─── Price alert helpers ─────────────────────────────────────────────────

  Future<void> _loadAlerts() async {
    final requestId = ++_alertsGeneration;
    try {
      final alerts = await CoinPriceAlertService.loadAll();
      if (mounted && requestId == _alertsGeneration) {
        setState(() => _priceAlerts = alerts);
      }
    } catch (e) {
      AppLogger.w('MarketPage', 'failed to load alerts: $e');
    }
  }

  Future<void> _openAlertSheet(
    BuildContext ctx,
    String coinId,
    String symbol,
    String name,
    double currentPrice,
  ) async {
    final changed = await showPriceAlertSheet(
      context: ctx,
      coinId: coinId,
      symbol: symbol,
      name: name,
      currentPrice: currentPrice,
    );
    if (changed == true) await _loadAlerts();
  }

  /// Parse a numeric price from a dynamic value (num or String).
  double _parsePrice(dynamic v) =>
      (v is num) ? v.toDouble() : double.tryParse(v?.toString() ?? '') ?? 0.0;

  /// Parse the price from a trending coin's nested data structure.
  double _parseTrendingPrice(Map<String, dynamic> coin) =>
      double.tryParse(
        (coin['data']?['price'] ?? '')
            .toString()
            .replaceAll(r'$', '')
            .replaceAll(',', ''),
      ) ??
      0.0;

  // ─── Data loaders ───────────────────────────────────────────────────────────

  Future<void> _loadTrending() async {
    if (_trendingLoading) return;
    setState(() {
      _trendingLoading = true;
      _trendingError = null;
    });
    final injectedLoader = widget.trendingLoader;
    if (injectedLoader != null) {
      try {
        final result = await injectedLoader();
        if (mounted) {
          setState(() {
            _trending = result;
            _trendingIsFallback = false;
            _trendingLoading = false;
            _trendingUpdatedAt = DateTime.now();
          });
        }
      } catch (e) {
        AppLogger.w('MarketPage', 'failed to load trending: $e');
        if (mounted) {
          setState(() {
            _trendingLoading = false;
            _trendingError = e.toString();
          });
        }
      }
      return;
    }
    try {
      final api = MarketApi();
      List<Map<String, dynamic>> result;
      try {
        result = await api.getTrendingCoins(throwOnError: true);
      } catch (_) {
        // CoinGecko 不可达时继续走 N42 fallback；fallback 也失败才暴露错误态。
        result = <Map<String, dynamic>>[];
      }
      var isFallback = false;

      if (result.isEmpty) {
        AppLogger.d(
          'MarketPage',
          'CoinGecko trending empty, trying N42 fallback',
        );
        result = await api.getFallbackTrendingCoins(throwOnError: true);
        isFallback = result.isNotEmpty;
      }

      if (mounted) {
        setState(() {
          _trending = result;
          _trendingIsFallback = isFallback;
          _trendingLoading = false;
          _trendingUpdatedAt = DateTime.now();
        });
      }
    } catch (e) {
      AppLogger.w('MarketPage', 'failed to load trending: $e');
      if (mounted) {
        setState(() {
          _trendingLoading = false;
          _trendingError = e.toString();
        });
      }
    }
  }

  void _onSearchChanged(String q) {
    _debounce?.cancel();
    final query = q.trim();
    _activeSearchQuery = query;
    if (mounted) setState(() => _searchError = null);
    final requestId = ++_searchGeneration;
    if (query.isEmpty) {
      setState(() {
        _searchResults = [];
        _searchLoading = false;
      });
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 300), () async {
      if (!mounted ||
          !shouldApplyMarketSearchResponse(
            requestId: requestId,
            activeRequestId: _searchGeneration,
            requestQuery: query,
            activeQuery: _activeSearchQuery,
          )) {
        return;
      }
      setState(() => _searchLoading = true);
      try {
        final injectedSearch = widget.searchLoader;
        final result = injectedSearch != null
            ? await injectedSearch(query)
            : await MarketApi().searchCoins(query, throwOnError: true);
        if (mounted &&
            shouldApplyMarketSearchResponse(
              requestId: requestId,
              activeRequestId: _searchGeneration,
              requestQuery: query,
              activeQuery: _activeSearchQuery,
            )) {
          setState(() {
            _searchResults = result;
            _searchLoading = false;
            _searchError = null;
          });
        }
      } catch (e) {
        AppLogger.w('MarketPage', 'failed to search coins: $e');
        if (mounted &&
            shouldApplyMarketSearchResponse(
              requestId: requestId,
              activeRequestId: _searchGeneration,
              requestQuery: query,
              activeQuery: _activeSearchQuery,
            )) {
          setState(() {
            _searchLoading = false;
            _searchError = e.toString();
          });
        }
      }
    });
  }

  Future<void> _loadWatchlist() async {
    final requestId = ++_watchlistGeneration;
    if (mounted) setState(() => _watchlistError = null);
    try {
      final symbols = await SPUtil().getMarketWatchlist();
      if (!mounted || requestId != _watchlistGeneration) return;
      setState(() {
        _watchlistSymbols = symbols;
        _watchlistLoading = symbols.isNotEmpty;
        if (symbols.isEmpty) {
          _watchlistCoins = [];
        }
      });
      if (symbols.isEmpty) return;

      final resp = await MarketApi().getWalletCoinsInfo(symbols.join(','));
      if (!mounted || requestId != _watchlistGeneration) return;
      if (resp['error'] != false) {
        throw StateError(
          resp['data']?.toString() ?? 'Watchlist request failed',
        );
      }
      final coins = extractMarketCoinItems(resp['data']);
      setState(() {
        _watchlistCoins = coins;
        _watchlistLoading = false;
        _watchlistUpdatedAt = DateTime.now();
      });
    } catch (e) {
      AppLogger.w('MarketPage', 'failed to load watchlist: $e');
      if (!mounted || requestId != _watchlistGeneration) return;
      setState(() {
        _watchlistCoins = [];
        _watchlistLoading = false;
        _watchlistError = e.toString();
      });
    }
  }

  Future<void> _toggleWatchlist(String symbol) async {
    final lower = symbol.toLowerCase();
    if (lower.isEmpty) return;
    final updated = List<String>.from(_watchlistSymbols);
    if (updated.contains(lower)) {
      updated.remove(lower);
    } else {
      updated.add(lower);
    }
    final normalized = normalizeMarketWatchlistSymbols(updated);
    await SPUtil().saveMarketWatchlist(normalized);
    if (!mounted) return;
    setState(() => _watchlistSymbols = normalized);
    await _loadWatchlist();
  }

  // ─── Navigation ─────────────────────────────────────────────────────────────

  void _navigateToDetail(Map<String, dynamic> coin, _CoinSource source) {
    final normalized = _normalize(coin, source);
    final symbol = (normalized['coin'] ?? '').toString().toLowerCase();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MarketCoinInfo(
          normalized,
          initiallyInWatchlist: _watchlistSymbols.contains(symbol),
          onToggleWatchlist: _toggleWatchlist,
        ),
      ),
    ).then((_) {
      if (!mounted) return;
      _loadAlerts();
    }); // refresh bell states on return
  }

  Map<String, dynamic> _normalize(
    Map<String, dynamic> coin,
    _CoinSource source,
  ) {
    return switch (source) {
      _CoinSource.trending => {
        'coin_gecko_id': coin['id'] ?? '',
        'coin': (coin['symbol'] ?? '').toString().toLowerCase(),
        'name': coin['name'] ?? '',
        'image': coin['large'] ?? coin['thumb'] ?? '',
        'price': _parseTrendingPrice(coin),
        'price_change_per_24h': _parseTrendingPct(coin),
      },
      _CoinSource.search => {
        'coin_gecko_id': coin['id'] ?? '',
        'coin': (coin['symbol'] ?? '').toString().toLowerCase(),
        'name': coin['name'] ?? '',
        'image': coin['large'] ?? coin['thumb'] ?? '',
        'price': 0.0,
        'price_change_per_24h': 0.0,
      },
      _CoinSource.watchlist => {
        'coin_gecko_id': coin['coin_gecko_id'] ?? '',
        'coin': coin['coin'] ?? '',
        'name': coin['name'] ?? '',
        'image': coin['image'] ?? '',
        'price': _parsePrice(coin['price']),
        'price_change_per_24h': _parsePrice(coin['price_change_per_24h']),
      },
    };
  }

  double _parseTrendingPct(Map<String, dynamic> coin) {
    final pct = coin['data']?['price_change_percentage_24h']?['usd'] ?? 0.0;
    return pct is num ? pct.toDouble() : 0.0;
  }

  String? _trendingUpdatedLabel() => _updatedLabelFor(_trendingUpdatedAt);

  String? _watchlistUpdatedLabel() => _updatedLabelFor(_watchlistUpdatedAt);

  String? _updatedLabelFor(DateTime? updatedAt) {
    if (updatedAt == null) return null;
    final minutes = DateTime.now().difference(updatedAt).inMinutes;
    if (minutes < 1) return S.of(context).g_wallet_prices_just_updated;
    if (minutes < 60) return S.of(context).g_wallet_prices_minutes(minutes);
    return S.of(context).g_wallet_prices_hours(minutes ~/ 60);
  }

  // ─── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final bgColor = AppColorTokens.of(context).bgBase;
    final textColor = AppColorTokens.of(context).textPrimary;
    final accentColor = AppColorTokens.of(context).brand;

    return Scaffold(
      key: const ValueKey<String>('market_page'),
      backgroundColor: bgColor,
      body: Column(
        children: [
          _buildHeader(context, textColor, accentColor),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _TrendingTab(
                  coins: _trending,
                  loading: _trendingLoading,
                  error: _trendingError,
                  updatedLabel: _trendingUpdatedLabel(),
                  isFallback: _trendingIsFallback,
                  watchlistSymbols: _watchlistSymbols,
                  priceAlerts: _priceAlerts,
                  onTap: (c) => _navigateToDetail(
                    c,
                    _trendingIsFallback
                        ? _CoinSource.watchlist
                        : _CoinSource.trending,
                  ),
                  onToggleWatchlist: _toggleWatchlist,
                  onSetAlert: (ctx, c) => _trendingIsFallback
                      ? _openAlertSheet(
                          ctx,
                          c['coin_gecko_id']?.toString() ?? '',
                          (c['coin'] ?? '').toString().toLowerCase(),
                          c['name']?.toString() ?? '',
                          _parsePrice(c['price']),
                        )
                      : _openAlertSheet(
                          ctx,
                          c['id']?.toString() ?? '',
                          (c['symbol'] ?? '').toString().toLowerCase(),
                          c['name']?.toString() ?? '',
                          _parseTrendingPrice(c),
                        ),
                  onRefresh: _loadTrending,
                ),
                _SearchTab(
                  controller: _searchCtrl,
                  results: _searchResults,
                  loading: _searchLoading,
                  error: _searchError,
                  onRetry: () => _onSearchChanged(_searchCtrl.text),
                  watchlistSymbols: _watchlistSymbols,
                  priceAlerts: _priceAlerts,
                  onChanged: _onSearchChanged,
                  onTap: (c) => _navigateToDetail(c, _CoinSource.search),
                  onToggleWatchlist: _toggleWatchlist,
                  onSetAlert: (ctx, c) => _openAlertSheet(
                    ctx,
                    c['id']?.toString() ?? '',
                    (c['symbol'] ?? '').toString().toLowerCase(),
                    c['name']?.toString() ?? '',
                    0.0,
                  ),
                ),
                _WatchlistTab(
                  coins: _watchlistCoins,
                  symbols: _watchlistSymbols,
                  loading: _watchlistLoading,
                  error: _watchlistError,
                  updatedLabel: _watchlistUpdatedLabel(),
                  priceAlerts: _priceAlerts,
                  onTap: (c) => _navigateToDetail(c, _CoinSource.watchlist),
                  onToggleWatchlist: _toggleWatchlist,
                  onSetAlert: (ctx, c) => _openAlertSheet(
                    ctx,
                    c['coin_gecko_id']?.toString() ?? '',
                    (c['coin'] ?? '').toString().toLowerCase(),
                    c['name']?.toString() ?? '',
                    _parsePrice(c['price']),
                  ),
                  onRefresh: _loadWatchlist,
                ),
                _NewsTab(
                  articles: _news,
                  loading: _newsLoading,
                  error: _newsError,
                  onRefresh: _loadNews,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    Color textColor,
    Color accentColor,
  ) {
    final dividerColor = AppColorTokens.of(context).border;
    final tabLabels = [
      S.of(context).g_market_trending,
      S.of(context).g_market_search,
      S.of(context).g_market_watchlist,
      S.of(context).g_market_news,
    ];
    const tabKeys = [
      'market_tab_trending',
      'market_tab_search',
      'market_tab_watchlist',
      'market_tab_news',
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppHomeTopBar(
          leftActionKey: const ValueKey<String>('market_open_drawer'),
          titleChild: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              S.of(context).g_home_market,
              style: AppTypography.headline.copyWith(color: textColor),
            ),
          ),
          onLeftImageClick: () {
            Scaffold.of(context).openDrawer();
          },
          onLeftImageUri: "assets/img/menu.png",
        ),
        if (_fearGreed != null)
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.space8,
              AppSpacing.space4,
              AppSpacing.space8,
              0,
            ),
            child: _FearGreedStrip(data: _fearGreed!),
          ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.space8,
            AppSpacing.space4,
            AppSpacing.space8,
            AppSpacing.space2,
          ),
          child: SegmentedButton<int>(
            showSelectedIcon: false,
            segments: List<ButtonSegment<int>>.generate(4, (i) {
              final selected = i == _tabController.index;
              return ButtonSegment<int>(
                value: i,
                label: Text(
                  tabLabels[i],
                  key: ValueKey<String>(tabKeys[i]),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.caption.copyWith(
                    color: selected ? accentColor : textColor.withAlpha(150),
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              );
            }),
            selected: {_tabController.index},
            onSelectionChanged: (values) {
              if (values.isEmpty) return;
              final next = values.first;
              if (next != _tabController.index) {
                _tabController.animateTo(next);
              }
            },
            style: ButtonStyle(
              visualDensity: VisualDensity.compact,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              padding: WidgetStateProperty.all(
                EdgeInsets.symmetric(
                  horizontal: AppSpacing.space2,
                  vertical: AppSpacing.space4,
                ),
              ),
              backgroundColor: WidgetStateProperty.resolveWith((states) {
                return states.contains(WidgetState.selected)
                    ? accentColor.withValues(alpha: 0.12)
                    : Colors.transparent;
              }),
              side: WidgetStateProperty.all(
                BorderSide(color: dividerColor.withAlpha(60), width: 0.5),
              ),
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(borderRadius: AppRadius.brMd),
              ),
              overlayColor: WidgetStateProperty.all(
                accentColor.withValues(alpha: 0.08),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Source enum ─────────────────────────────────────────────────────────────

enum _CoinSource { trending, search, watchlist }
