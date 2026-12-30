import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/portfolio/portfolio_holdings.dart';
import 'package:n42_wallet/features/wallet/pages/portfolio/portfolio_page.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../../../helpers/widget_test_helpers.dart';

void main() {
  testWidgets('portfolio body is safe-area aware', (tester) async {
    await _pumpPortfolio(tester, WalletActionProvider());

    final body = tester.widget<Scaffold>(find.byType(Scaffold).last).body;
    expect(body, isA<SafeArea>());
    expect(tester.takeException(), isNull);
  });

  testWidgets('empty portfolio explains that the wallet has no assets', (
    tester,
  ) async {
    final store = WalletActionProvider();
    await _pumpPortfolio(tester, store);

    expect(find.text(S.current.g_portfolio_no_assets), findsOneWidget);
    expect(find.byType(HoldingRow), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('portfolio sorts positive holdings and excludes zero balances', (
    tester,
  ) async {
    final store = WalletActionProvider()
      ..coinList.addAll([
        _coin('ETH', 'Ethereum', balance: BigInt.one, value: 100, change: 10),
        _coin('BTC', 'Bitcoin', balance: BigInt.one, value: 400, change: -5),
        _coin('ZERO', 'No market price', balance: BigInt.one, value: 0),
        _coin('HIDDEN', 'No balance', balance: BigInt.zero, value: 50),
      ]);
    await _pumpPortfolio(tester, store);

    expect(find.text('\$500.00'), findsNWidgets(2));
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -2000));
    await tester.pumpAndSettle();
    final holdings = tester.widgetList<HoldingRow>(find.byType(HoldingRow));
    expect(holdings.map((row) => row.record.symbol), ['BTC', 'ETH', 'ZERO']);
    expect(find.text('HIDDEN'), findsNothing);
    expect(find.text(S.current.g_portfolio_all_holdings), findsOneWidget);
    // ZERO is held but has no price: unknown, not worth nothing.
    expect(find.text('\$0.00'), findsNothing);
    expect(find.text('—'), findsNWidgets(3));
    expect(tester.takeException(), isNull);
  });

  testWidgets('the 24h total of one coin equals that coin', (tester) async {
    final store = WalletActionProvider()
      ..coinList.add(
        _coin('ETH', 'Ethereum', balance: BigInt.one, value: 110, change: 10),
      );
    await _pumpPortfolio(tester, store);

    // Worth 100 yesterday, 110 now.
    expect(find.text(r'+$10.00'), findsWidgets);
    expect(find.text('+10.00%'), findsWidgets);
    expect(find.textContaining('11.'), findsNothing);
  });

  testWidgets('wallet notifications that change nothing do not rebuild', (
    tester,
  ) async {
    final store = WalletActionProvider()
      ..coinList.add(
        _coin('ETH', 'Ethereum', balance: BigInt.one, value: 110, change: 10),
      );
    await _pumpPortfolio(tester, store);
    final before = tester.widget<Scaffold>(find.byType(Scaffold).last);

    store.notifyListeners();
    await tester.pump();
    expect(
      identical(tester.widget(find.byType(Scaffold).last), before),
      isTrue,
    );

    store.coinList.single.value = 220;
    store.notifyListeners();
    await tester.pump();
    expect(find.text(r'$220.00'), findsWidgets);
  });
}

Future<void> _pumpPortfolio(
  WidgetTester tester,
  WalletActionProvider store,
) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    wrapForTest(
      const PortfolioPage(),
      overrides: [wapBridgeProvider.overrideWith((ref) => store)],
    ),
  );
  await tester.pumpAndSettle();
}

CoinModel _coin(
  String symbol,
  String name, {
  required BigInt balance,
  required double value,
  double change = 0,
}) =>
    CoinModel.fromMap({
        'miniName': symbol,
        'coinType': symbol,
        'name': name,
        'icon': '',
        'decimals': 0,
      })
      ..balance = balance
      ..value = value
      ..percentage = change;
