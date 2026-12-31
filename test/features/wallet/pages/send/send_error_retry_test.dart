import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_form_widgets.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_chain_send.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../../../helpers/widget_test_helpers.dart';

class _CountingWalletProvider extends WalletActionProvider {
  int balanceCalls = 0;

  @override
  Future<bool> getBalanceWithCoinModel(CoinModel coinModel) async {
    balanceCalls++;
    return true;
  }
}

void main() {
  const toast = MethodChannel('PonnamKarthik/fluttertoast');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(toast, (_) async => true);
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(toast, null);
  });

  Future<void> mountBanner(
    WidgetTester tester, {
    required String message,
    VoidCallback? onRetry,
  }) async {
    await tester.pumpWidget(
      wrapForTest(
        Scaffold(
          body: SendErrorWidget(message: message, onRetry: onRetry),
        ),
      ),
    );
  }

  testWidgets('send error banner hides when message is empty', (tester) async {
    await mountBanner(tester, message: '', onRetry: () {});
    expect(find.byType(SendErrorWidget), findsOneWidget);
    expect(find.text(S.current.g_key_retry), findsNothing);
  });

  testWidgets('send error banner shows Retry only when callback is provided', (
    tester,
  ) async {
    var taps = 0;
    await mountBanner(
      tester,
      message: 'Failed to get data',
      onRetry: () => taps++,
    );
    expect(find.text('Failed to get data'), findsOneWidget);
    expect(find.byTooltip(S.current.g_key_retry), findsOneWidget);

    await tester.tap(find.byTooltip(S.current.g_key_retry));
    await tester.pump();
    expect(taps, 1);
  });

  testWidgets('send error banner renders without Retry when callback is null', (
    tester,
  ) async {
    await mountBanner(tester, message: 'Failed to get data');
    expect(find.text('Failed to get data'), findsOneWidget);
    expect(find.byTooltip(S.current.g_key_retry), findsNothing);
  });

  testWidgets('EVM transfer page exposes retry on load error', (tester) async {
    final coin = CoinModel()
      ..coin = {
        'coinType': 'ETH',
        'blockchainType': 'Ethereum',
        'unit': 'ETH',
        'miniName': 'ETH',
        'decimals': 18,
        'isContract': false,
        'contract': '',
      }
      ..address = '0x1111111111111111111111111111111111111111'
      ..balance = BigInt.parse('1000000000000000000');
    final provider = _CountingWalletProvider();
    await tester.pumpWidget(
      wrapForTest(
        WalletChainSend(coin),
        overrides: [wapBridgeProvider.overrideWith((ref) => provider)],
      ),
    );
    await tester.pumpAndSettle();
    final dynamic state = tester.state(find.byType(WalletChainSend));
    state.load = Load.finish;
    state.errorMessage = 'Failed to get data';
    await tester.pump();
    final before = provider.balanceCalls;

    expect(find.byTooltip(S.current.g_key_retry), findsOneWidget);
    await tester.ensureVisible(find.byTooltip(S.current.g_key_retry));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip(S.current.g_key_retry));
    await tester.pump();
    expect(provider.balanceCalls, greaterThan(before));
    await tester.pump(const Duration(minutes: 3));
    await tester.pumpAndSettle();
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
