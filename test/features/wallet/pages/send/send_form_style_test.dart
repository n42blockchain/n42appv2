import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/app_color_tokens.dart';
import 'package:n42_wallet/core/design_system/app_spacing.dart';
import 'package:n42_wallet/core/design_system/app_typography.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_chain_send.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../../../helpers/widget_test_helpers.dart';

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

  CoinModel makeCoin() => CoinModel()
    ..coin = {
      'coinType': '',
      'blockchainType': 'Ethereum',
      'unit': 'ETH',
      'miniName': 'ETH',
      'decimals': 18,
      'isContract': false,
      'contract': '',
    }
    ..address = '0x1111111111111111111111111111111111111111'
    ..balance = BigInt.parse('1000000000000000000');

  Future<dynamic> mount(WidgetTester tester) async {
    await tester.pumpWidget(wrapForTest(WalletChainSend(makeCoin())));
    await tester.pumpAndSettle();
    final dynamic state = tester.state(find.byType(WalletChainSend));
    state.load = Load.finish;
    await tester.pump(const Duration(seconds: 8));
    return state;
  }

  testWidgets('send form uses standard outlined fields for all three inputs', (
    tester,
  ) async {
    await mount(tester);
    final context = tester.element(find.byType(WalletChainSend));
    final c = AppColorTokens.of(context);
    final fields = tester
        .widgetList<TextField>(find.byType(TextField))
        .toList();
    expect(fields.length, 3, reason: 'To + Amount + Note');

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

    // To / Amount / Note keep their semantic line counts and heights.
    expect(fields[0].maxLines, 3);
    expect(fields[0].decoration!.constraints?.minHeight, 96.0);
    expect(fields[1].maxLines ?? 1, 1);
    expect(fields[1].style?.fontSize, AppTypography.displayLg.fontSize);
    expect(fields[1].textAlignVertical, TextAlignVertical.center);
    expect(fields[2].maxLines, 2);
    expect(fields[2].decoration!.constraints?.minHeight, 56.0);

    // Shared brand-colored inline actions.
    final addressBook = tester.widget<Icon>(
      find.byIcon(Icons.person_add_alt_1_rounded),
    );
    expect(addressBook.color, c.brand);
    expect(addressBook.size, AppSpacing.space12);
    expect(find.text(S.of(context).g_key_197), findsOneWidget);

    final amountField = tester.getRect(find.byType(TextField).at(1));
    final maxLabel = tester.getRect(find.text(S.of(context).g_key_197));
    expect(amountField.right - maxLabel.right, greaterThanOrEqualTo(24.0));
  });

  testWidgets(
    'amount uses one aligned field with balance, usd value and compact sender',
    (tester) async {
      final coin = makeCoin()..coinPrice = 2000;
      await tester.pumpWidget(wrapForTest(WalletChainSend(coin)));
      await tester.pumpAndSettle();
      final dynamic state = tester.state(find.byType(WalletChainSend));
      state.load = Load.finish;
      await tester.pump(const Duration(seconds: 8));
      final context = tester.element(find.byType(WalletChainSend));

      final fields = tester
          .widgetList<TextField>(find.byType(TextField))
          .toList();
      expect(fields[1].decoration!.hintText, '0.00');
      expect(fields[1].decoration!.constraints?.minHeight, 64.0);
      expect(state.valueTextEditingController.text, isEmpty);

      expect(
        find.text(
          S.of(context).g_ui_balance_value('${coin.balanceStringAll()} ETH'),
        ),
        findsOneWidget,
      );
      expect(find.text('From 0x1111…1111'), findsOneWidget);
      expect(find.byType(SelectableText), findsNothing);

      state.valueTextEditingController.text = '0.5';
      state.setState(() {});
      await tester.pump();
      expect(find.text('≈ \$1000.00'), findsOneWidget);
    },
  );

  testWidgets('send form shows danger border and message on validation error', (
    tester,
  ) async {
    final state = await mount(tester);
    final context = tester.element(find.byType(WalletChainSend));
    final c = AppColorTokens.of(context);

    state.setState(() => state.toErrorMessage = 'invalid address');
    await tester.pump();

    expect(find.text('invalid address'), findsOneWidget);
    final to = tester.widgetList<TextField>(find.byType(TextField)).first;
    expect(
      (to.decoration!.errorBorder! as OutlineInputBorder).borderSide.color,
      c.danger,
    );
  });
}
