import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/home/chat_invite_sheet.dart';
import 'package:n42_wallet/features/home/home_draw_page.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> pumpDrawer(WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final wallet = WalletActionProvider();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [wapBridgeProvider.overrideWith((ref) => wallet)],
        child: Builder(
          builder: (context) => MaterialApp(
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              S.delegate,
            ],
            supportedLocales: S.delegate.supportedLocales,
            home: Scaffold(
              drawer: const Drawer(child: HomeDrawPage()),
              body: Builder(
                builder: (context) => TextButton(
                  onPressed: () => Scaffold.of(context).openDrawer(),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Finder findBootstrap(String typeName) => find.byWidgetPredicate(
    (widget) => widget.runtimeType.toString() == typeName,
  );

  testWidgets('avatar and name open the chat profile instead of messages', (
    tester,
  ) async {
    await pumpDrawer(tester);

    await tester.tap(find.byKey(const ValueKey<String>('drawer_chat_avatar')));
    await tester.pumpAndSettle();
    expect(findBootstrap('_N42ProfileBootstrapWidget'), findsOneWidget);
    expect(findBootstrap('_N42ChatBootstrapWidget'), findsNothing);
    expect(find.byType(Drawer), findsNothing);
  });

  testWidgets('Invite a friend opens the Chat ID / QR invite sheet', (
    tester,
  ) async {
    await pumpDrawer(tester);

    await tester.tap(find.byKey(const ValueKey<String>('drawer_chat_invite')));
    await tester.pumpAndSettle();

    expect(find.byType(ChatInviteSheet), findsOneWidget);
    expect(find.text(S.current.g_drawer_chat_id), findsOneWidget);
    expect(find.text(S.current.g_key_119), findsOneWidget);
    expect(find.text(S.current.g_share_v2_key_5), findsOneWidget);
    expect(findBootstrap('_N42ChatBootstrapWidget'), findsNothing);
    expect(find.byType(Drawer), findsNothing);
  });
}
