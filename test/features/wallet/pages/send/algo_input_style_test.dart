import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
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

  testWidgets('ALGO To address field is vertically centered with no borders', (
    tester,
  ) async {
    final fields = await mountFields(tester);
    expect(fields.length, 2, reason: 'To address + Amount');
    final to = fields.first;

    // Text style must not carry a `height` (line-height) multiplier, which
    // pushes the hint baseline upward inside a single-line field.
    expect(to.style?.height, isNull, reason: 'To field style height');
    // Non-outline decorator adds its own interactiveAdjustment; top keeps it
    // from double-counting and pushing text downward.
    expect(to.textAlignVertical, TextAlignVertical.top);

    final deco = to.decoration!;
    final hint = deco.hintStyle;
    expect(hint, isNotNull, reason: 'explicit hintStyle needed for centering');
    expect(hint!.height, isNull, reason: 'hintStyle height');
    // A collapsed decorator shrinks to the text line height and paints the
    // hint at the top of that small box, making it look above the row icons.
    expect(
      deco.isCollapsed,
      isNot(true),
      reason: 'To field must not be collapsed',
    );
    expect(
      deco.isDense,
      isNot(true),
      reason: 'non-dense decorator centers text',
    );

    // Every border state must be removed (regression for the visible frame).
    expect(deco.border, InputBorder.none);
    expect(deco.enabledBorder, InputBorder.none);
    expect(deco.focusedBorder, InputBorder.none);
    expect(deco.errorBorder, InputBorder.none);
    expect(deco.focusedErrorBorder, InputBorder.none);
    expect(deco.disabledBorder, InputBorder.none);

    // Geometry regression: the hint must be centered in the field box,
    // not painted at the top of a shrunken collapsed decorator.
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

  testWidgets('ALGO Amount field keeps all borders removed', (tester) async {
    final fields = await mountFields(tester);
    final amount = fields.last;
    final deco = amount.decoration!;
    expect(deco.border, InputBorder.none);
    expect(deco.enabledBorder, InputBorder.none);
    expect(deco.focusedBorder, InputBorder.none);
    expect(deco.errorBorder, InputBorder.none);
    expect(deco.focusedErrorBorder, InputBorder.none);
    expect(deco.disabledBorder, InputBorder.none);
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
