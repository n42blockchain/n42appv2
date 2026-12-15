import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/earn/pages/stablecoin_earn_page.dart';
import 'package:n42_wallet/features/wallet/pages/lending/aave_service.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../helpers/widget_test_helpers.dart';

AaveReserve _usdc() => AaveReserve(
  symbol: 'USDC',
  name: 'USD Coin',
  underlyingAsset: '0x0',
  supplyApy: 4.5,
  borrowApy: 6.0,
  totalLiquidityUsd: 1_000_000,
  availableLiquidityUsd: 900_000,
  totalBorrowedUsd: 100_000,
  decimals: 6,
);

Future<List<AaveReserve>> _okLoader(
  int chainId, {
  bool throwOnError = false,
}) async => [_usdc()];

Future<List<AaveReserve>> _failLoader(
  int chainId, {
  bool throwOnError = false,
}) async {
  if (throwOnError) throw StateError('Aave GraphQL: simulated outage');
  return [];
}

Future<List<AaveReserve>> _emptyLoader(
  int chainId, {
  bool throwOnError = false,
}) async => [];

Future<void> pumpPage(
  WidgetTester tester, {
  required StablecoinReservesLoader loader,
}) async {
  await tester.pumpWidget(
    wrapForTest(
      StablecoinEarnPage(walletAddress: '0xsynthetic', reservesLoader: loader),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('all chains failing shows error with retry button', (
    tester,
  ) async {
    await pumpPage(tester, loader: _failLoader);

    expect(find.text(S.current.g_key_5), findsOneWidget);
    expect(find.text(S.current.g_key_retry), findsOneWidget);
    expect(find.byIcon(Icons.cloud_off_outlined), findsOneWidget);
    // Must not be mistaken for a genuine "no markets" empty state.
    expect(find.text(S.current.g_key_earn_stablecoin_empty), findsNothing);
  });

  testWidgets('retry after outage recovers and shows the stablecoin list', (
    tester,
  ) async {
    var succeed = false;
    Future<List<AaveReserve>> loader(
      int chainId, {
      bool throwOnError = false,
    }) async {
      if (!succeed) return _failLoader(chainId, throwOnError: throwOnError);
      return _okLoader(chainId, throwOnError: throwOnError);
    }

    await pumpPage(tester, loader: loader);
    expect(find.text(S.current.g_key_5), findsOneWidget);

    succeed = true;
    await tester.tap(find.text(S.current.g_key_retry));
    await tester.pumpAndSettle();

    expect(find.text(S.current.g_key_5), findsNothing);
    expect(find.text('USDC'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('genuinely empty result shows the no-markets empty state', (
    tester,
  ) async {
    await pumpPage(tester, loader: _emptyLoader);

    expect(find.text(S.current.g_key_earn_stablecoin_empty), findsOneWidget);
    expect(find.text(S.current.g_key_5), findsNothing);
    expect(find.text(S.current.g_key_retry), findsNothing);
  });

  testWidgets('successful load shows the list, not the empty state', (
    tester,
  ) async {
    await pumpPage(tester, loader: _okLoader);

    expect(find.text(S.current.g_key_earn_stablecoin_empty), findsNothing);
    expect(find.text('USDC'), findsWidgets);
    expect(find.text(S.current.g_key_earn_stablecoin_deposit), findsWidgets);
  });

  testWidgets('partial chain failure still shows the list', (tester) async {
    Future<List<AaveReserve>> loader(
      int chainId, {
      bool throwOnError = false,
    }) async {
      if (chainId == 1) return _failLoader(chainId, throwOnError: throwOnError);
      return _okLoader(chainId, throwOnError: throwOnError);
    }

    await pumpPage(tester, loader: loader);

    expect(find.text(S.current.g_key_5), findsNothing);
    expect(find.text('USDC'), findsWidgets);
  });
}
