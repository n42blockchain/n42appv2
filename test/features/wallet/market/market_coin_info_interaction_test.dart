import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/models/portfolio_trade.dart';
import 'package:n42_wallet/features/wallet/pages/market/market_coin_info.dart';
import 'package:n42_wallet/features/wallet/pages/market/market_coin_info_sections.dart';
import 'package:n42_wallet/features/widgets/candlestick_chart.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:n42_wallet/shared/domain/entities/ohlc_point.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _OfflineHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) => _OfflineHttpClient();
}

class _OfflineHttpClient implements HttpClient {
  @override
  void Function(X509Certificate cert, String host, int port)?
  badCertificateCallback;

  @override
  void close({bool force = false}) {}

  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) async =>
      throw const SocketException('Network disabled in market coin tests');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MarketAssetBundle extends CachingAssetBundle {
  static final _pixel = base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+/yZcAAAAASUVORK5CYII=',
  );

  @override
  Future<ByteData> load(String key) async {
    if (key == 'assets/img/list.default.png') {
      return ByteData.sublistView(_pixel);
    }
    return rootBundle.load(key);
  }
}

void main() {
  late HttpOverrides? originalOverrides;

  setUp(() {
    originalOverrides = HttpOverrides.current;
    HttpOverrides.global = _OfflineHttpOverrides();
    SharedPreferences.setMockInitialValues({});
  });

  tearDown(() => HttpOverrides.global = originalOverrides);

  Future<void> openInfo(
    WidgetTester tester,
    Map<String, dynamic> coin, {
    Future<dynamic> Function(String coinId)? infoLoader,
    Future<List<dynamic>> Function(String coinId, int days)? chartLoader,
    bool initiallyInWatchlist = false,
    Future<void> Function(String symbol)? onToggleWatchlist,
    ThemeData? theme,
  }) async {
    tester.view.physicalSize = const Size(400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: theme ?? ThemeData.light(),
        localizationsDelegates: const [S.delegate],
        supportedLocales: S.delegate.supportedLocales,
        home: DefaultAssetBundle(
          bundle: _MarketAssetBundle(),
          child: MarketCoinInfo(
            coin,
            loadCoinInfoForTesting: infoLoader,
            loadChartForTesting: chartLoader,
            initiallyInWatchlist: initiallyInWatchlist,
            onToggleWatchlist: onToggleWatchlist,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows supplied price, change, and fallback chart offline', (
    tester,
  ) async {
    await openInfo(tester, {
      'coin': '',
      'name': 'Sample asset',
      'price': 12.5,
      'price_change_per_24h': 3.25,
      'kline_default': [10.0, 11.0, 12.5],
    });

    expect(find.textContaining('Sample asset'), findsOneWidget);
    expect(find.textContaining('12.5'), findsWidgets);
    expect(find.textContaining('+3.25%'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.byType(FloatingActionButton), findsNothing);
  });

  testWidgets('period selector remains interactive when chart has no coin id', (
    tester,
  ) async {
    await openInfo(tester, {
      'coin': '',
      'name': 'No identifier',
      'price': 1,
      'price_change_per_24h': -2,
    });

    final period = find.text('7D');
    await tester.ensureVisible(period);
    await tester.tap(period);
    await tester.pump();

    expect(period, findsOneWidget);
    expect(find.textContaining('-2.00%'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('chart failure is visible and retry restores the chart', (
    tester,
  ) async {
    var shouldFail = true;
    Future<List<dynamic>> chartLoader(String coinId, int days) async {
      if (shouldFail) {
        shouldFail = false;
        throw StateError('chart offline');
      }
      return [
        <OhlcPoint>[const OhlcPoint(open: 1, high: 2, low: 0.5, close: 1.5)],
        <String, dynamic>{
          'volumes': <double>[10],
        },
      ];
    }

    await openInfo(
      tester,
      {
        'coin_gecko_id': 'chart-coin',
        'coin': 'chart',
        'name': 'Chart coin',
        'price': 1,
      },
      infoLoader: (coinId) async => {'market_data': <String, dynamic>{}},
      chartLoader: chartLoader,
    );

    expect(find.text(S.current.g_key_5), findsOneWidget);
    expect(find.textContaining('chart offline'), findsOneWidget);
    expect(find.text(S.current.g_key_retry), findsOneWidget);

    await tester.tap(find.text(S.current.g_key_retry));
    await tester.pumpAndSettle();

    expect(find.text(S.current.g_key_5), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('info failure degrades to snapshot metrics without error card', (
    tester,
  ) async {
    await openInfo(
      tester,
      {
        'coin_gecko_id': 'degraded-coin',
        'coin': 'deg',
        'name': 'Degraded coin',
        'price': 0.0002224,
        'volume_24h': 1.31,
        'total_supply': 100000000.0,
      },
      infoLoader: (coinId) async => null,
      chartLoader: (coinId, days) async => <dynamic>[
        <OhlcPoint>[const OhlcPoint(open: 1, high: 2, low: 0.5, close: 1.5)],
        <String, dynamic>{
          'volumes': <double>[10],
        },
      ],
    );

    expect(find.text(S.current.g_key_5), findsNothing);
    expect(find.text(S.current.g_key_retry), findsNothing);
    expect(find.text(S.current.g_key_m_3), findsOneWidget);
    expect(find.text(S.current.g_market_fdv), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('header watchlist action toggles the symbol', (tester) async {
    String? toggled;
    await openInfo(
      tester,
      {
        'coin_gecko_id': 'pengu',
        'coin': 'pengu',
        'name': 'Pinguiana',
        'price': 0.0002224,
      },
      onToggleWatchlist: (symbol) async {
        toggled = symbol;
      },
    );

    final watchlist = find.byTooltip(S.current.g_market_watchlist);
    expect(watchlist, findsOneWidget);
    await tester.tap(watchlist);
    await tester.pumpAndSettle();

    expect(toggled, 'pengu');
    expect(find.byIcon(Icons.star_rounded), findsOneWidget);
  });

  Future<void> expectHeaderIconsUseAccent(
    WidgetTester tester,
    ThemeData theme,
    Color expectedAccent,
  ) async {
    await openInfo(tester, {
      'coin': 'btc',
      'name': 'Bitcoin',
      'price': 83628.0,
    }, theme: theme);

    final tokens = AppColorTokens.of(
      tester.element(find.byType(MarketCoinInfo)),
    );
    final bell = tester.widget<Icon>(
      find.byIcon(Icons.notifications_none_rounded),
    );
    final star = tester.widget<Icon>(find.byIcon(Icons.star_outline_rounded));
    expect(tokens.brand, expectedAccent);
    expect(bell.color, tokens.brand);
    expect(star.color, tokens.brand);
  }

  testWidgets('header action icons follow the light theme accent color', (
    tester,
  ) async {
    await expectHeaderIconsUseAccent(
      tester,
      ThemeAdapter.buildLight(const Color(0xFF10B981)),
      const Color(0xFF10B981),
    );
  });

  testWidgets('header action icons follow the dark theme accent color', (
    tester,
  ) async {
    await expectHeaderIconsUseAccent(
      tester,
      ThemeAdapter.buildDark(const Color(0xFFF59E0B)),
      const Color(0xFFF59E0B),
    );
  });

  testWidgets('chart type toggle switches to line without errors', (
    tester,
  ) async {
    await openInfo(tester, {
      'coin': 'line',
      'name': 'Line coin',
      'price': 2,
      'kline_default': [1.0, 1.5, 2.0, 1.8],
    });

    final line = find.text('Line');
    await tester.ensureVisible(line);
    await tester.tap(line);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('unknown 24h change is not shown as +0.00%', (tester) async {
    await openInfo(tester, {'coin': '', 'name': 'From search'});

    expect(find.text('—'), findsWidgets);
    expect(find.textContaining('0.00%'), findsNothing);
  });

  testWidgets('moving the crosshair does not rebuild the candles', (
    tester,
  ) async {
    await openInfo(tester, {
      'coin': '',
      'name': 'Sample asset',
      'price': 12.5,
      'kline_default': [for (var i = 0; i < 80; i++) 10.0 + i % 7],
    });
    final chart = find.byType(CandlestickChart);
    await tester.ensureVisible(chart);
    final before = tester.widget(chart);

    final finger = await tester.startGesture(tester.getCenter(chart));
    for (var i = 0; i < 5; i++) {
      await finger.moveBy(const Offset(20, 0));
      await tester.pump();
    }
    expect(find.textContaining('H 1'), findsOneWidget);
    expect(identical(tester.widget(chart), before), isTrue);
    await finger.up();
    await tester.pump();
    expect(find.textContaining('H 1'), findsNothing);
  });

  testWidgets('cost card without a market price does not claim a total loss', (
    tester,
  ) async {
    Future<void> show(double? price) => tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [S.delegate],
        supportedLocales: S.delegate.supportedLocales,
        home: Scaffold(
          body: Builder(
            builder: (context) => buildPnlCard(
              context,
              trades: [
                PortfolioTrade(
                  coinId: 'x',
                  symbol: 'x',
                  name: 'X',
                  quantity: 2,
                  buyPriceUsd: 100,
                  buyTimeMs: 0,
                ),
              ],
              coin: {'price': price},
              onAddTrade: () {},
            ),
          ),
        ),
      ),
    );

    await show(null);
    await tester.pumpAndSettle();
    expect(find.textContaining('-100.00%'), findsNothing);
    expect(
      find.text('— ${S.current.g_wallet_prices_unavailable}'),
      findsOneWidget,
    );

    // The loss carries its sign, not only a color.
    await show(75);
    await tester.pump();
    expect(find.textContaining(r'-$50.00'), findsOneWidget);
  });
}
