import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/core/providers/service_providers.dart';
import 'package:n42_wallet/features/earn/pages/earn_page.dart';
import 'package:n42_wallet/features/home/home_page.dart';
import 'package:n42_wallet/features/mining/presentation/providers/mining_providers.dart';
import 'package:n42_wallet/features/mining_v2/pages/mining_today_v2.dart';
import 'package:n42_wallet/features/mining_v2/provider/mining_v2_provider.dart';
import 'package:n42_wallet/features/wallet/pages/market/market_page.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/wallet_connect/presentation/providers/wallet_connect_providers.dart';
import 'package:n42_wallet/features/wallet_connect/provider/wallet_connect_provider.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/main.dart' as app;
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Earn and Market mount on first visit and then stay mounted', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({'showTermsOfService': true});
    FlutterSecureStorage.setMockInitialValues({});
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('PonnamKarthik/fluttertoast'),
      (_) async => true,
    );
    globalMiningInstance = MiningV2Provider();
    final container = ProviderContainer(
      overrides: [
        walletServiceProvider.overrideWithValue(null),
        wapBridgeProvider.overrideWith(
          (ref) => WalletActionProvider()..buildwallet = true,
        ),
        wcpBridgeProvider.overrideWith((ref) => WalletConnectProvider()),
      ],
    );
    app.globalProviderContainer = container;
    addTearDown(container.dispose);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: ThemeAdapter.buildLight(ThemeAdapter.defaultAccent),
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const HomePage(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));

    Finder mounted(Type page) => find.byType(page, skipOffstage: false);
    expect(mounted(MiningTodayV2), findsOneWidget);
    expect(mounted(EarnPage), findsNothing);
    expect(mounted(MarketPage), findsNothing);

    container.read(homeTabIndexProvider.notifier).state = 3;
    await tester.pump(const Duration(milliseconds: 100));
    expect(mounted(MarketPage), findsOneWidget);
    expect(mounted(EarnPage), findsNothing);

    container.read(homeTabIndexProvider.notifier).state = 0;
    await tester.pump(const Duration(milliseconds: 100));
    expect(mounted(MarketPage), findsOneWidget, reason: 'state is kept');

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 30));
  });
}
