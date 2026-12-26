// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/models/gas_estimate_model.dart';
import 'package:n42_wallet/features/wallet/models/non_evm_fee_model.dart';
import 'package:n42_wallet/features/wallet/widgets/gas_selector_widget.dart';
import 'package:n42_wallet/features/wallet/widgets/non_evm_fee_selector.dart';

import '../../../helpers/widget_test_helpers.dart';

const _longFee = '0.00000000061250451781234567890123456789012345678 ETH';

GasEstimateModel _estimateWithLongFee() {
  GasOption option(BigInt price) =>
      GasOption.legacy(gasPrice: price, estimatedSeconds: 30);
  // Small gas limit keeps the decimal-heavy value long after formatting.
  final price = BigInt.parse('6125045178123456789');
  return GasEstimateModel(
    supportsEIP1559: false,
    slow: option(price),
    standard: option(price),
    fast: option(price),
    gasLimit: BigInt.one,
    chainSymbol: 'ETH',
    decimals: 18,
    unit: 'ETH',
  );
}

GasEstimateModel _estimateWithShortFee() {
  GasOption option() =>
      GasOption.legacy(gasPrice: BigInt.from(1000000000), estimatedSeconds: 30);
  return GasEstimateModel(
    supportsEIP1559: false,
    slow: option(),
    standard: option(),
    fast: option(),
    gasLimit: BigInt.from(21000),
    chainSymbol: 'ETH',
    decimals: 18,
    unit: 'ETH',
  );
}

void main() {
  Future<void> pumpNarrow(WidgetTester tester, Widget widget) async {
    tester.view.physicalSize = const Size(320, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      wrapForTest(widget, textScaler: TextScaler.linear(1.3)),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('EVM compact fee row keeps speed label and edit icon visible', (
    tester,
  ) async {
    var tapped = false;
    await pumpNarrow(
      tester,
      GasSelectorCompact(
        gasEstimate: _estimateWithLongFee(),
        onTap: () => tapped = true,
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('Standard'), findsOneWidget);
    expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Text &&
            (widget.data?.contains('ETH') ?? false) &&
            widget.maxLines == 2 &&
            widget.overflow == TextOverflow.ellipsis,
      ),
      findsOneWidget,
    );

    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pumpAndSettle();
    expect(tapped, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'non-EVM compact fee row keeps speed label and edit icon visible',
    (tester) async {
      var tapped = false;
      await pumpNarrow(
        tester,
        NonEvmFeeCompact(
          feeText: _longFee,
          speedLabel: 'Standard',
          estimatedTime: '~30min',
          rateText: '10 sat/byte',
          onTap: () => tapped = true,
        ),
      );

      expect(tester.takeException(), isNull);
      expect(find.text('Standard'), findsOneWidget);
      expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is Text &&
              widget.data == _longFee &&
              widget.maxLines == 2 &&
              widget.overflow == TextOverflow.ellipsis,
        ),
        findsOneWidget,
      );

      await tester.tap(find.byIcon(Icons.edit_outlined));
      await tester.pumpAndSettle();
      expect(tapped, isTrue);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('non-EVM fee settings header also uses elastic layout', (
    tester,
  ) async {
    final model = NonEvmFeeModel.fixed(
      fee: BigInt.parse('612504517812345678901234567890'),
      chainSymbol: 'BTC',
      unit: 'BTC',
      decimals: 18,
    );
    await pumpNarrow(
      tester,
      NonEvmFeeSelector(
        feeModel: model,
        onSpeedChanged: (_) {},
        showDetails: false,
      ),
    );

    expect(tester.takeException(), isNull);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Text &&
            (widget.data?.contains('BTC') ?? false) &&
            widget.maxLines == 2 &&
            widget.overflow == TextOverflow.ellipsis,
      ),
      findsNWidgets(3),
    );
  });

  testWidgets('short fee rows stay right-aligned', (tester) async {
    await pumpNarrow(
      tester,
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GasSelectorCompact(
            gasEstimate: _estimateWithShortFee(),
            onTap: () {},
          ),
          const NonEvmFeeCompact(
            feeText: '0.00001 BTC',
            speedLabel: 'Standard',
            onTap: null,
          ),
        ],
      ),
    );

    expect(tester.takeException(), isNull);
    final evmCard = tester.getRect(find.byType(InkWell).at(0));
    final evmEdit = tester.getRect(find.byIcon(Icons.edit_outlined));
    expect(evmEdit.right, closeTo(evmCard.right - 16, 2));

    final nonEvmCard = tester.getRect(find.byType(InkWell).at(1));
    final nonEvmFee = tester.getRect(find.text('0.00001 BTC'));
    expect(nonEvmFee.right, closeTo(nonEvmCard.right - 16, 2));
  });
}
