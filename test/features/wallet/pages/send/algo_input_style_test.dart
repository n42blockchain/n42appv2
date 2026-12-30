import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/app_color_tokens.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_chain_send_algo.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';

import '../../../../helpers/widget_test_helpers.dart';

class _OfflineWalletProvider extends WalletActionProvider {
  @override
  Future<bool> getBalanceWithCoinModel(CoinModel coinModel) async => false;
}

class _RejectingHttpClient implements HttpClient {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw const SocketException('blocked by test');
}

class _FailFastHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) =>
      _RejectingHttpClient();
}

void main() {
  const trustdart = MethodChannel('trustdart');
  const toast = MethodChannel('PonnamKarthik/fluttertoast');

  setUp(() {
    HttpOverrides.global = _FailFastHttpOverrides();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      ..setMockMethodCallHandler(trustdart, (call) async {
        final address = (call.arguments as Map)['address'] as String;
        return address == 'VALID' || address == 'SENDER';
      })
      ..setMockMethodCallHandler(toast, (_) async => true);
  });
  tearDown(() {
    HttpOverrides.global = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      ..setMockMethodCallHandler(trustdart, null)
      ..setMockMethodCallHandler(toast, null);
  });

  CoinModel makeCoin({BigInt? balance}) => CoinModel()
    ..coin = {
      'coinType': 'ALGO',
      'blockchainType': 'Algorand',
      'unit': 'ALGO',
      'miniName': 'ALGO',
      'decimals': 6,
      'isContract': false,
      'contract': 'asset-id',
      'contractTest': 'test-asset-id',
    }
    ..address = 'SENDER'
    ..balance = balance ?? BigInt.from(10000000)
    ..other = AlgoModel.fromMinBalance(BigInt.from(100000));

  Future<List<TextField>> mountFields(
    WidgetTester tester, {
    BigInt? balance,
  }) async {
    await tester.pumpWidget(
      wrapForTest(
        WalletChainSendAlgo(makeCoin(balance: balance)),
        overrides: [
          wapBridgeProvider.overrideWith((ref) => _OfflineWalletProvider()),
        ],
      ),
    );
    final dynamic state = tester.state(find.byType(WalletChainSendAlgo));
    await tester.pump();
    await tester.pumpAndSettle();
    // Drain the page's 7-second countdown timer before disposal.
    await tester.pump(const Duration(seconds: 8));
    state.load = Load.finish;
    await tester.pump();
    return tester.widgetList<TextField>(find.byType(TextField)).toList();
  }

  testWidgets('ALGO address and amount fields follow standard input style', (
    tester,
  ) async {
    final fields = await mountFields(tester);
    expect(fields.length, 2, reason: 'To address + Amount');
    final c = AppColorTokens.of(
      tester.element(find.byType(WalletChainSendAlgo)),
    );

    for (final field in fields) {
      final deco = field.decoration!;
      expect((deco.border! as OutlineInputBorder).borderSide.color, c.border);
      expect(
        (deco.enabledBorder! as OutlineInputBorder).borderSide.color,
        c.border,
      );
      expect(
        (deco.focusedBorder! as OutlineInputBorder).borderSide.color,
        c.brand,
      );
      expect(
        (deco.errorBorder! as OutlineInputBorder).borderSide.color,
        c.danger,
      );
      expect(
        (deco.focusedErrorBorder! as OutlineInputBorder).borderSide.color,
        c.danger,
      );
      expect(deco.hintStyle?.color, c.textTertiary);
    }

    final fieldRect = tester.getRect(find.byType(TextField).first);
    final hintRect = tester.getRect(find.text('Wallet address'));
    final fieldCenter = (fieldRect.top + fieldRect.bottom) / 2;
    final hintCenter = (hintRect.top + hintRect.bottom) / 2;
    expect(
      (hintCenter - fieldCenter).abs(),
      lessThan(2.5),
      reason: 'hint center=$hintCenter field center=$fieldCenter',
    );
  });

  testWidgets('ALGO hides reserve rows when balance is zero', (tester) async {
    await mountFields(tester, balance: BigInt.zero);

    expect(find.textContaining('Balance: 0 ALGO'), findsOneWidget);
    expect(find.textContaining('Minimum balance:'), findsNothing);
    expect(find.textContaining('Available Balance:'), findsNothing);
  });

  testWidgets('ALGO shows all balance rows for a funded account', (
    tester,
  ) async {
    await mountFields(tester);

    expect(find.textContaining('Balance: 10'), findsOneWidget);
    expect(find.textContaining('Minimum balance: 0.1 ALGO'), findsOneWidget);
    expect(find.textContaining('Available Balance: 9.9 ALGO'), findsOneWidget);
  });
}
