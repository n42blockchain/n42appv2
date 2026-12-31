import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/pages/aa/aa_batch_add_operation_sheet.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/batch_operation_item.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../../../helpers/widget_test_helpers.dart';

const _recipient = '0x1111111111111111111111111111111111111111';
const _token = '0x2222222222222222222222222222222222222222';

void main() {
  Future<S> mount(
    WidgetTester tester, {
    required ValueChanged<BatchOperation> onAdd,
    int? decimals = 6,
  }) async {
    tester.view.physicalSize = const Size(430, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      wrapForTest(
        Scaffold(
          body: AddOperationSheet(
            onAdd: onAdd,
            loadDecimals: (_) async => decimals,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    return S.of(tester.element(find.byType(AddOperationSheet)));
  }

  testWidgets('approve requires a valid token contract before adding', (
    tester,
  ) async {
    BatchOperation? added;
    final l10n = await mount(tester, onAdd: (operation) => added = operation);
    await tester.tap(find.text(l10n.g_key_aa_approve));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), _recipient);
    await tester.enterText(find.byType(TextField).at(2), '1');
    await tester.tap(find.text(l10n.g_key_159));
    await tester.pumpAndSettle();

    expect(added, isNull);
    expect(find.text('Token contract address is required'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('ERC-20 transfer cannot fall back to an ETH transfer', (
    tester,
  ) async {
    BatchOperation? added;
    final l10n = await mount(tester, onAdd: (operation) => added = operation);
    await tester.enterText(find.byType(TextField).first, _recipient);
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('USDT').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, '1.5');
    await tester.tap(find.text(l10n.g_key_159));
    await tester.pumpAndSettle();

    expect(added, isNull);
    expect(find.text('Token contract address is required'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('valid ERC-20 transfer retains token, contract, and amount', (
    tester,
  ) async {
    BatchOperation? added;
    final l10n = await mount(tester, onAdd: (operation) => added = operation);
    await tester.enterText(find.byType(TextField).first, _recipient);
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('USDT').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(1), _token);
    await tester.enterText(find.byType(TextField).last, '1.5');
    await tester.tap(find.text(l10n.g_key_159));
    await tester.pumpAndSettle();

    expect(added?.type, BatchOperationType.transfer);
    expect(added?.tokenSymbol, 'USDT');
    expect(added?.tokenAddress, _token);
    // USDT has 6 decimals here; 18 would send a trillion times too much.
    expect(added?.amount, BigInt.from(1500000));
    expect(added?.decimals, 6);
    expect(tester.takeException(), isNull);
  });

  for (final (name, decimals, amount) in [
    ('unreadable decimals', null, '1.5'),
    ('more fraction digits than the token has', 6, '1.1234567'),
  ]) {
    testWidgets('$name: the token transfer is refused', (tester) async {
      BatchOperation? added;
      final l10n = await mount(
        tester,
        onAdd: (operation) => added = operation,
        decimals: decimals,
      );
      await tester.enterText(find.byType(TextField).first, _recipient);
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('USDT').last);
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).at(1), _token);
      await tester.enterText(find.byType(TextField).last, amount);
      await tester.tap(find.text(l10n.g_key_159));
      await tester.pumpAndSettle();

      expect(added, isNull);
      expect(tester.takeException(), isNull);
    });
  }

  for (final (text, wei) in [
    ('0.0000001', '100000000000'),
    ('123456789.123456789123456789', '123456789123456789123456789'),
  ]) {
    testWidgets('native amount $text is converted exactly', (tester) async {
      BatchOperation? added;
      final l10n = await mount(tester, onAdd: (operation) => added = operation);
      await tester.enterText(find.byType(TextField).first, _recipient);
      await tester.enterText(find.byType(TextField).last, text);
      await tester.tap(find.text(l10n.g_key_159));
      await tester.pumpAndSettle();

      expect(added?.amount, BigInt.parse(wei));
      expect(tester.takeException(), isNull);
    });
  }
}
