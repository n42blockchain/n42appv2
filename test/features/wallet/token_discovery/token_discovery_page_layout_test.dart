import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage_platform_interface/flutter_secure_storage_platform_interface.dart';
import 'package:flutter_secure_storage/test/test_flutter_secure_storage_platform.dart';
import 'package:n42_wallet/core/design_system/widgets/app_card.dart';
import 'package:n42_wallet/features/wallet/pages/token_discovery/token_discovery_page.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/wallet/token_discovery/discovered_token.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/main.dart' as app;
import 'package:shared_preferences/shared_preferences.dart';

class _WalletStoragePlatform extends TestFlutterSecureStoragePlatform {
  _WalletStoragePlatform(super.data);
}

class _WalletStore extends WalletActionProvider {
  _WalletStore() : super(stablecoinPriceRequest: (_) async => null);

  @override
  Map<String, dynamic> get walletMap => {};
}

Widget _app(Widget child, _WalletStore store) => ProviderScope(
  overrides: [wapBridgeProvider.overrideWith((ref) => store)],
  child: MaterialApp(
    theme: ThemeData.light(),
    localizationsDelegates: const [S.delegate],
    supportedLocales: S.delegate.supportedLocales,
    home: child,
  ),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ProviderContainer providerContainer;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStoragePlatform.instance = _WalletStoragePlatform({});
    providerContainer = ProviderContainer();
    app.globalProviderContainer = providerContainer;
  });

  tearDown(() => providerContainer.dispose());

  testWidgets(
    'long balances and batch bar fit narrow screens without overflow',
    (tester) async {
      for (final width in [390.0, 320.0]) {
        tester.view.physicalSize = Size(width, 844);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        final store = _WalletStore();
        await tester.pumpWidget(
          _app(
            TokenDiscoveryPage(
              tokens: [
                DiscoveredToken(
                  coinType: 'ETH',
                  blockchainType: 'Ethereum',
                  contractAddress: '0xShib',
                  symbol: 'SHIB',
                  name: 'SHIBA INU',
                  decimals: 18,
                  rawBalance: BigInt.parse('154629714510000000000000'),
                ),
                DiscoveredToken(
                  coinType: 'ETH',
                  blockchainType: 'Ethereum',
                  contractAddress: '0xAave',
                  symbol: 'AAVE',
                  name: 'Aave Token',
                  decimals: 18,
                  rawBalance: BigInt.parse('111856000000000000'),
                ),
              ],
            ),
            store,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(AppCard), findsNWidgets(2));
        for (final (symbol, balance) in [
          ('SHIB', '154629.71451'),
          ('AAVE', '0.111856'),
        ]) {
          final label = find.text(balance);
          expect(label, findsOneWidget);
          final bounds = tester.getRect(label);
          final card = tester.getRect(
            find.ancestor(of: label, matching: find.byType(AppCard)),
          );
          expect(card.intersect(bounds), bounds);
          expect(bounds.overlaps(tester.getRect(find.text(symbol))), isFalse);
          expect(
            tester.renderObject<RenderParagraph>(label).didExceedMaxLines,
            isFalse,
          );
        }
        expect(find.text('Deselect all'), findsOneWidget);
        expect(
          tester.widget<Text>(find.text('Deselect all')).overflow,
          isNot(TextOverflow.ellipsis),
        );
        expect(tester.takeException(), isNull);

        await tester.pumpWidget(const SizedBox.shrink());
      }
    },
  );
}
