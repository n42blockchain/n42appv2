import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/xlm_api.dart';

void main() {
  const address = 'GAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAWHF';

  XlmApi apiFor(Future<HttpStatusResult> Function(String url) lookup) {
    return XlmApi(lookup: (url, header) => lookup(url));
  }

  Map<String, dynamic> account(String balance, {String assetType = 'native'}) =>
      {
        'account_id': address,
        'sequence': '126500681086402560',
        'subentry_count': 0,
        'num_sponsoring': 0,
        'num_sponsored': 0,
        'balances': [
          {
            'balance': balance,
            'asset_type': assetType,
            'selling_liabilities': '0.0000000',
          },
        ],
      };

  test('parses native stroops balance from a real Horizon payload', () async {
    final api = apiFor((url) async {
      expect(url, endsWith('/accounts/$address'));
      expect(url, contains('horizon.stellar.org'));
      expect(url, isNot(contains('testnet')));
      return HttpStatusResult(200, account('98953.3727196'));
    });
    final result = await api.getBalance(address);
    expect(result.error, isFalse);
    expect(result.data, BigInt.parse('989533727196'));
  });

  test('zero native balance is not an error', () async {
    final api = apiFor(
      (_) async => HttpStatusResult(200, account('0.0000000')),
    );
    final result = await api.getBalance(address);
    expect(result.error, isFalse);
    expect(result.data, BigInt.zero);
  });

  test('integer-format balance is accepted', () async {
    final api = apiFor((_) async => HttpStatusResult(200, account('12')));
    final result = await api.getBalance(address);
    expect(result.error, isFalse);
    expect(result.data, BigInt.parse('120000000'));
  });

  test('testnet uses the testnet Horizon origin', () async {
    final api = apiFor((url) async {
      expect(url, contains('horizon-testnet.stellar.org'));
      return HttpStatusResult(200, account('1.5000000'));
    });
    final result = await api.getBalance(address, isTest: true);
    expect(result.error, isFalse);
    expect(result.data, BigInt.parse('15000000'));
  });

  test('unfunded account (404) is a valid zero balance', () async {
    final api = apiFor(
      (_) async => HttpStatusResult(404, {
        'type': 'https://stellar.org/horizon-errors/not_found',
        'status': 404,
        'title': 'Resource Missing',
      }),
    );
    final result = await api.getBalance(address);
    expect(result.error, isFalse);
    expect(result.data, BigInt.zero);
  });

  for (final status in [null, 400, 429, 500]) {
    test('unsuccessful status $status is an error', () async {
      final api = apiFor((_) async => HttpStatusResult(status, account('1.0')));
      final result = await api.getBalance(address);
      expect(result.error, isTrue);
    });
  }

  for (final body in [
    null,
    'not json',
    {},
    {'balances': 'nope'},
  ]) {
    test('malformed response ${body.toString()} is an error', () async {
      final api = apiFor((_) async => HttpStatusResult(200, body));
      final result = await api.getBalance(address);
      expect(result.error, isTrue);
    });
  }

  for (final balances in [
    <dynamic>[],
    <dynamic>[
      {'asset_type': 'credit_alphanum4', 'balance': '1.0'},
    ],
    <dynamic>[
      {'asset_type': 'native', 'balance': '1.0'},
      {'asset_type': 'native', 'balance': '2.0'},
    ],
  ]) {
    test('native balance count must be exactly one', () async {
      final api = apiFor(
        (_) async => HttpStatusResult(200, {'balances': balances}),
      );
      final result = await api.getBalance(address);
      expect(result.error, isTrue);
    });
  }

  for (final balance in ['abc', '1.12345678', '-1.0', '', '1e5', ' 1.0']) {
    test('invalid stroops value ${balance.toString()} is an error', () async {
      final api = apiFor((_) async => HttpStatusResult(200, account(balance)));
      final result = await api.getBalance(address);
      expect(result.error, isTrue);
    });
  }

  test('transport failure is an error', () async {
    final api = apiFor((_) async => throw StateError('offline'));
    final result = await api.getBalance(address);
    expect(result.error, isTrue);
  });

  group('getAccount', () {
    test('unfunded account (404) yields a valid empty account', () async {
      final api = apiFor((_) async => const HttpStatusResult(404, null));
      final result = await api.getAccount(address);
      expect(result.error, isFalse);
      final data = result.data as Map;
      expect(data['account_id'], address);
      expect(data['sequence'], '0');
      final balances = data['balances'] as List;
      expect(balances, hasLength(1));
      expect((balances.first as Map)['asset_type'], 'native');
      expect((balances.first as Map)['balance'], '0.0000000');
    });

    test('real account response is passed through', () async {
      final body = account('5.0000000');
      final api = apiFor((_) async => HttpStatusResult(200, body));
      final result = await api.getAccount(address);
      expect(result.error, isFalse);
      expect((result.data as Map)['account_id'], address);
    });

    for (final status in [null, 400, 500]) {
      test('getAccount unsuccessful status $status is an error', () async {
        final api = apiFor((_) async => HttpStatusResult(status, null));
        expect((await api.getAccount(address)).error, isTrue);
      });
    }

    test('getAccount transport failure is an error', () async {
      final api = apiFor((_) async => throw StateError('offline'));
      expect((await api.getAccount(address)).error, isTrue);
    });
  });
}
