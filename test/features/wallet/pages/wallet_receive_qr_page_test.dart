import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_receive_qr.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../helpers/widget_test_helpers.dart';

const _address = 'bc1qar0srrr7xfkvy5l643lydnw9re59gtzzwf5mdq';

CoinModel _coin({String address = _address}) => CoinModel()
  ..address = address
  ..coin = {
    'coinType': 'BTC',
    'blockchainType': 'Bitcoin',
    'name': 'Bitcoin',
    'miniName': 'BTC',
    'mKey': 'BTC',
    'decimals': 8,
    'icon': '',
  };

void main() {
  Future<void> open(WidgetTester tester, CoinModel coin) async {
    tester.view.physicalSize = const Size(390, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      wrapForTest(
        WalletReceiveQr(coin, allowChainSelection: false),
        overrides: [
          wapBridgeProvider.overrideWith((ref) => WalletActionProvider()),
        ],
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('an amount that cannot be requested shows no scannable code', (
    tester,
  ) async {
    await open(tester, _coin());
    expect(find.byType(QrImageView), findsOneWidget);

    await tester.enterText(find.byType(TextField), '0');
    await tester.pumpAndSettle();
    expect(find.byType(QrImageView), findsNothing);
    expect(find.text(S.current.g_ui3_invalid_amount), findsOneWidget);

    await tester.enterText(find.byType(TextField), '0.5');
    await tester.pumpAndSettle();
    expect(find.byType(QrImageView), findsOneWidget);
    expect(find.textContaining('0.5 BTC'), findsOneWidget);
  });

  testWidgets('shows the whole address and copies it unchanged', (
    tester,
  ) async {
    final metrics = LocalAnalytics.instance..enabled = true;
    addTearDown(metrics.reset);
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String;
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await open(tester, _coin());
    expect(find.bySemanticsLabel(RegExp(_address)), findsOneWidget);
    await tester.tap(find.text(S.current.g_key_119));
    await tester.pump();
    expect(copied, _address);
    await tester.pumpAndSettle(const Duration(seconds: 2));
    metrics.pause();
    expect(metrics.snapshot.keys.map((k) => (k.$1.name, k.$2.name)), [
      ('receive', 'success'),
    ]);
    metrics.reset();
  });

  testWidgets('without an address: reason, retry and nothing to copy', (
    tester,
  ) async {
    final metrics = LocalAnalytics.instance..enabled = true;
    addTearDown(metrics.reset);
    await open(tester, _coin(address: ''));
    expect(find.byType(QrImageView), findsNothing);
    expect(find.text(S.current.g_key_retry), findsOneWidget);
    final copy = tester.widget<AppButton>(
      find.widgetWithText(AppButton, S.current.g_key_119),
    );
    expect(copy.onPressed, isNull);
    metrics.pause();
    expect(metrics.snapshot.keys.map((k) => (k.$1.name, k.$2.name)), [
      ('receive', 'failed'),
    ]);
    metrics.reset();
  });
}
