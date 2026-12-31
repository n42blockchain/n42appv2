import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/pages/gas/gas_tracker_page.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _OfflineOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) => _OfflineClient();
}

class _OfflineClient implements HttpClient {
  @override
  void close({bool force = false}) {}

  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) async =>
      throw const SocketException('Network disabled in gas card tests');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late HttpOverrides? originalOverrides;

  setUp(() {
    originalOverrides = HttpOverrides.current;
    HttpOverrides.global = _OfflineOverrides();
    SharedPreferences.setMockInitialValues({});
  });

  tearDown(() {
    HttpOverrides.global = originalOverrides;
  });

  Future<void> pumpTracker(WidgetTester tester) async {
    // The 360pt design grid doubles the 44pt hit areas; keep all six network
    // cards inside the lazily built ListView.
    tester.view.physicalSize = const Size(400, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.light(),
        localizationsDelegates: const [S.delegate],
        supportedLocales: S.delegate.supportedLocales,
        home: const GasTrackerPage(),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('failed initial loads settle into unavailable cards', (
    tester,
  ) async {
    await pumpTracker(tester);

    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('Ethereum'), findsOneWidget);
    expect(find.text('BNB Chain'), findsOneWidget);
    // One state per card: no loading marker next to "Unavailable".
    expect(find.text('...'), findsNothing);
    expect(find.text('—'), findsNWidgets(6));
    expect(find.text(S.current.g_key_ens_unavailable), findsNWidgets(6));
  });

  testWidgets('pull to refresh returns to the same safe unavailable state', (
    tester,
  ) async {
    await pumpTracker(tester);

    await tester.drag(find.byType(ListView), const Offset(0, 500));
    await tester.pumpAndSettle();

    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.text('Ethereum'), findsOneWidget);
    expect(find.text('BNB Chain'), findsOneWidget);
    // One state per card: no loading marker next to "Unavailable".
    expect(find.text('...'), findsNothing);
    expect(find.text('—'), findsNWidgets(6));
    expect(find.text(S.current.g_key_ens_unavailable), findsNWidgets(6));
  });
}
