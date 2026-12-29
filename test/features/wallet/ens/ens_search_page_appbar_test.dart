import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/app_color_tokens.dart';
import 'package:n42_wallet/features/wallet/pages/ens/ens_search_page.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';

class _FailFastHttpClient implements HttpClient {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw const SocketException('Unexpected HTTP in ENS app bar test');
}

class _FailFastHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) =>
      _FailFastHttpClient();
}

void main() {
  setUp(() => HttpOverrides.global = _FailFastHttpOverrides());
  tearDown(() => HttpOverrides.global = null);

  testWidgets('ENS Search app bar action icon follows the theme accent', (
    tester,
  ) async {
    for (final accent in [
      ThemeAdapter.defaultAccent,
      const Color(0xFF3EB575),
    ]) {
      for (final dark in [false, true]) {
        await tester.pumpWidget(
          MaterialApp(
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              S.delegate,
            ],
            supportedLocales: S.delegate.supportedLocales,
            themeMode: dark ? ThemeMode.dark : ThemeMode.light,
            theme: ThemeAdapter.buildLight(accent),
            darkTheme: ThemeAdapter.buildDark(accent),
            home: const EnsSearchPage(
              walletAddress: '0x0000000000000000000000000000000000000001',
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 100));

        final iconFinder = find.byIcon(Icons.open_in_new);
        expect(iconFinder, findsOneWidget);
        final icon = tester.widget<Icon>(iconFinder);
        final tokens = AppColorTokens.of(tester.element(iconFinder));
        expect(icon.color, tokens.brand, reason: 'accent=$accent dark=$dark');

        await tester.pumpWidget(const SizedBox.shrink());
      }
    }
  });
}
