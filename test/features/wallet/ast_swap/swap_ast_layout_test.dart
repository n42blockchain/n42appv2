import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/wallet/models/ast_swap/swap_ast_model.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/ast_swap/swap_ast_form_widgets.dart';
import 'package:n42_wallet/features/wallet/pages/ast_swap/swap_ast_get_widget.dart';
import 'package:n42_wallet/features/wallet/pages/ast_swap/swap_ast_price_utils.dart';

import '../../../helpers/widget_test_helpers.dart';

void main() {
  group('formatSwapAmount', () {
    test('caps floating-point noise for large values', () {
      // The old 8-decimal crop produced "10089.99999999" on screen.
      expect(formatSwapAmount(10089.99999999), '10090');
      expect(formatSwapAmount(10090.8), '10090.8');
    });

    test('trims trailing zeros and stays parseable', () {
      expect(formatSwapAmount(0.8), '0.8');
      expect(formatSwapAmount(3), '3');
      expect(formatSwapAmount(0), '0');
      for (final s in ['10090', '10090.8', '0.8', '3', '0']) {
        expect(double.tryParse(s), isNotNull, reason: '$s must be parseable');
      }
    });

    test('keeps small amounts precise and guards bad input', () {
      expect(formatSwapAmount(0.0000991), '0.0000991');
      expect(formatSwapAmount(double.nan), '0');
      expect(formatSwapAmount(double.infinity), '0');
    });
  });

  testWidgets('rate uses thousands grouping and capped precision', (
    tester,
  ) async {
    final pay = SwapAstModel(
      7,
      'AST',
      'x',
      '',
      100,
      'ETH',
      'USDT',
      '0x',
      6,
      'u',
      'r',
      1,
      0,
      0,
      0,
    )..price = 1;
    final get = CoinModel()..coinPrice = 0.0000991; // 1 / 0.0000991 ≈ 10090

    await tester.pumpWidget(
      wrapForTest(SwapAstPriceWidget(youPay: pay, getCoinModel: get)),
    );

    // 1 / 0.0000991 ≈ 10091 -> thousands grouping "10,091".
    expect(find.textContaining('10,091'), findsOneWidget);
    // Long fraction must not leak into the UI.
    expect(find.textContaining('.999'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('rate shows placeholder when price missing', (tester) async {
    final pay = SwapAstModel(
      7,
      'AST',
      'x',
      '',
      100,
      'ETH',
      'USDT',
      '0x',
      6,
      'u',
      'r',
      0,
      0,
      0,
      0,
    );
    await tester.pumpWidget(
      wrapForTest(SwapAstPriceWidget(youPay: pay, getCoinModel: CoinModel())),
    );
    expect(find.textContaining('??'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('get token badge has no misleading forward arrow', (
    tester,
  ) async {
    final controller = TextEditingController();
    final focus = FocusNode();
    final payFocus = FocusNode();
    addTearDown(controller.dispose);
    addTearDown(focus.dispose);
    addTearDown(payFocus.dispose);

    await tester.pumpWidget(
      wrapForTest(
        SwapAstGetWidget(
          getController: controller,
          getNode: focus,
          payNode: payFocus,
          getCoinModel: CoinModel(),
          getLoad: Load.finish,
          onGetChanged: (_) {},
          onGetEditingComplete: () {},
        ),
      ),
    );

    // The target token is fixed, so no chevron should promise a selector.
    expect(find.byIcon(Icons.arrow_forward_ios), findsNothing);
    expect(find.text('N'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
