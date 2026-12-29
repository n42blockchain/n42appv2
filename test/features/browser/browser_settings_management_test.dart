import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/browser/api/browser_api.dart';
import 'package:n42_wallet/features/browser/data/browser_data_cleaner.dart';
import 'package:n42_wallet/features/browser/pages/browser_setting.dart';
import 'package:n42_wallet/features/browser/pages/connected_dapps_page.dart';
import 'package:n42_wallet/features/browser/presentation/providers/browser_providers.dart';
import 'package:n42_wallet/features/browser/provider/browser_provider.dart';
import 'package:n42_wallet/features/wallet_connect/presentation/providers/wallet_connect_providers.dart';
import 'package:n42_wallet/features/wallet_connect/provider/wallet_connect_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../helpers/widget_test_helpers.dart';

class _FakeController extends Fake implements WebViewController {
  int cacheClears = 0;
  int storageClears = 0;

  @override
  Future<void> clearCache() async => cacheClears++;

  @override
  Future<void> clearLocalStorage() async => storageClears++;
}

class _FakeBrowserApi extends Fake implements BrowserApi {
  int historyClears = 0;
  int searchClears = 0;
  int bookmarkClears = 0;

  @override
  Future<int> clearBrowserHistory() async => historyClears++;

  @override
  Future<int> deleteBrowserSearchHistory() async => searchClears++;

  @override
  Future<int> clearBrowserCollection() async => bookmarkClears++;
}

class _Browser extends BrowserProvider {
  _Browser({Map<String, Set<String>>? connections}) {
    if (connections != null) {
      connectedDAppsOverride = connections;
    }
  }

  Map<String, Set<String>>? connectedDAppsOverride;

  @override
  Map<String, Set<String>> get connectedDApps =>
      connectedDAppsOverride ?? super.connectedDApps;

  @override
  Future<void> revokeDAppConnection(String origin) async {
    connectedDAppsOverride = {...connectedDApps}..remove(origin);
    notifyListeners();
  }

  @override
  Future<void> revokeAllDAppConnections() async {
    connectedDAppsOverride = {};
    notifyListeners();
  }
}

class _WalletConnect extends WalletConnectProvider {
  @override
  Future<void> connectInit() async {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const toast = MethodChannel('PonnamKarthik/fluttertoast');
  late _FakeController controller;
  late _FakeBrowserApi api;
  late BrowserDataCleaner cleaner;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    controller = _FakeController();
    api = _FakeBrowserApi();
    cleaner = BrowserDataCleaner(
      browserApi: api,
      controllerFactory: () => controller,
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(toast, (_) async => true);
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(toast, null);
  });

  Widget buildSettings({_Browser? browser}) {
    return wrapForTest(
      BrowserSetting(dataCleaner: cleaner),
      overrides: [
        browserNotifierProvider.overrideWith((ref) => browser ?? _Browser()),
        wcpBridgeProvider.overrideWith((ref) => _WalletConnect()),
      ],
    );
  }

  Future<void> setView(WidgetTester tester, double width) async {
    tester.view.physicalSize = Size(width, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  // Fluttertoast schedules a 7s dismissal timer in Dart.
  Future<void> flushToast(WidgetTester tester) async {
    await tester.pump(const Duration(seconds: 8));
    await tester.pumpAndSettle();
  }

  testWidgets('main settings entry can clear cache without a live tab', (
    tester,
  ) async {
    await setView(tester, 390);
    await tester.pumpWidget(buildSettings());
    await tester.pumpAndSettle();

    expect(find.text('Clear Browser Cache'), findsOneWidget);
    await tester.tap(find.text('Clear Browser Cache'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Clear cached site data for the browser?'),
      findsOneWidget,
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Confirm'));
    await tester.pumpAndSettle();

    expect(controller.cacheClears, 1);
    expect(controller.storageClears, 1);
    await flushToast(tester);
    expect(tester.takeException(), isNull);
  });

  testWidgets('clear browsing data clears only selected categories', (
    tester,
  ) async {
    await setView(tester, 390);
    await tester.pumpWidget(buildSettings());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Clear browsing data'));
    await tester.pumpAndSettle();
    expect(find.byType(CheckboxListTile), findsNWidgets(5));

    await tester.tap(
      find.byKey(const ValueKey<String>('browser_data_cookies')),
    );
    await tester.tap(
      find.byKey(const ValueKey<String>('browser_data_bookmarks')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Confirm'));
    await tester.pumpAndSettle();

    expect(controller.cacheClears, 1);
    expect(controller.storageClears, 0);
    expect(api.historyClears, 1);
    expect(api.searchClears, 1);
    expect(api.bookmarkClears, 0);
    await flushToast(tester);
    expect(tester.takeException(), isNull);
  });

  testWidgets('auto-connect toggle is persisted and applied to provider', (
    tester,
  ) async {
    await setView(tester, 390);
    final browser = _Browser();
    await tester.pumpWidget(buildSettings(browser: browser));
    await tester.pumpAndSettle();

    expect(browser.autoConnectEnabled, isFalse);
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    expect(browser.autoConnectEnabled, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('connected DApps page revokes an origin after confirmation', (
    tester,
  ) async {
    await setView(tester, 390);
    final browser = _Browser(
      connections: {
        'https://app.uniswap.org': {
          '0x1111111111111111111111111111111111111111',
        },
      },
    );
    await tester.pumpWidget(buildSettings(browser: browser));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Connected DApps').first);
    await tester.pumpAndSettle();
    expect(find.byType(ConnectedDAppsPage), findsOneWidget);
    expect(find.text('https://app.uniswap.org'), findsOneWidget);

    await tester.tap(find.widgetWithText(TextButton, 'Revoke'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Confirm'));
    await tester.pumpAndSettle();

    expect(find.text('https://app.uniswap.org'), findsNothing);
    expect(browser.connectedDApps, isEmpty);
    await flushToast(tester);
    expect(tester.takeException(), isNull);
  });
}
