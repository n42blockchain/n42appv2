import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/api/batch_transfer_api.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/batch_transfer/batch_transfer_page.dart';
import 'package:n42_wallet/features/wallet/pages/batch_transfer/batch_transfer_select_page.dart';
import 'package:n42_wallet/features/wallet/pages/batch_transfer/csv_import_page.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/wallet/provider/batch_transfer_provider.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../../../helpers/widget_test_helpers.dart';

final _a = '0x${'a1' * 20}';
final _b = '0x${'b2' * 20}';

class _Wallet extends WalletActionProvider {
  @override
  // ignore: overridden_fields
  List<CoinModel> coinList = [
    CoinModel()
      ..address = _a
      ..balance = BigInt.from(10).pow(19)
      ..coin = {
        'symbol': 'ETH',
        'name': 'Ethereum',
        'decimals': 18,
        'icon': 'assets/img/list_default.png',
      },
  ];
}

void _phone(WidgetTester tester) {
  tester.view.physicalSize = const Size(400, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

void main() {
  test('row ids stay unique after removing and importing', () async {
    final provider = BatchTransferProvider();
    addTearDown(provider.dispose);
    Set<String> ids() => provider.items.map((e) => e.id).toSet();

    provider
      ..addItem(_a, BigInt.one)
      ..addItem(_b, BigInt.one)
      ..removeItem(0)
      ..addItem(_a, BigInt.one);
    expect(ids(), hasLength(2));

    await provider.parseCsv('address,amount\n$_a,1\n$_b,2');
    provider.addItem(_a, BigInt.one);
    expect(ids(), hasLength(3));
  });

  test('comment lines and header are not import errors', () {
    final result = BatchTransferApi().parseCsv(
      BatchTransferProvider().getCsvTemplate(),
      18,
    );
    expect(result.items, hasLength(3));
    expect(result.errors, isEmpty);
  });

  testWidgets('rows the import would drop are flagged while typing', (
    tester,
  ) async {
    _phone(tester);
    await tester.pumpWidget(
      wrapForTest(const CsvImportPage(tokenSymbol: 'USDC', decimals: 6)),
    );
    await tester.pumpAndSettle();
    // 1e3 and seven decimals pass double.parse but not the real import.
    await tester.enterText(
      find.byType(TextField),
      'address,amount\n$_a,1.5\n$_b,1e3\n$_b,0.1234567',
    );
    await tester.pumpAndSettle();
    final s = S.current;
    expect(find.text(s.g_key_batch_invalid_amount(3)), findsOneWidget);
    expect(find.text(s.g_key_batch_invalid_amount(4)), findsOneWidget);
    expect(find.text(s.g_ui_import_valid(1)), findsOneWidget);
  });

  testWidgets('imported rows above the balance are reported', (tester) async {
    _phone(tester);
    final provider = BatchTransferProvider();
    addTearDown(provider.dispose);
    await tester.pumpWidget(
      wrapForTest(
        BatchTransferPage(
          chainSymbol: 'ETH',
          rpcUrl: 'https://rpc.invalid',
          chainId: 1,
          fromAddress: _a,
          tokenSymbol: 'ETH',
          decimals: 18,
          balance: BigInt.from(10).pow(18),
          batchTransferProvider: provider,
        ),
        overrides: [
          wapBridgeProvider.overrideWith((ref) => WalletActionProvider()),
        ],
      ),
    );
    await tester.pumpAndSettle();
    await provider.parseCsv('$_a,0.5\n$_b,0.6');
    await tester.pumpAndSettle();
    expect(
      find.text(S.current.g_key_batch_insufficient_balance('ETH')),
      findsOneWidget,
    );
  });

  testWidgets('a theme change keeps the recipients already entered', (
    tester,
  ) async {
    _phone(tester);
    Widget app(Brightness brightness) => wrapForTest(
      Theme(
        data: ThemeData(brightness: brightness),
        child: Navigator(
          onGenerateRoute: (_) => MaterialPageRoute<void>(
            builder: (_) => const BatchTransferSelectPage(),
          ),
        ),
      ),
      overrides: [wapBridgeProvider.overrideWith((ref) => _Wallet())],
    );
    await tester.pumpWidget(app(Brightness.light));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ethereum'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), _b);
    await tester.enterText(find.byType(TextField).at(1), '1');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.text('1 ETH'), findsWidgets);

    await tester.pumpWidget(app(Brightness.dark));
    await tester.pumpAndSettle();
    expect(find.text('1 ETH'), findsWidgets);
  });
}
