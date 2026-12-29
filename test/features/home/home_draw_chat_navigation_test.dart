import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_chat/l10n/app_localizations.dart' as chat_l10n;
import 'package:n42_wallet/features/home/chat_me_entry.dart';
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
              chat_l10n.S.delegate,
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

  test('chat-only session hides the duplicate bottom Chat button', () {
    expect(
      shouldShowDrawerAuthButton(isWalletLoggedIn: false, isChatLoggedIn: true),
      isFalse,
    );
    expect(
      shouldShowDrawerAuthButton(isWalletLoggedIn: true, isChatLoggedIn: true),
      isTrue,
    );
    expect(
      shouldShowDrawerAuthButton(
        isWalletLoggedIn: false,
        isChatLoggedIn: false,
      ),
      isTrue,
    );
  });

  testWidgets('avatar and name open chat home with a way back', (tester) async {
    await pumpDrawer(tester);

    await tester.tap(find.byKey(const ValueKey<String>('drawer_chat_avatar')));
    await tester.pumpAndSettle();
    expect(find.byType(ChatMeEntry), findsOneWidget);
    expect(findBootstrap('_N42ChatBootstrapWidget'), findsOneWidget);
    expect(findBootstrap('_N42ProfileBootstrapWidget'), findsNothing);
    expect(find.byType(Drawer), findsNothing);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(findBootstrap('_N42ChatBootstrapWidget'), findsNothing);
    expect(find.text('open'), findsOneWidget);

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey<String>('drawer_chat_name')));
    await tester.pumpAndSettle();
    expect(find.byType(ChatMeEntry), findsOneWidget);
    expect(findBootstrap('_N42ProfileBootstrapWidget'), findsNothing);
  });

  testWidgets('ChatMeEntry selects the Me tab once the chat shell is ready', (
    tester,
  ) async {
    var selected = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: ChatMeEntry(
          chatBuilder: (_) => Scaffold(
            body: const Text('chat shell'),
            bottomNavigationBar: InkWell(
              key: const ValueKey<String>('chat_tab_3'),
              onTap: () => selected++,
              child: const Text('Me'),
            ),
          ),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 100));
    expect(selected, 1);
    await tester.pump(const Duration(milliseconds: 300));
    expect(selected, 1, reason: 'Me tab should only be selected once');
  });

  testWidgets('ChatMeEntry waits for async chat shell before selecting Me', (
    tester,
  ) async {
    var selected = false;
    var ready = false;
    late StateSetter setReady;

    await tester.pumpWidget(
      MaterialApp(
        home: ChatMeEntry(
          chatBuilder: (_) => StatefulBuilder(
            builder: (context, setter) {
              setReady = setter;
              return Scaffold(
                body: Text(ready ? 'Me' : 'checking auth'),
                bottomNavigationBar: ready
                    ? InkWell(
                        key: const ValueKey<String>('chat_tab_3'),
                        onTap: () => selected = true,
                        child: const Text('Me'),
                      )
                    : null,
              );
            },
          ),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 160));
    expect(selected, isFalse);

    setReady(() => ready = true);
    await tester.pump(const Duration(milliseconds: 160));
    await tester.pump(const Duration(milliseconds: 160));
    expect(selected, isTrue);
  });

  testWidgets('ChatMeEntry opens the chat My QR Code page after Me tab', (
    tester,
  ) async {
    var meTabSelected = 0;
    var qrOpened = 0;
    var showMe = false;
    late StateSetter setShell;

    await tester.pumpWidget(
      MaterialApp(
        home: ChatMeEntry(
          openMyQrCode: true,
          chatBuilder: (_) => StatefulBuilder(
            builder: (context, setter) {
              setShell = setter;
              return Scaffold(
                body: showMe
                    ? InkWell(
                        onTap: () => qrOpened++,
                        child: const Icon(Icons.qr_code_2),
                      )
                    : const Text('messages'),
                bottomNavigationBar: InkWell(
                  key: const ValueKey<String>('chat_tab_3'),
                  onTap: () {
                    meTabSelected++;
                    setShell(() => showMe = true);
                  },
                  child: const Text('Me'),
                ),
              );
            },
          ),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 100));
    expect(meTabSelected, 1);
    await tester.pump(const Duration(milliseconds: 100));
    expect(qrOpened, 1);

    await tester.pump(const Duration(milliseconds: 300));
    expect(meTabSelected, 1, reason: 'Me tab should only be selected once');
    expect(qrOpened, 1, reason: 'My QR Code should only be opened once');
  });

  testWidgets('drawer My QR Code button opens the chat native QR entry', (
    tester,
  ) async {
    await pumpDrawer(tester);

    final invite = find.byKey(const ValueKey<String>('drawer_chat_invite'));
    final label =
        chat_l10n.S.of(tester.element(invite))?.commonMyQrCode ?? 'My QR Code';
    expect(
      find.descendant(of: invite, matching: find.text(label)),
      findsOneWidget,
    );
    expect(
      find.descendant(of: invite, matching: find.byIcon(Icons.qr_code_2)),
      findsOneWidget,
    );

    await tester.tap(invite);
    await tester.pumpAndSettle();

    expect(
      tester.widget<ChatMeEntry>(find.byType(ChatMeEntry)).openMyQrCode,
      isTrue,
    );
    expect(findBootstrap('_N42ChatBootstrapWidget'), findsOneWidget);
    expect(find.byType(Drawer), findsNothing);
  });
}
