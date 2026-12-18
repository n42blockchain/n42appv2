import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_chain_send_fil.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';

import '../../../../helpers/widget_test_helpers.dart';

class _OfflineWalletProvider extends WalletActionProvider {
  @override
  Future<bool> getBalanceWithCoinModel(CoinModel coinModel) async => false;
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

  CoinModel makeCoin({BigInt? balance}) => CoinModel()
    ..coin = {
      'coinType': 'FIL',
      'blockchainType': 'Filecoin',
      'unit': 'FIL',
      'miniName': 'FIL',
      'decimals': 18,
      'isContract': false,
      'contract': '',
    }
    ..address = 'f1sender000000000000000000000000000000000000'
    ..balance = balance ?? BigInt.parse('10000000000000000000');

  Future<dynamic> mount(WidgetTester tester, {BigInt? balance}) async {
    await tester.pumpWidget(
      wrapForTest(
        WalletChainSendFil(makeCoin(balance: balance)),
        overrides: [
          wapBridgeProvider.overrideWith((ref) => _OfflineWalletProvider()),
        ],
      ),
    );
    await tester.pumpAndSettle();
    final state = tester.state(find.byType(WalletChainSendFil));
    expect(tester.takeException(), isNull);
    return state;
  }

  testWidgets('FIL inputs have no borders and are vertically centered', (
    tester,
  ) async {
    await mount(tester);
    final fields = tester
        .widgetList<TextField>(find.byType(TextField))
        .toList();
    expect(fields.length, 2, reason: 'To address + Amount');

    for (final field in fields) {
      final deco = field.decoration!;
      expect(field.style?.height, isNull, reason: 'no line-height multiplier');
      expect(field.textAlignVertical, TextAlignVertical.top);
      expect(deco.hintStyle?.height, isNull, reason: 'hintStyle height');
      expect(deco.isCollapsed, isNot(true), reason: 'not collapsed');
      expect(deco.isDense, isNot(true), reason: 'non-dense centers short text');
      expect(deco.contentPadding, EdgeInsets.zero);
      expect(deco.border, InputBorder.none);
      expect(deco.enabledBorder, InputBorder.none);
      expect(deco.focusedBorder, InputBorder.none);
      expect(deco.errorBorder, InputBorder.none);
      expect(deco.focusedErrorBorder, InputBorder.none);
      expect(deco.disabledBorder, InputBorder.none);
    }

    final toRect = tester.getRect(find.byType(TextField).at(0));
    final hintRect = tester.getRect(find.text('Wallet address'));
    final toCenter = (toRect.top + toRect.bottom) / 2;
    final hintCenter = (hintRect.top + hintRect.bottom) / 2;
    expect(
      (hintCenter - toCenter).abs(),
      lessThan(2.5),
      reason: 'To hint center=$hintCenter field center=$toCenter',
    );

    final amountRect = tester.getRect(find.byType(TextField).at(1));
    final editableRect = tester.getRect(find.byType(EditableText).at(1));
    final amountCenter = (amountRect.top + amountRect.bottom) / 2;
    final editableCenter = (editableRect.top + editableRect.bottom) / 2;
    expect(
      (editableCenter - amountCenter).abs(),
      lessThan(2.5),
      reason: 'Amount center=$editableCenter field center=$amountCenter',
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('FIL rejects positive amounts below one base unit', (
    tester,
  ) async {
    final state = await mount(tester);

    state.amountCheck(value: '0.0000000000000000001');

    expect(state.amountErrorMessage, isNotEmpty);
    expect(state.transferValue, BigInt.zero);
    expect(tester.takeException(), isNull);
  });

  testWidgets('FIL accepts the minimum unit and enforces fee boundary', (
    tester,
  ) async {
    final state = await mount(
      tester,
      balance: BigInt.parse('3000000000000000000'),
    );
    state.totalGasPrice = BigInt.parse('50000000000000000');

    state.amountCheck(value: '0.000000000000000001');
    expect(state.amountErrorMessage, isEmpty);
    expect(state.transferValue, BigInt.one);

    state.amountCheck(value: '2.95');
    expect(state.amountErrorMessage, isEmpty);
    expect(state.transferValue, BigInt.parse('2950000000000000000'));

    state.amountCheck(value: '2.950000000000000001');
    expect(state.amountErrorMessage, isNotEmpty);
    expect(tester.takeException(), isNull);
  });
}
