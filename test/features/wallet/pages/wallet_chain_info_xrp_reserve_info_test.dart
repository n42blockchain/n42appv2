import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_chain_info_xrp_actions.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../../helpers/widget_test_helpers.dart';

class _ReserveInfoHost extends ConsumerStatefulWidget {
  const _ReserveInfoHost({required this.coin});

  final CoinModel coin;

  @override
  ConsumerState<_ReserveInfoHost> createState() => _ReserveInfoHostState();
}

class _ReserveInfoHostState extends ConsumerState<_ReserveInfoHost>
    with WalletChainInfoXrpActionsMixin<_ReserveInfoHost> {
  @override
  String get browserUrl => '';

  @override
  Map<String, dynamic>? get marketInfo => null;

  @override
  CoinModel? get chainCoinModel => null;

  @override
  Future<void> handleSend({bool closeSheet = false}) async {}

  @override
  Future<void> handleReceive({bool closeSheet = false}) async {}

  @override
  Future<void> changeNet(bool isTest, Load loadType) async {}

  @override
  Future<bool> ensureWalletBackedUp() async => true;

  @override
  CoinModel get coinModel => widget.coin;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: showXMLLockAmountWidget,
      child: const Text('open'),
    );
  }
}

void main() {
  CoinModel makeCoin({XrpModel? other}) => CoinModel()
    ..coin = {
      'coinType': 'XRP',
      'blockchainType': 'Ripple',
      'unit': 'XRP',
      'decimals': 6,
      'isContract': false,
      'contract': '',
    }
    ..address = 'rSenderAddress'
    ..balance = BigInt.zero
    ..other = other;

  Future<void> openSheet(WidgetTester tester, CoinModel coin) async {
    await tester.pumpWidget(
      wrapForTest(Scaffold(body: _ReserveInfoHost(coin: coin))),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets(
    'reserved info icon opens formula sheet when reserve data is absent',
    (tester) async {
      final coin = makeCoin();
      await openSheet(tester, coin);
      final s = S.of(tester.element(find.byType(_ReserveInfoHost)));

      expect(find.text(s.g_key_xml_4), findsOneWidget);
      expect(find.text(s.g_key_xml_44), findsOneWidget);
      // Without server/account data, never imply the reserve is 0 XRP.
      expect(find.text('0 XRP'), findsNothing);
      expect(find.text('${s.g_key_xml_1}:'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'reserved info icon shows reserve breakdown when data is loaded',
    (tester) async {
      final coin = makeCoin(
        other: XrpModel(1, true, 0)..reserveBase = 10000000,
      );
      await openSheet(tester, coin);
      final s = S.of(tester.element(find.byType(_ReserveInfoHost)));

      expect(find.text('${s.g_key_xml_1}:'), findsOneWidget);
      expect(find.text('${s.g_key_xml_2}:'), findsOneWidget);
      expect(find.text('${s.g_key_xml_3}:'), findsOneWidget);
      expect(find.text(s.g_key_xml_4), findsOneWidget);
      expect(find.text(s.g_key_xml_44), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('owned objects description formats reserve without float tail', (
    tester,
  ) async {
    final coin = makeCoin(other: XrpModel(1, true, 3)..reserveBase = 1000000);
    await openSheet(tester, coin);
    final s = S.of(tester.element(find.byType(_ReserveInfoHost)));

    expect(find.text(s.g_key_xml_33(3, '0.6')), findsOneWidget);
    expect(find.text(s.g_key_xml_33(3, '0.6000000000000001')), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
