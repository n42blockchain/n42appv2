import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/pages/ens/ens_chain_config.dart';
import 'package:n42_wallet/features/wallet/pages/ens/ens_quick_actions.dart';
import 'package:n42_wallet/features/wallet/services/ens_registration_service.dart';

import '../../../helpers/widget_test_helpers.dart';

void main() {
  final ownedEns = OwnedEns(
    name: 'alice.eth',
    ownerAddress: '0x0000000000000000000000000000000000000001',
    expiresAt: DateTime(2030),
  );
  final chain = EnsChainConfig.supportedChains.first;

  Widget subject({VoidCallback? onSetPrimary}) => EnsQuickActions(
    ownedEns: ownedEns,
    domainChain: chain,
    onRenew: () {},
    onSetPrimary: onSetPrimary,
    onCopy: () {},
  );

  testWidgets('quick actions use borderless AppCards', (tester) async {
    await tester.pumpWidget(wrapForTest(subject()));

    final cards = tester.widgetList<AppCard>(find.byType(AppCard)).toList();
    expect(cards, hasLength(3));
    for (final card in cards) {
      expect(card.bordered, isNull, reason: 'no feature-specific outline');
      expect(card.elevated, isTrue);
    }

    final borders = find.byWidgetPredicate(
      (widget) =>
          widget is DecoratedBox &&
          widget.decoration is BoxDecoration &&
          (widget.decoration as BoxDecoration).border != null,
    );
    expect(borders, findsNothing);
  });

  testWidgets('disabled quick action keeps its card but has no tap target', (
    tester,
  ) async {
    await tester.pumpWidget(wrapForTest(subject(onSetPrimary: null)));

    final cards = tester.widgetList<AppCard>(find.byType(AppCard)).toList();
    expect(cards, hasLength(3));
    expect(cards[0].onTap, isNotNull);
    expect(cards[1].onTap, isNull);
    expect(cards[2].onTap, isNotNull);
  });
}
