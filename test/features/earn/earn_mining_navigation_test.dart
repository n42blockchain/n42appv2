import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/features/earn/pages/earn_page.dart';
import 'package:n42_wallet/features/earn/pages/earn_page_logic.dart';
import 'package:n42_wallet/features/earn/pages/earn_page_sections.dart';
import 'package:n42_wallet/features/earn/pages/earn_page_widgets.dart';
import 'package:n42_wallet/features/earn/provider/earn_provider.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Minimal harness that renders only the "Earn More" feature cards so we can
/// assert the Mining card switches to the Home mining tab instead of pushing
/// a standalone (navigation-less) route.
class _SectionsHarness extends EarnPage {
  const _SectionsHarness();

  @override
  ConsumerState<EarnPage> createState() => _SectionsHarnessState();
}

class _SectionsHarnessState extends ConsumerState<EarnPage>
    with EarnPageLogicMixin, EarnPageWidgetsMixin, EarnPageSectionsMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: buildMainFeatures(context, const EarnState()),
      ),
    );
  }
}

class _RecordingObserver extends NavigatorObserver {
  int pushes = 0;

  @override
  void didPush(Route route, Route? previousRoute) {
    pushes++;
    super.didPush(route, previousRoute);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'Mining card switches to the mining tab without pushing a route',
    (tester) async {
      tester.view.physicalSize = const Size(800, 1200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      final observer = _RecordingObserver();
      final wallet = WalletActionProvider();
      final container = ProviderContainer(
        overrides: [wapBridgeProvider.overrideWith((ref) => wallet)],
      );
      addTearDown(container.dispose);

      // Home starts on the wallet tab (0).
      expect(container.read(homeTabIndexProvider), 0);

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: ScreenUtilInit(
            designSize: const Size(750, 1334),
            builder: (context, child) => MaterialApp(
              locale: const Locale('en'),
              navigatorObservers: [observer],
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
                S.delegate,
              ],
              supportedLocales: S.delegate.supportedLocales,
              home: const _SectionsHarness(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text(S.current.g_key_earn_mining), findsOneWidget);

      // MaterialApp pushes its initial home route; capture that baseline so we
      // only measure routes pushed by tapping the card.
      final pushesBeforeTap = observer.pushes;

      await tester.tap(find.text(S.current.g_key_earn_mining));
      await tester.pumpAndSettle();

      // The Mining tab index is 1 on both Android and iOS.
      expect(
        container.read(homeTabIndexProvider),
        EarnPageSectionsMixin.miningTabIndex,
        reason: 'Mining should be reached by switching the Home tab',
      );
      // No standalone MiningTodayV2 route should have been pushed.
      expect(
        observer.pushes,
        pushesBeforeTap,
        reason: 'No new route should be pushed',
      );
      expect(tester.takeException(), isNull);
    },
  );
}
