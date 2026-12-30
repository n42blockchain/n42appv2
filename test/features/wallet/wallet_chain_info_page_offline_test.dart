import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/sqlite/app_database.dart';
import 'package:n42_wallet/features/wallet/data/transaction_record_dao.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/transation_record_model.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_chain_info.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_chain_info_transactions_item.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../helpers/widget_test_helpers.dart';

class _RejectingHttpClient implements HttpClient {
  /// Remote transaction-list requests.
  static int calls = 0;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName != #openUrl) return null;
    if ('${invocation.positionalArguments.last}'.contains('txlist')) calls++;
    throw const SocketException('Unexpected transaction-history request');
  }
}

class _FailFastHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) =>
      _RejectingHttpClient();
}

class _OfflineWalletProvider extends WalletActionProvider {
  @override
  Future<bool> getBalanceWithCoinModel(CoinModel coinModel) async => true;
}

CoinModel _coin() => CoinModel()
  ..coin = {
    'coinType': 'ETH',
    'blockchainType': 'Ethereum',
    'name': 'Ethereum',
    'miniName': 'ETH',
    'unit': 'ETH',
    'decimals': 18,
    'isContract': false,
    'contract': '',
    'chainId': 1,
    'chainId_test': 5,
    'service': 'https://rpc.synthetic.invalid',
  }
  ..address = '0x0000000000000000000000000000000000000001'
  ..balance = BigInt.from(2_000_000_000_000_000_000);

/// The database and the rejected request answer in real time.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();

  late HttpOverrides? previousHttpOverrides;

  // Outside testWidgets: the database never answers inside its fake clock.
  setUpAll(() async {
    databaseFactory = databaseFactoryFfiNoIsolate;
    final dir = Directory.systemTemp.createTempSync('chain_info_scroll_');
    await databaseFactory.setDatabasesPath(dir.path);
    final address = _coin().address;
    for (var i = 0; i < 25; i++) {
      await AppDatabase().insertTransationRecord(
        TransationRecordModel()
          ..address = address
          ..from1 = address
          ..to1 = '0x0000000000000000000000000000000000000002'
          ..price = BigInt.from(1000)
          ..txHash = '0x$i'
          ..state = 1
          ..txTime = '${1700000000 + i}'
          ..coinMiniName = 'ETH'
          ..coin = {'coinType': 'ETH', 'unit': 'ETH', 'decimals': 18},
      );
    }
  });

  setUp(() {
    databaseFactory = databaseFactoryFfiNoIsolate;
    previousHttpOverrides = HttpOverrides.current;
    HttpOverrides.global = _FailFastHttpOverrides();
  });

  tearDown(() {
    HttpOverrides.global = previousHttpOverrides;
  });

  testWidgets('offline page renders its history and supports refresh', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapForTest(
        WalletChainInfo(_coin()),
        overrides: [
          wapBridgeProvider.overrideWith((ref) => _OfflineWalletProvider()),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('ETH (Ethereum)'), findsOneWidget);
    expect(find.byIcon(Icons.search), findsOneWidget);
    expect(find.byType(RefreshIndicator), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, 400));
    await tester.pumpAndSettle();
    expect(find.text('ETH (Ethereum)'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('scrolling local pages does not repeat the remote request', (
    tester,
  ) async {
    final beforeOpen = _RejectingHttpClient.calls;
    final coin = _coin();
    await tester.pumpWidget(
      wrapForTest(
        WalletChainInfo(coin),
        overrides: [
          wapBridgeProvider.overrideWith((ref) => _OfflineWalletProvider()),
        ],
      ),
    );
    await _settle(tester);
    expect(find.byType(WalletChainInfoTransactionsItem), findsWidgets);
    // Let the automatic retries of the opening requests run out.
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(seconds: 10));
      await _settle(tester);
    }
    final afterOpen = _RejectingHttpClient.calls;
    expect(afterOpen, greaterThan(beforeOpen));

    for (var i = 0; i < 4; i++) {
      await tester.drag(
        find.byType(Scrollable).first,
        const Offset(0, -1200),
        warnIfMissed: false,
      );
      await _settle(tester);
    }
    expect(_RejectingHttpClient.calls, afterOpen);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
