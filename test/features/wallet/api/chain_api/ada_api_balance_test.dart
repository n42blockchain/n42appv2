import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/ada_api.dart';

void main() {
  const address =
      'addr1qx2fxv2umyhttkxyxp8x0dlpdt3k6cwng5pxj3jhsydzer3n0d3vllmyqwsx5wktcd8cc3sq835lu7drv2xwl2wywfgse9m0';

  AdaApi apiFor(
    Future<HttpStatusResult> Function(String url, Map<String, String> header)
    lookup, {
    String projectId = 'fixture-project',
  }) => AdaApi(projectId: projectId, lookup: lookup);

  HttpStatusResult ok(Map<String, dynamic> body) => HttpStatusResult(200, body);

  Map<String, dynamic> addressInfo(Object? amount) => {
    'address': address,
    'amount': amount,
    'stake_address': 'stake1...',
    'type': 'shelley',
  };

  group('AdaApi.getBalance', () {
    test('parses the lovelace entry into BigInt', () async {
      final api = apiFor(
        (_, _) async => ok(
          addressInfo([
            {'unit': 'lovelace', 'quantity': '15723361'},
          ]),
        ),
      );
      final mm = await api.getBalance(address);
      expect(mm.error, isFalse);
      expect(mm.data, BigInt.from(15723361));
    });

    test('ignores native tokens and reads lovelace', () async {
      final api = apiFor(
        (_, _) async => ok(
          addressInfo([
            {
              'unit': '1d7f33bd23d85e1a25d87d86fac4f719c35299f9a675f24d42f9c1a744742696e',
              'quantity': '2000000',
            },
            {'unit': 'lovelace', 'quantity': '900000'},
          ]),
        ),
      );
      final mm = await api.getBalance(address);
      expect(mm.error, isFalse);
      expect(mm.data, BigInt.from(900000));
    });

    test('zero lovelace balance is not an error', () async {
      final api = apiFor(
        (_, _) async => ok(
          addressInfo([
            {'unit': 'lovelace', 'quantity': '0'},
          ]),
        ),
      );
      final mm = await api.getBalance(address);
      expect(mm.error, isFalse);
      expect(mm.data, BigInt.zero);
    });

    test('requests the addresses endpoint with encoded address', () async {
      final urls = <String>[];
      final api = apiFor((url, header) async {
        urls.add(url);
        expect(header['project_id'], 'fixture-project');
        return ok(
          addressInfo([
            {'unit': 'lovelace', 'quantity': '1'},
          ]),
        );
      });
      await api.getBalance(address, isTest: false);
      expect(
        urls.single,
        contains('/addresses/${Uri.encodeComponent(address)}'),
      );
      expect(urls.single, contains('cardano-mainnet.blockfrost.io'));
    });

    test('uses preprod origin for isTest', () async {
      final urls = <String>[];
      final api = apiFor((url, header) async {
        urls.add(url);
        return ok(
          addressInfo([
            {'unit': 'lovelace', 'quantity': '1'},
          ]),
        );
      });
      await api.getBalance(address, isTest: true);
      expect(urls.single, contains('cardano-preprod.blockfrost.io'));
    });

    test('missing project_id is an error before any request', () async {
      var called = false;
      final api = apiFor((_, _) async {
        called = true;
        return ok(addressInfo([]));
      }, projectId: '');
      final mm = await api.getBalance(address);
      expect(mm.error, isTrue);
      expect(called, isFalse);
    });

    for (final status in [null, 400, 403, 429, 500]) {
      test('non-2xx status $status is an error', () async {
        final api = apiFor(
          (_, _) async => HttpStatusResult(status, {'error': 'nope'}),
        );
        final mm = await api.getBalance(address);
        expect(mm.error, isTrue);
      });
    }

    test('malformed amount array is an error', () async {
      final api = apiFor((_, _) async => ok(addressInfo('not-a-list')));
      final mm = await api.getBalance(address);
      expect(mm.error, isTrue);
    });

    test('address without a lovelace entry is an error', () async {
      final api = apiFor(
        (_, _) async => ok(
          addressInfo([
            {'unit': 'some-token', 'quantity': '100'},
          ]),
        ),
      );
      final mm = await api.getBalance(address);
      expect(mm.error, isTrue);
    });

    test('non-numeric lovelace quantity is an error', () async {
      final api = apiFor(
        (_, _) async => ok(
          addressInfo([
            {'unit': 'lovelace', 'quantity': 'abc'},
          ]),
        ),
      );
      final mm = await api.getBalance(address);
      expect(mm.error, isTrue);
    });

    test('transport failure is an error', () async {
      final api = apiFor((_, _) async => throw StateError('offline'));
      final mm = await api.getBalance(address);
      expect(mm.error, isTrue);
    });
  });
}
