import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/pages/ens/ens_home_page.dart';
import 'package:n42_wallet/shared/utils/in_app_browser.dart';

import '../../../helpers/widget_test_helpers.dart';

class _RejectingHttpClient implements HttpClient {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw const SocketException('Unexpected HTTP in ENS home test');
}

class _FailFastHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) =>
      _RejectingHttpClient();
}

void main() {
  const invalidAddress = 'not-an-evm-address';

  Future<void> pumpHome(WidgetTester tester) async {
    await tester.pumpWidget(
      wrapForTest(const EnsHomePage(walletAddress: invalidAddress)),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('body stays clear of the right display inset', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    const rightInset = 96.0;

    await tester.pumpWidget(
      wrapForTest(
        Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(padding: EdgeInsets.only(right: rightInset)),
            child: const EnsHomePage(walletAddress: invalidAddress),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final listRect = tester.getRect(find.byType(ListView).first);
    expect(
      listRect.right,
      lessThanOrEqualTo(390 - rightInset + 1),
      reason: 'ENS body must respect the same right inset as wallet home',
    );
  });

  testWidgets('shows empty state and disables ENS actions without wallet', (
    tester,
  ) async {
    await pumpHome(tester);

    expect(find.text('ENS'), findsOneWidget);

    final searchAction = tester.widget<GestureDetector>(
      find
          .ancestor(
            of: find.byIcon(Icons.search_rounded),
            matching: find.byType(GestureDetector),
          )
          .first,
    );
    searchAction.onTap!();
    await tester.pumpAndSettle();
    expect(find.byType(SnackBar), findsOneWidget);

    final messenger = ScaffoldMessenger.of(
      tester.element(find.byType(EnsHomePage)),
    );
    messenger.hideCurrentSnackBar();
    await tester.pumpAndSettle();
    final renewAction = tester.widget<GestureDetector>(
      find
          .ancestor(
            of: find.byIcon(Icons.autorenew_rounded),
            matching: find.byType(GestureDetector),
          )
          .first,
    );
    renewAction.onTap!();
    await tester.pumpAndSettle();
    expect(find.byType(SnackBar), findsOneWidget);
  });

  testWidgets('action and empty-state cards follow the AppCard spec', (
    tester,
  ) async {
    await pumpHome(tester);

    final cards = find.byType(AppCard);
    expect(cards, findsNWidgets(4));
    expect(find.byType(AppEmptyState), findsOneWidget);
    for (final element in cards.evaluate()) {
      final card = element.widget as AppCard;
      expect(card.bordered, isNull, reason: 'no feature-specific outline');
      expect(card.elevated, isTrue);
    }
  });

  testWidgets('opens the independent N42 registry in the wallet browser', (
    tester,
  ) async {
    InAppBrowser.registerPageBuilder((url) => Scaffold(body: Text(url)));
    addTearDown(InAppBrowser.reset);
    await pumpHome(tester);
    await tester.tap(find.text('.n42'));
    await tester.pumpAndSettle();
    expect(find.text('https://n42.world/names/'), findsOneWidget);
  });

  testWidgets('keeps Ethereum registration on the mainnet registrar', (
    tester,
  ) async {
    await pumpHome(tester);
    expect(find.text('Ethereum · .eth'), findsOneWidget);
    expect(find.text('app.ens.domains'), findsOneWidget);
    expect(find.text('Sepolia'), findsNothing);
    expect(find.text('N42'), findsNothing);
  });

  testWidgets(
    'empty-state and floating search actions stay on home and show guidance',
    (tester) async {
      await pumpHome(tester);

      await tester.drag(find.byType(ListView), const Offset(0, -1000));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.domain_rounded), findsOneWidget);
      await tester.tap(find.text('Search & Register'));
      await tester.pumpAndSettle();
      expect(find.text('Chain not supported'), findsWidgets);
      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.byType(EnsHomePage), findsOneWidget);

      final searchFab = tester.widget<FloatingActionButton>(
        find.byType(FloatingActionButton),
      );
      searchFab.onPressed!();
      await tester.pumpAndSettle();
      expect(find.text('Chain not supported'), findsWidgets);
      expect(find.byType(EnsHomePage), findsOneWidget);
    },
  );

  testWidgets('valid wallet shows owned-name error and lets the user retry', (
    tester,
  ) async {
    final previousOverrides = HttpOverrides.current;
    HttpOverrides.global = _FailFastHttpOverrides();
    try {
      await tester.pumpWidget(
        wrapForTest(
          const EnsHomePage(
            walletAddress: '0x0000000000000000000000000000000000000001',
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.drag(find.byType(ListView), const Offset(0, -1000));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.error_outline), findsOneWidget);
      final retry = find.descendant(
        of: find.byType(ListView),
        matching: find.byType(TextButton),
      );
      expect(retry, findsOneWidget);

      await tester.tap(retry);
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.error_outline), findsOneWidget);
      expect(tester.takeException(), isNull);
    } finally {
      HttpOverrides.global = previousOverrides;
    }
  });
}
