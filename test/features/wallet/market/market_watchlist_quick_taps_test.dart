import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/features/wallet/pages/market/market_page.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

class _NoUserStore extends SPUtil {
  @override
  Future<Map<String, dynamic>?> getUserInfo() async => null;
}

/// Writes take a moment, as on a device.
class _SlowStore extends InMemorySharedPreferencesStore {
  _SlowStore() : super.empty();

  @override
  Future<bool> setValue(String valueType, String key, Object value) async {
    await Future<void>.delayed(const Duration(milliseconds: 20));
    return super.setValue(valueType, key, value);
  }
}

// In its own file: SecurePreferences keeps its init future for the whole
// isolate, so storage writes never finish in a second widget test.
void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    SharedPreferencesStorePlatform.instance = _SlowStore();
  });

  testWidgets('two quick watchlist taps keep both coins', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [spUtilProvider.overrideWithValue(_NoUserStore())],
        child: MaterialApp(
          localizationsDelegates: const [S.delegate],
          supportedLocales: S.delegate.supportedLocales,
          home: MarketPage.withTrendingLoader(
            trendingLoader: () async => const [
              {'id': 'bitcoin', 'symbol': 'btc', 'name': 'Bitcoin'},
              {'id': 'solana', 'symbol': 'sol', 'name': 'Solana'},
            ],
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    final stars = find.byTooltip(S.current.g_market_watchlist);
    // No frame in between: the first change is still being stored.
    await tester.tap(stars.at(0));
    await tester.tap(stars.at(1));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.byIcon(Icons.star_rounded), findsNWidgets(2));
    final prefs = await tester.runAsync(SharedPreferences.getInstance);
    expect(prefs!.getString('marketWatchlist'), '["btc","sol"]');
  });
}
