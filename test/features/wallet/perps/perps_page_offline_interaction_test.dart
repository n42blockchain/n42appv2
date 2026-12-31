import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/pages/perps/hyperliquid_service.dart';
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
    // Unknown is a dash with a way to retry, never "0" or "no positions".
    expect(find.text(S.current.g_ui_markets_count('—')), findsOneWidget);
    expect(find.text(S.current.g_key_perps_read_only), findsOneWidget);
    expect(find.text(S.current.g_key_retry), findsOneWidget);

    final tokens = AppColorTokens.of(tester.element(find.byType(PerpsPage)));
    expect(
      tester.widget<Icon>(find.byIcon(Icons.refresh)).color,
      tokens.brand,
      reason: 'app-bar refresh icon must follow the theme accent',
    );

    await tester.tap(find.text(S.current.g_ui_positions_count('—')));
    await tester.pumpAndSettle();
    expect(find.text(S.current.g_ui_no_positions), findsNothing);
    expect(find.text(S.current.g_key_retry), findsOneWidget);

    await tester.tap(find.text(S.current.g_ui_orders_count('—')));
    await tester.pumpAndSettle();
    expect(find.text(S.current.g_ui_no_orders), findsNothing);

    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();
    expect(find.text(S.current.g_key_retry), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('without a wallet the account tabs say so', (tester) async {
    await tester.pumpWidget(wrapForTest(const PerpsPage(walletAddress: '')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(S.current.g_ui_positions_count('0')));
    await tester.pumpAndSettle();
    expect(find.text(S.current.g_key_stake_no_wallet), findsOneWidget);
  });

  test('prices keep the digits of low-priced coins and never read as zero', () {
    expect(formatPerpPrice(64210.5), r'$64210.50');
    expect(formatPerpPrice(1.2345), r'$1.2345');
    expect(formatPerpPrice(0.0012), r'$0.0012');
    expect(formatPerpPrice(0), '—');
  });
}
