import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/koios_api.dart';

void main() {
  const addr =
      'addr1q97t7asgxkvy0q7s4mu2juuyhjgkqc07xse0u5mjsh287zdjvhjmpn8smcmmznfztpw2myj33pvv5mh00w5nkhckv0rqderqzj';
  final txHash = 'ab' * 32;
  final blockHash = 'cd' * 32;

  Map<String, dynamic> tip([int slot = 1000]) => {
    'hash': blockHash,
    'block_height': 500,
    'abs_slot': slot,
  };

  KoiosProvider provider(
    Future<HttpStatusResult> Function(String url, String method, dynamic data)
    fn,
  ) => KoiosProvider(
    fetch: (url, {required method, data, header, timeout}) =>
        fn(url, method, data),
  );

  group('KoiosProvider.getBalance', () {
    test('parses lovelace balance from address_info', () async {
      final urls = <String>[];
      final api = provider((url, method, data) async {
        urls.add(url);
        expect(method, 'POST');
        expect(data, {
          '_addresses': [addr],
        });
        return HttpStatusResult(200, [
          {'address': addr, 'balance': '15723361'},
        ]);
      });
      expect(await api.getBalance(addr, isTest: false), BigInt.from(15723361));
      expect(urls.single, contains('api.koios.rest/api/v1/address_info'));
    });

    test('uses preprod origin for isTest', () async {
      final urls = <String>[];
      final api = provider((url, method, data) async {
        urls.add(url);
        return HttpStatusResult(200, [
          {'address': addr, 'balance': '1'},
        ]);
      });
      await api.getBalance(addr, isTest: true);
      expect(urls.single, contains('preprod.koios.rest/api/v1/address_info'));
    });

    test('unseen address (empty list) is zero balance', () async {
      final api = provider(
        (url, method, data) async => HttpStatusResult(200, []),
      );
      expect(await api.getBalance(addr, isTest: false), BigInt.zero);
    });

    for (final status in [null, 400, 403, 429, 500]) {
      test('non-2xx status $status throws', () async {
        final api = provider(
          (url, method, data) async =>
              HttpStatusResult(status, {'error': 'nope'}),
        );
        expect(
          () => api.getBalance(addr, isTest: false),
          throwsA(isA<KoiosException>()),
        );
      });
    }

    test('malformed body throws', () async {
      final api = provider(
        (url, method, data) async => HttpStatusResult(200, 'x'),
      );
      expect(
        () => api.getBalance(addr, isTest: false),
        throwsA(isA<KoiosException>()),
      );
    });
  });

  group('KoiosProvider.getAddressInfo', () {
    test('normalizes to Blockfrost amount shape', () async {
      final api = provider(
        (url, method, data) async => HttpStatusResult(200, [
          {
            'address': addr,
            'balance': '900000',
            'stake_address': 'stake1xxx',
            'script_address': false,
          },
        ]),
      );
      final info = await api.getAddressInfo(addr, isTest: false);
      expect(info['address'], addr);
      expect(info['amount'], [
        {'unit': 'lovelace', 'quantity': '900000'},
      ]);
      expect(info['stake_address'], 'stake1xxx');
      expect(info['type'], 'shelley');
    });

    test(
      'rejects missing balances and results for a different address',
      () async {
        for (final row in [
          {'address': addr},
          {'address': addr, 'balance': '-1'},
          {'address': 'different-address', 'balance': '100'},
        ]) {
          final api = provider(
            (url, method, data) async => HttpStatusResult(200, [row]),
          );
          await expectLater(
            api.getAddressInfo(addr, isTest: false),
            throwsA(isA<KoiosException>()),
          );
        }
      },
    );

    test('empty address returns zero lovelace', () async {
      final api = provider(
        (url, method, data) async => HttpStatusResult(200, []),
      );
      final info = await api.getAddressInfo(addr, isTest: false);
      expect(info['amount'], [
        {'unit': 'lovelace', 'quantity': '0'},
      ]);
    });
  });

  group('KoiosProvider.getAddressUtxos', () {
    test('normalizes UTxOs and checks tip before/after', () async {
      var tipCalls = 0;
      final api = provider((url, method, data) async {
        if (url.endsWith('/tip')) {
          tipCalls++;
          return HttpStatusResult(200, [tip()]);
        }
        expect(data, {
          '_addresses': [addr],
          '_extended': true,
        });
        return HttpStatusResult(200, [
          {
            'tx_hash': txHash,
            'tx_index': 1,
            'address': addr,
            'value': '4666126',
            'asset_list': [],
          },
        ]);
      });
      final utxos = await api.getAddressUtxos(addr, isTest: false);
      expect(tipCalls, 2);
      expect(utxos, [
        {
          'tx_hash': txHash,
          'output_index': 1,
          'address': addr,
          'amount': [
            {'unit': 'lovelace', 'quantity': '4666126'},
          ],
        },
      ]);
    });

    test('native assets are appended as Blockfrost units', () async {
      final api = provider((url, method, data) async {
        if (url.endsWith('/tip')) return HttpStatusResult(200, [tip()]);
        return HttpStatusResult(200, [
          {
            'tx_hash': txHash,
            'tx_index': 0,
            'address': addr,
            'value': '2000000',
            'asset_list': [
              {
                'policy_id': 'a' * 56,
                'asset_name': '544f4b454e',
                'quantity': '5',
              },
            ],
          },
        ]);
      });
      final utxos = await api.getAddressUtxos(addr, isTest: false);
      final amounts = (utxos.first as Map)['amount'] as List;
      final token = amounts.firstWhere(
        (a) => (a as Map)['unit'] == '${'a' * 56}544f4b454e',
      );
      expect(token['quantity'], '5');
    });

    test('UTF-8 asset names are hex encoded', () async {
      final api = provider((url, method, data) async {
        if (url.endsWith('/tip')) return HttpStatusResult(200, [tip()]);
        return HttpStatusResult(200, [
          {
            'tx_hash': txHash,
            'tx_index': 0,
            'address': addr,
            'value': '2000000',
            'asset_list': [
              {'policy_id': 'a' * 56, 'asset_name': 'TOKEN', 'quantity': '5'},
            ],
          },
        ]);
      });
      final utxos = await api.getAddressUtxos(addr, isTest: false);
      final amounts = (utxos.first as Map)['amount'] as List;
      final token = amounts.firstWhere(
        (a) => (a as Map)['unit'] == '${'a' * 56}544f4b454e', // 'TOKEN' in hex
      );
      expect(token['quantity'], '5');
    });

    test('chain change between tips discards the whole scan', () async {
      var tipCalls = 0;
      final api = provider((url, method, data) async {
        if (url.endsWith('/tip')) {
          tipCalls++;
          return HttpStatusResult(200, [tip(tipCalls == 2 ? 1001 : 1000)]);
        }
        return HttpStatusResult(200, [
          {
            'tx_hash': txHash,
            'tx_index': 0,
            'address': addr,
            'value': '2000000',
            'asset_list': [],
          },
        ]);
      });
      expect(
        () => api.getAddressUtxos(addr, isTest: false),
        throwsA(isA<KoiosException>()),
      );
    });

    test('duplicate outpoints are rejected', () async {
      final api = provider((url, method, data) async {
        if (url.endsWith('/tip')) return HttpStatusResult(200, [tip()]);
        final row = {
          'tx_hash': txHash,
          'tx_index': 0,
          'address': addr,
          'value': '2000000',
          'asset_list': [],
        };
        return HttpStatusResult(200, [row, row]);
      });
      expect(
        () => api.getAddressUtxos(addr, isTest: false),
        throwsA(isA<KoiosException>()),
      );
    });
  });

  group('KoiosProvider.getLatestBlock', () {
    test('normalizes tip to Blockfrost slot shape', () async {
      final api = provider(
        (url, method, data) async => HttpStatusResult(200, [tip(12345)]),
      );
      final block = await api.getLatestBlock(isTest: false);
      expect(block, {'hash': blockHash, 'height': 500, 'slot': 12345});
    });
  });

  group('KoiosProvider.getTransaction', () {
    test('normalizes tx_info to resolver shape', () async {
      final api = provider((url, method, data) async {
        expect(data, {
          '_tx_hashes': [txHash],
        });
        return HttpStatusResult(200, [
          {'tx_hash': txHash, 'block_hash': blockHash, 'block_height': 123},
        ]);
      });
      final tx = await api.getTransaction(txHash, isTest: false);
      expect(tx, {
        'hash': txHash,
        'block': blockHash,
        'block_height': 123,
        'valid_contract': true,
      });
    });

    test('unknown hash throws', () async {
      final api = provider(
        (url, method, data) async => HttpStatusResult(200, []),
      );
      expect(
        () => api.getTransaction(txHash, isTest: false),
        throwsA(isA<KoiosException>()),
      );
    });
  });

  group('KoiosProvider.lookup', () {
    test('blocks/latest returns synthetic Blockfrost body', () async {
      final api = provider(
        (url, method, data) async => HttpStatusResult(200, [tip(999)]),
      );
      final result = await api.lookup('/blocks/latest', isTest: false);
      expect(result.statusCode, 200);
      expect(result.jsonObject?['slot'], 999);
    });

    test('unknown tx returns 404', () async {
      final api = provider(
        (url, method, data) async => HttpStatusResult(200, []),
      );
      final result = await api.lookup('/txs/$txHash', isTest: false);
      expect(result.statusCode, 404);
      expect(result.jsonObject?['status_code'], 404);
    });

    test('transport failure returns null status (unknown)', () async {
      final api = provider(
        (url, method, data) async => HttpStatusResult(null, null),
      );
      final result = await api.lookup('/blocks/latest', isTest: false);
      expect(result.statusCode, null);
    });
  });

  group('KoiosProvider.submit', () {
    final bytes = Uint8List.fromList([0, 1, 127, 128, 255]);

    test('sends raw CBOR and parses plain-text txid', () async {
      Uint8List? sent;
      final api = provider((url, method, data) async {
        expect(url, endsWith('/submittx'));
        expect(method, 'POST');
        sent = data as Uint8List;
        return HttpStatusResult(200, txHash);
      });
      expect(await api.submit(bytes, isTest: false), txHash);
      expect(sent, bytes);
    });

    test('quoted txid is unwrapped', () async {
      final api = provider(
        (url, method, data) async => HttpStatusResult(200, '"$txHash"'),
      );
      expect(await api.submit(bytes, isTest: false), txHash);
    });

    test('lost response is marked pushed, never retried', () async {
      final api = provider(
        (url, method, data) async => HttpStatusResult(null, null),
      );
      expect(
        () => api.submit(bytes, isTest: false),
        throwsA(
          isA<KoiosException>().having((e) => e.pushed, 'pushed', isTrue),
        ),
      );
    });

    test('2xx with malformed body is still marked pushed', () async {
      final api = provider(
        (url, method, data) async => HttpStatusResult(200, 'garbage'),
      );
      expect(
        () => api.submit(bytes, isTest: false),
        throwsA(
          isA<KoiosException>().having((e) => e.pushed, 'pushed', isTrue),
        ),
      );
    });
  });
}
