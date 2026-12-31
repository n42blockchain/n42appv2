import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_form_widgets.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../../../helpers/widget_test_helpers.dart';

void main() {
  CoinModel makeCoin() => CoinModel()
    ..coin = {'unit': 'BTC', 'decimals': 8}
    ..address = 'bc1qsender000000000000000000000000000000000'
    ..balance = BigInt.from(100000000)
    ..coinPrice = 60000;

  Widget wrap(Widget child) => wrapForTest(child);

  testWidgets('shared amount field matches EVM Amount layout', (tester) async {
    final coin = makeCoin();
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    late StateSetter setHostState;
    await tester.pumpWidget(
      wrap(
        StatefulBuilder(
          builder: (_, setState) {
            setHostState = setState;
            return SendAmountField(
              coinModel: coin,
              controller: controller,
              focusNode: FocusNode(),
              nextFocusNode: FocusNode(),
              amountErrorMessage: '',
              onChanged: (_) {},
              onEditingComplete: () {},
              onMaxTap: () {},
            );
          },
        ),
      ),
    );
    await tester.pump();
    final context = tester.element(find.byType(SendAmountField));
    final field = tester.widget<TextField>(find.byType(TextField));

    expect(field.decoration!.hintText, '0.00');
    expect(field.decoration!.constraints?.minHeight, 64.0);
    expect(field.style?.fontSize, AppTypography.displayLg.fontSize);
    expect(field.textAlignVertical, TextAlignVertical.center);
    expect(
      find.text(
        S.of(context).g_ui_balance_value('${coin.balanceStringAll()} BTC'),
      ),
      findsOneWidget,
    );
    expect(
      find.text(
        'From ${SendAmountField.shortAddress(coin.address.toString())}',
      ),
      findsOneWidget,
    );
    expect(find.text(S.of(context).g_key_197), findsOneWidget);
    expect(find.byType(AppCard), findsNothing);
    expect(find.byType(Divider), findsNothing);

    // Max pill keeps a right inset from the field border.
    final maxLabel = tester.getRect(find.text(S.of(context).g_key_197));
    final input = tester.getRect(find.byType(TextField));
    expect(input.right - maxLabel.right, greaterThanOrEqualTo(24.0));

    controller.text = '0.5';
    setHostState(() {});
    await tester.pump();
    expect(find.text('≈ \$30000.00'), findsOneWidget);
  });

  testWidgets('shared amount field supports custom balance and locked state', (
    tester,
  ) async {
    final controller = TextEditingController(text: '0.25');
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      wrap(
        SendAmountField(
          coinModel: makeCoin(),
          controller: controller,
          focusNode: FocusNode(),
          nextFocusNode: FocusNode(),
          amountErrorMessage: '',
          balance: const Text('Available 0.24 BTC'),
          onChanged: (_) {},
          onEditingComplete: () {},
          onMaxTap: null,
          readOnly: true,
          locked: true,
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Available 0.24 BTC'), findsOneWidget);
    expect(find.byIcon(Icons.lock_outline_rounded), findsOneWidget);
    expect(tester.widget<TextField>(find.byType(TextField)).readOnly, isTrue);
  });
}
