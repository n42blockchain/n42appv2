import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/pages/perps/perps_page.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../../helpers/widget_test_helpers.dart';

class _RejectingHttpClient implements HttpClient {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw const SocketException('Unexpected Hyperliquid network request');
}

class _FailFastHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) =>
      _RejectingHttpClient();
}

void main() {
  late HttpOverrides? previousOverrides;

  setUp(() {
    previousOverrides = HttpOverrides.current;
    HttpOverrides.global = _FailFastHttpOverrides();
  });

  tearDown(() => HttpOverrides.global = previousOverrides);

  testWidgets('offline load keeps all read-only tabs usable and refreshable', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapForTest(const PerpsPage(walletAddress: '0xsynthetic')),
    );
    await tester.pumpAndSettle();

    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.byType(SegmentedButton<int>), findsOneWidget);
    expect(find.text(S.current.g_ui_markets_count('0')), findsOneWidget);
    expect(find.textContaining('read-only'), findsNothing);
    expect(find.text(S.current.g_key_perps_read_only), findsOneWidget);

    final tokens = AppColorTokens.of(tester.element(find.byType(PerpsPage)));
    expect(
      tester.widget<Icon>(find.byIcon(Icons.refresh)).color,
      tokens.brand,
      reason: 'app-bar refresh icon must follow the theme accent',
    );

    await tester.tap(find.text(S.current.g_ui_positions_count('0')));
    await tester.pumpAndSettle();
    expect(find.text(S.current.g_ui_no_positions), findsOneWidget);

    await tester.tap(find.text(S.current.g_ui_orders_count('0')));
    await tester.pumpAndSettle();
    expect(find.text(S.current.g_ui_no_orders), findsOneWidget);

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();
    expect(find.text(S.current.g_ui_no_orders), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
