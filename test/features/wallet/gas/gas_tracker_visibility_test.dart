import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/pages/gas/gas_tracker_page.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

int _requests = 0;

class _CountingOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) => _CountingClient();
}

class _CountingClient implements HttpClient {
  @override
  void close({bool force = false}) {}

  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) async {
    _requests++;
    throw const SocketException('offline');
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  final navigator = GlobalKey<NavigatorState>();

  setUp(() {
    _requests = 0;
    HttpOverrides.global = _CountingOverrides();
    SharedPreferences.setMockInitialValues({});
  });
  tearDown(() => HttpOverrides.global = null);

  Future<void> open(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigator,
        localizationsDelegates: const [S.delegate],
        supportedLocales: S.delegate.supportedLocales,
        home: const GasTrackerPage(),
      ),
    );
    await tester.pumpAndSettle();
    expect(_requests, greaterThan(0));
  }

  Future<int> requestsDuring(WidgetTester tester, Duration time) async {
    final before = _requests;
    await tester.pump(time);
    await tester.pump();
    return _requests - before;
  }

  testWidgets('polls while visible, stops under another page', (tester) async {
    await open(tester);
    expect(
      await requestsDuring(tester, const Duration(seconds: 16)),
      greaterThan(0),
    );

    navigator.currentState!.push(
      MaterialPageRoute<void>(builder: (_) => const Scaffold()),
    );
    await tester.pumpAndSettle();
    expect(await requestsDuring(tester, const Duration(minutes: 2)), 0);

    navigator.currentState!.pop();
    await tester.pumpAndSettle();
    expect(
      await requestsDuring(tester, const Duration(seconds: 16)),
      greaterThan(0),
    );
  });

  testWidgets('stops in the background', (tester) async {
    await open(tester);
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    expect(await requestsDuring(tester, const Duration(minutes: 2)), 0);

    for (final state in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    expect(
      await requestsDuring(tester, const Duration(seconds: 16)),
      greaterThan(0),
    );
  });
}
