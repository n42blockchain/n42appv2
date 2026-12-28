import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/create_wallet_button.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../../helpers/widget_test_helpers.dart';

void main() {
  testWidgets('Add Wallet sheet title is centered with horizontal padding', (
    tester,
  ) async {
    await tester.pumpWidget(
      const WidgetTestWrapper(
        child: Scaffold(body: CreateWalletButton()),
      ),
    );
    await tester.pumpAndSettle();

    final titleFinder = find.text(S.of(tester.element(find.byType(CreateWalletButton))).g_key_wallet_c32);
    expect(titleFinder, findsOneWidget);

    final titleRect = tester.getRect(titleFinder);
    final contentRect = tester.getRect(find.byType(CreateWalletButton));
    final expectedPadding = AppSpacing.space8;

    // 标题中心与容器中心对齐（左右留白对称）
    final leftGap = titleRect.left - contentRect.left;
    final rightGap = contentRect.right - titleRect.right;
    expect(leftGap, greaterThanOrEqualTo(expectedPadding));
    expect(rightGap, greaterThanOrEqualTo(expectedPadding));
    expect((leftGap - rightGap).abs(), lessThan(1.0));

    final titleContainer = tester.widget<Container>(
      find.ancestor(
        of: titleFinder,
        matching: find.byWidgetPredicate(
          (w) => w is Container && w.constraints?.maxWidth == double.infinity,
        ),
      ),
    );
    expect(titleContainer.alignment, Alignment.center);
  });
}
