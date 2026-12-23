import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart' as l10n;
import 'package:n42_wallet/features/live/presentation/pages/live_app.dart';
import 'package:n42_wallet/features/live/presentation/pages/live_home_page.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('LiveApp inherits host theme and custom accent', (tester) async {
    const accent = Color(0xFF2E9E5B);
    const pageBg = Color(0xFFF5F6F8);
    final hostTheme = ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: pageBg,
      colorScheme: const ColorScheme.light(primary: accent),
    );
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          theme: hostTheme,
          home: LiveApp(hostTheme: hostTheme),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(LiveHomePage), findsOneWidget);
    final context = tester.element(find.byType(LiveHomePage));
    expect(Theme.of(context).colorScheme.primary, accent);
    expect(Theme.of(context).brightness, Brightness.light);
    expect(Theme.of(context).scaffoldBackgroundColor, pageBg);
  });

  testWidgets('LiveApp standalone entry stays dark', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(home: LiveApp(initialLocation: '/live')),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(LiveHomePage), findsOneWidget);
    final context = tester.element(find.byType(LiveHomePage));
    expect(Theme.of(context).brightness, Brightness.dark);
  });

  testWidgets('LiveHomePage uses V3 controls and host accent', (tester) async {
    const accent = Color(0xFF2E9E5B);
    final hostTheme = ThemeData(
      colorScheme: const ColorScheme.light(primary: accent),
    );
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: const [
            l10n.S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: l10n.S.delegate.supportedLocales,
          theme: hostTheme,
          home: const LiveHomePage(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(LiveHomePage));
    final c = AppColorTokens.of(context);

    expect(find.byType(AppBarWidget), findsOneWidget);
    expect(find.byType(AppTextField), findsOneWidget);
    expect(find.byType(AppEmptyState), findsOneWidget);
    // Enter + Refresh + empty-state Refresh
    expect(find.byType(AppButton), findsNWidgets(3));
    expect(tester.widget<Icon>(find.byIcon(Icons.videocam)).color, c.brand);
    expect(tester.widget<Icon>(find.byIcon(Icons.close)).color, c.textPrimary);
  });
}
