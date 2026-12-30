import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/transactions/transaction_detail_trx.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

CoinModel _coin() => CoinModel()
  ..coin = {'coinType': 'TRX', 'unit': 'TRX', 'decimals': 6}
  ..address = 'Towner-address';

MessageModel _result(dynamic data, {bool error = false}) => MessageModel()
  ..error = error
  ..data = data;

Widget _app(Widget child) => Builder(
  builder: (context) => MaterialApp(
    theme: ThemeData.light(),
    localizationsDelegates: const [S.delegate],
    supportedLocales: S.delegate.supportedLocales,
    home: child,
  ),
);

void _setPhoneViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(400, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  testWidgets('confirmed transaction renders explorer details', (tester) async {
    _setPhoneViewport(tester);
    String? requestedHash;
    String? requestedAddress;
    Future<MessageModel> lookup(String hash, {bool isTest = false}) async {
      requestedHash = hash;
      expect(isTest, isFalse);
      return _result({
        'hash': hash,
        'confirmed': true,
        'block': 98765,
        'ownerAddress': 'Towner-address',
        'toAddress': 'Trecipient-address',
        'amount': 2500000,
        'cost': {'net_fee_cost': 3500, 'fee': 42000},
      });
    }

    await tester.pumpWidget(
      _app(
        TransactionDetailTrx(
          _coin(),
          'tx-confirmed',
          transactionLookupForTesting: lookup,
          recordLoaderForTesting: (hash, address) async {
            expect(hash, 'tx-confirmed');
            requestedAddress = address;
            return [];
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(requestedHash, 'tx-confirmed');
    expect(requestedAddress, 'Towner-address');
    expect(find.text('Success'), findsOneWidget);
    expect(find.text('tx-confirmed'), findsNWidgets(2));
    expect(find.text('98765'), findsOneWidget);
    expect(find.text('2.5 TRX'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('transaction error can be retried into a loaded result', (
    tester,
  ) async {
    _setPhoneViewport(tester);
    var requests = 0;
    Future<MessageModel> lookup(String hash, {bool isTest = false}) async {
      requests++;
      if (requests == 1) return _result('server unavailable', error: true);
      return _result({
        'hash': hash,
        'confirmed': true,
        'block': 8,
        'ownerAddress': 'Towner-address',
        'toAddress': 'Trecipient-address',
        'amount': 1000000,
        'cost': {'net_fee_cost': 10, 'fee': 20},
      });
    }

    await tester.pumpWidget(
      _app(
        TransactionDetailTrx(
          _coin(),
          'tx-retry',
          transactionLookupForTesting: lookup,
          recordLoaderForTesting: (_, _) async => [],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('server unavailable'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();

    expect(requests, 2);
    expect(find.text('Success'), findsOneWidget);
    expect(find.text('server unavailable'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('pending transaction polls until the API confirms it', (
    tester,
  ) async {
    _setPhoneViewport(tester);
    var requests = 0;
    Future<MessageModel> lookup(String hash, {bool isTest = false}) async {
      requests++;
      return _result({
        'hash': hash,
        'confirmed': requests > 1,
        'block': 9,
        'ownerAddress': 'Towner-address',
        'toAddress': 'Trecipient-address',
        'amount': 1000000,
        'cost': {'net_fee_cost': 10, 'fee': 20},
      });
    }

    await tester.pumpWidget(
      _app(
        TransactionDetailTrx(
          _coin(),
          'tx-pending',
          transactionLookupForTesting: lookup,
          recordLoaderForTesting: (_, _) async => [],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Pending'), findsOneWidget);
    expect(requests, 1);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(requests, 2);
    expect(find.text('Success'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('empty transaction hash does not call the explorer API', (
    tester,
  ) async {
    _setPhoneViewport(tester);
    var requests = 0;
    await tester.pumpWidget(
      _app(
        TransactionDetailTrx(
          _coin(),
          '',
          transactionLookupForTesting: (_, {bool isTest = false}) async {
            requests++;
            return _result(null);
          },
          recordLoaderForTesting: (_, _) async => [],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(TextField), findsOneWidget);
    expect(requests, 0);
    expect(find.byIcon(Icons.open_in_browser_outlined), findsNothing);
    expect(tester.takeException(), isNull);
  });

  Map<String, dynamic> info(String hash, {bool confirmed = true}) => {
    'hash': hash,
    'confirmed': confirmed,
    'block': 9,
    'ownerAddress': 'Towner-address',
    'toAddress': 'Trecipient-address',
    'amount': 1000000,
    'cost': {'net_fee_cost': 10, 'fee': 345000},
  };

  Future<void> mount(
    WidgetTester tester,
    Future<MessageModel> Function(String, {bool isTest}) lookup, {
    CoinModel? coin,
    String hash = 'tx',
  }) async {
    _setPhoneViewport(tester);
    await tester.pumpWidget(
      _app(
        TransactionDetailTrx(
          coin ?? _coin(),
          hash,
          transactionLookupForTesting: lookup,
          recordLoaderForTesting: (_, _) async => [],
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a confirmed but reverted transaction is not a success', (
    tester,
  ) async {
    await mount(
      tester,
      (hash, {bool isTest = false}) async =>
          _result({...info(hash), 'contractRet': 'OUT_OF_ENERGY'}),
    );
    expect(find.text('Success'), findsNothing);
    expect(find.text('Failed'), findsOneWidget);
    expect(find.text('OUT_OF_ENERGY'), findsOneWidget);
  });

  testWidgets('the fee of a token transfer is the TRX actually paid', (
    tester,
  ) async {
    await mount(
      tester,
      (hash, {bool isTest = false}) async => _result(info(hash)),
      coin: CoinModel()
        ..coin = {'coinType': 'TRX', 'unit': 'USDT', 'decimals': 6}
        ..address = 'Towner-address',
    );
    expect(find.text('0.345 TRX'), findsOneWidget);
  });

  testWidgets('polling ends with the page', (tester) async {
    var requests = 0;
    final second = Completer<MessageModel>();
    await mount(tester, (hash, {bool isTest = false}) async {
      requests++;
      return requests == 1
          ? _result(info(hash, confirmed: false))
          : second.future;
    });
    await tester.pump(const Duration(seconds: 3));
    expect(requests, 2);
    await tester.pumpWidget(const SizedBox.shrink());
    second.complete(_result(info('tx', confirmed: false)));
    await tester.pump(const Duration(seconds: 10));
    expect(requests, 2);
  });

  testWidgets('polling waits while another page covers this one', (
    tester,
  ) async {
    var requests = 0;
    await mount(tester, (hash, {bool isTest = false}) async {
      requests++;
      return _result(info(hash, confirmed: false));
    });
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.push(MaterialPageRoute<void>(builder: (_) => const Scaffold()));
    await tester.pumpAndSettle();
    final covered = requests;
    await tester.pump(const Duration(seconds: 30));
    await tester.pump(const Duration(seconds: 30));
    expect(requests, covered);

    navigator.pop();
    await tester.pumpAndSettle();
    expect(requests, covered + 1, reason: 'catches up once when shown again');
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('a late answer for the old hash cannot replace a new search', (
    tester,
  ) async {
    final late = Completer<MessageModel>();
    var requests = 0;
    await mount(tester, hash: 'old-tx', (hash, {bool isTest = false}) async {
      requests++;
      if (requests == 1) return _result(info(hash, confirmed: false));
      if (hash == 'old-tx') return late.future;
      return _result({...info(hash), 'block': 777});
    });
    await tester.pump(const Duration(seconds: 3));
    await tester.enterText(find.byType(TextField), 'new-tx');
    await tester.tap(find.byIcon(Icons.search));
    await tester.pumpAndSettle();
    expect(find.text('777'), findsOneWidget);
    late.complete(_result({...info('old-tx'), 'block': 111}));
    await tester.pumpAndSettle();
    expect(find.text('777'), findsOneWidget);
    expect(find.text('111'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
