import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/pages/gas/gas_tracker_page.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _OfflineHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) => _OfflineHttpClient();
}

class _OfflineHttpClient implements HttpClient {
  @override
  void close({bool force = false}) {}

  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) async =>
      throw const SocketException('Network disabled in gas tracker tests');

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late HttpOverrides? originalOverrides;

  setUp(() {
    originalOverrides = HttpOverrides.current;
    HttpOverrides.global = _OfflineHttpOverrides();
    SharedPreferences.setMockInitialValues({});
  });

  tearDown(() {
    HttpOverrides.global = originalOverrides;
  });

  Future<void> openTracker(WidgetTester tester) async {
    tester.view.physicalSize = const Size(400, 900);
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
    // Initial RPC/API calls fail immediately through the offline override.
    await tester.pumpAndSettle();
  }

  testWidgets('renders network cards in unavailable state offline', (
    tester,
  ) async {
    await openTracker(tester);

    expect(find.text('Ethereum'), findsOneWidget);
    expect(find.text('BNB Chain'), findsOneWidget);
    expect(find.byType(RefreshIndicator), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });

  testWidgets('tracker body is safe-area aware', (tester) async {
    await openTracker(tester);
    final body = tester.widget<Scaffold>(find.byType(Scaffold)).body;
    expect(body, isA<SafeArea>());
  });

  testWidgets('alert overview and config sheets are safe-area aware', (
    tester,
  ) async {
    void expectSafeSheet(Finder content) {
      final route = ModalRoute.of(tester.element(content));
      expect(route, isA<ModalBottomSheetRoute<dynamic>>());
      expect((route as ModalBottomSheetRoute<dynamic>).useSafeArea, isTrue);
      expect(
        find.ancestor(
          of: content,
          matching: find.byWidgetPredicate(
            (widget) => widget is SafeArea && widget.bottom,
          ),
        ),
        findsWidgets,
        reason: 'sheet content must also avoid the home indicator',
      );
    }

    await openTracker(tester);

    await tester.tap(
      find.descendant(
        of: find.byWidgetPredicate((w) => w is AppBar),
        matching: find.byTooltip('Gas Alert'),
      ),
    );
    await tester.pumpAndSettle();
    expectSafeSheet(find.text('Ethereum').last);
    expect(
      find.byWidgetPredicate((w) => w.runtimeType.toString() == '_DragHandle'),
      findsNothing,
      reason: 'overview sheet must not render the theme drag handle',
    );

    await tester.tap(find.text('Ethereum').last);
    await tester.pumpAndSettle();
    expectSafeSheet(find.byType(TextField));
    expect(
      find.byWidgetPredicate((w) => w.runtimeType.toString() == '_DragHandle'),
      findsNothing,
      reason: 'config sheet must not render the theme drag handle',
    );
  });

  testWidgets('overview opens network alert editor and validates threshold', (
    tester,
  ) async {
    await openTracker(tester);

    // Each network card also has a 'Gas Alert' bell; open the app-bar one.
    await tester.tap(
      find.descendant(
        of: find.byWidgetPredicate((w) => w is AppBar),
        matching: find.byTooltip('Gas Alert'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Ethereum'), findsNWidgets(2));
    expect(find.text('BNB Chain'), findsNWidgets(2));

    await tester.tap(find.text('Ethereum').last);
    await tester.pumpAndSettle();
    expect(find.byType(TextField), findsOneWidget);

    const saveLabel = 'Save';
    await tester.tap(find.text(saveLabel));
    await tester.pumpAndSettle();
    expect(find.text('Enter a whole number greater than 0.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '24.5');
    await tester.tap(find.text('Alert when above'));
    await tester.tap(find.text(saveLabel));
    await tester.pumpAndSettle();

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('gasAlertSettings'), contains('ETH'));
    expect(prefs.getString('gasAlertSettings'), contains('24.5'));
  });

  testWidgets('threshold field gains focus when tapped', (tester) async {
    await openTracker(tester);

    await tester.tap(
      find.descendant(
        of: find.byWidgetPredicate((w) => w is AppBar),
        matching: find.byTooltip('Gas Alert'),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ethereum').last);
    await tester.pumpAndSettle();

    final field = find.byType(TextField);
    expect(field, findsOneWidget);

    // Tapping the input must focus it (so the soft keyboard/caret appears).
    // A widget layered on top that swallows taps breaks this.
    final editable = tester.widget<EditableText>(
      find.descendant(of: field, matching: find.byType(EditableText)),
    );
    await tester.tap(field);
    await tester.pump();
    expect(
      editable.focusNode.hasFocus,
      isTrue,
      reason: 'threshold input should receive focus on tap',
    );
  });

  testWidgets('app-bar alert button uses the theme brand color', (
    tester,
  ) async {
    await openTracker(tester);

    final bell = find.descendant(
      of: find.byWidgetPredicate((w) => w is AppBar),
      matching: find.byIcon(Icons.notifications_outlined),
    );
    final icon = tester.widget<Icon>(bell);
    final tokens = AppColorTokens.of(
      tester.element(find.byType(GasTrackerPage)),
    );
    expect(icon.color, tokens.brand);
  });
}
