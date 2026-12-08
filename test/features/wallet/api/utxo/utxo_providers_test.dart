// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/utxo/providers/bch_provider.dart';
import 'package:n42_wallet/features/wallet/api/utxo/providers/doge_provider.dart';
import 'package:n42_wallet/features/wallet/api/utxo/providers/esplora_provider.dart';
import 'package:n42_wallet/features/wallet/api/utxo/utxo_index.dart';

HttpStatusResult _json(Object body) =>
    HttpStatusResult(200, jsonDecode(jsonEncode(body)));

/// Routes by exact URL; records POST bodies for broadcast assertions.
UtxoHttpFetch _fetchByUrl(
  Map<String, HttpStatusResult> byUrl, {
  List<(String, String, dynamic)>? calls,
}) {
  return (url, {required method, data, header, timeout}) async {
    calls?.add((url, method, data));
    return byUrl[url] ?? HttpStatusResult(404, {'error': 'not found'});
  };
}

void main() {
  group('EsploraProvider (BTC / LTC)', () {
    const addr = 'bc1qexample';
    final base = EsploraProvider(
      baseUrl: 'https://mempool.space/api',
      supportedCoins: const {'BTC'},
    );

    test('balance = chain + mempool funded minus spent', () async {
      final p = EsploraProvider(
        baseUrl: 'https://mempool.space/api',
        supportedCoins: const {'BTC'},
        fetch: _fetchByUrl({
          'https://mempool.space/api/address/$addr': _json({
            'chain_stats': {
              'funded_txo_sum': 28578546660337,
              'spent_txo_sum': 28578533740800,
            },
            'mempool_stats': {'funded_txo_sum': 500, 'spent_txo_sum': 200},
          }),
        }),
      );
      expect(
        await p.getBalance('BTC', addr),
        BigInt.from(28578546660337 + 500 - 28578533740800 - 200),
      );
    });

    test(
      'UTXO resolves script via tx lookup and maps to legacy shape',
      () async {
        final p = EsploraProvider(
          baseUrl: 'https://mempool.space/api',
          supportedCoins: const {'BTC'},
          fetch: _fetchByUrl({
            'https://mempool.space/api/address/$addr/utxo': _json([
              {'txid': 'tx1', 'vout': 1, 'value': 42196},
            ]),
            'https://mempool.space/api/tx/tx1': _json({
              'vout': [
                {'scriptpubkey': '0014aabb'},
                {'scriptpubkey': '76a914ccdd88ac'},
              ],
            }),
          }),
        );
        final utxos = await p.getUtxos('BTC', addr, page: 1, pageSize: 10);
        expect(utxos, hasLength(1));
        expect(utxos.first['txid'], 'tx1');
        expect(utxos.first['output_no'], 1);
        expect(utxos.first['value'], '0.00042196');
        expect(utxos.first['hex'], '76a914ccdd88ac');
      },
    );

    test(
      'UTXO page fails when a previous output script is unavailable',
      () async {
        final p = EsploraProvider(
          baseUrl: 'https://mempool.space/api',
          supportedCoins: const {'BTC'},
          fetch: _fetchByUrl({
            'https://mempool.space/api/address/$addr/utxo': _json([
              {'txid': 'tx1', 'vout': 0, 'value': 1000},
            ]),
            'https://mempool.space/api/tx/tx1': _json({'vout': []}),
          }),
        );
        await expectLater(
          p.getUtxos('BTC', addr, page: 1, pageSize: 10),
          throwsA(isA<UtxoProviderException>()),
        );
      },
    );

    test('broadcast POSTs raw text and returns txid', () async {
      final calls = <(String, String, dynamic)>[];
      final p = EsploraProvider(
        baseUrl: 'https://mempool.space/api',
        supportedCoins: const {'BTC'},
        fetch: _fetchByUrl({
          'https://mempool.space/api/tx': HttpStatusResult(
            200,
            'a' * 64 + '\n',
          ),
        }, calls: calls),
      );
      expect(await p.broadcast('BTC', 'rawhex'), 'a' * 64);
      expect(calls.single.$2, 'POST');
      expect(calls.single.$3, 'rawhex');
    });

    test('unclear broadcast acknowledgements never fall back', () async {
      const firstUrl = 'https://mempool.space/api';
      const secondUrl = 'https://backup.example/api';
      for (final response in [
        HttpStatusResult(502, 'bad gateway'),
        HttpStatusResult(200, '<html>gateway notice</html>'),
      ]) {
        final calls = <(String, String, dynamic)>[];
        final fetch = _fetchByUrl({
          '$firstUrl/tx': response,
          '$secondUrl/tx': HttpStatusResult(200, 'a' * 64),
        }, calls: calls);
        final registry = UtxoProviderRegistry(
          providers: [
            EsploraProvider(
              baseUrl: firstUrl,
              supportedCoins: const {'BTC'},
              fetch: fetch,
            ),
            EsploraProvider(
              baseUrl: secondUrl,
              supportedCoins: const {'BTC'},
              fetch: fetch,
            ),
          ],
        );

        await expectLater(
          registry.broadcast('BTC', '00'),
          throwsA(
            isA<UtxoProviderException>().having(
              (error) => error.unknownOutcome,
              'unknownOutcome',
              isTrue,
            ),
          ),
        );
        expect(calls.map((call) => call.$1), ['$firstUrl/tx']);
      }
    });

    test('id distinguishes BTC and LTC instances', () {
      expect(base.id, 'esplora-btc');
      expect(
        EsploraProvider(
          baseUrl: 'https://litecoinspace.org/api',
          supportedCoins: const {'LTC'},
        ).id,
        'esplora-ltc',
      );
    });
  });

  group('DogeProvider', () {
    const addr = 'DH5yaieqoZN36fDVciNyRueRGvGLR3mr7L';
    const dogeBase = 'https://dogechain.com/api/v1';

    test('balance converts decimal coin string to satoshi BigInt', () async {
      final p = DogeProvider(
        fetch: _fetchByUrl({
          '$dogeBase/address/balance/$addr': _json({
            'confirmed': '62235.38467666',
            'success': 1,
          }),
        }),
      );
      expect(await p.getBalance('DOGE', addr), BigInt.from(6223538467666));
    });

    test('UTXO maps dogechain fields to legacy shape', () async {
      final p = DogeProvider(
        fetch: _fetchByUrl({
          '$dogeBase/address/unspent/$addr': _json({
            'success': 1,
            'unspent_outputs': [
              {
                'script': '76a914830a7420e63d76244ff7cbd1c248e94c1446325988ac',
                'tx_hash': 'a8c9ad77',
                'tx_output_n': 0,
                'value': 100000000,
              },
            ],
          }),
        }),
      );
      final utxos = await p.getUtxos('DOGE', addr, page: 1, pageSize: 10);
      expect(utxos, hasLength(1));
      expect(utxos.first['txid'], 'a8c9ad77');
      expect(utxos.first['output_no'], 0);
      expect(utxos.first['value'], '1');
      expect(utxos.first['hex'], startsWith('76a914'));
    });

    test('tx list flattens BlockCypher txrefs to txid strings', () async {
      final p = DogeProvider(
        fetch: _fetchByUrl({
          'https://api.blockcypher.com/v1/doge/main/addrs/$addr': _json({
            'txrefs': [
              {'tx_hash': 'aa', 'value': 1},
              {'tx_hash': 'bb', 'value': 2},
            ],
          }),
        }),
      );
      final txs = await p.getTxList('DOGE', addr, page: 1, pageSize: 10);
      expect(txs, ['aa', 'bb']);
    });

    test('broadcast POSTs JSON tx to BlockCypher push', () async {
      final calls = <(String, String, dynamic)>[];
      final p = DogeProvider(
        fetch: _fetchByUrl({
          'https://api.blockcypher.com/v1/doge/main/txs/push': _json({
            'tx': {'hash': 'd' * 64},
          }),
        }, calls: calls),
      );
      expect(await p.broadcast('DOGE', 'rawhex'), 'd' * 64);
      expect(calls.single.$2, 'POST');
      expect(calls.single.$3, contains('"tx":"rawhex"'));
    });
  });

  group('BchProvider', () {
    const addr = '1BpEi6DfDAUFd7GtittLSdBeYJvcoaVggu';
    const cashAddress =
        'bitcoincash:qpm2qsznhks23z7629mms6s4cwef74vcwvy22gdx6a';
    const script = '76a91476a04053bda0a88bda5177b86a15c3b29f55987388ac';
    const base = BchProvider.baseUrl;
    final hash = 'a' * 64;

    test('balance accounts for unconfirmed spends in satoshis', () async {
      final p = BchProvider(
        fetch: _fetchByUrl({
          '$base/address/$addr/balance': _json({
            'address': cashAddress,
            'confirmed': 5593777459,
            'unconfirmed': -100,
          }),
        }),
      );
      expect(await p.getBalance('BCH', addr), BigInt.from(5593777359));
    });

    test(
      'UTXO keeps the output locking script and excludes CashTokens',
      () async {
        final utxo = {
          'txid': hash,
          'index': 0,
          'value': 10238,
          'pkscript': script,
        };
        final p = BchProvider(
          fetch: _fetchByUrl({
            '$base/address/$addr/unspent?limit=10&offset=0': _json([
              utxo,
              {
                ...utxo,
                'index': 1,
                'token': {'amount': 1},
              },
              {...utxo, 'index': 2, 'pkscript': 'ef$script'},
            ]),
          }),
        );
        final utxos = await p.getUtxos('BCH', addr, page: 1, pageSize: 10);
        expect(utxos, [
          {'txid': hash, 'output_no': 0, 'value': '0.00010238', 'hex': script},
        ]);
      },
    );

    test(
      'history pages by offset and reads confirmations from the same chain',
      () async {
        final p = BchProvider(
          fetch: _fetchByUrl({
            '$base/address/$addr/transactions?limit=10&offset=10': _json([
              {'txid': hash},
            ]),
            '$base/transaction/$hash': _json({
              'txid': hash,
              'deleted': false,
              'block': {'height': 9, 'position': 1},
            }),
            '$base/block/best?notx=true': _json({
              'height': 10,
              'mainchain': true,
            }),
          }),
        );
        expect(await p.getTxList('BCH', addr, page: 2, pageSize: 10), [hash]);
        expect(await p.getConfirmations(hash), 2);
      },
    );

    test('a mempool entry is pending and a deleted entry is unknown', () async {
      final removed = 'b' * 64;
      final p = BchProvider(
        fetch: _fetchByUrl({
          '$base/transaction/$hash': _json({
            'txid': hash,
            'deleted': false,
            'block': {'mempool': 1796723549},
          }),
          '$base/transaction/$removed': _json({
            'txid': removed,
            'deleted': true,
            'block': {'mempool': 1796723549},
          }),
        }),
      );
      expect(await p.getConfirmations(hash), 0);
      await expectLater(
        p.getConfirmations(removed),
        throwsA(isA<UtxoProviderException>()),
      );
    });

    test(
      'history maps the canonical owner back to the wallet address',
      () async {
        final p = BchProvider(
          fetch: _fetchByUrl({
            '$base/address/$addr/balance': _json({
              'address': cashAddress,
              'confirmed': 100,
              'unconfirmed': 0,
            }),
            '$base/address/$addr/transactions/full?limit=1&offset=0': _json([
              {
                'txid': hash,
                'deleted': false,
                'block': {'height': 9, 'position': 1},
                'time': 1796723549,
                'fee': 100,
                'inputs': [
                  {'txid': 'b' * 64, 'output': 0, 'value': 10338},
                ],
                'outputs': [
                  {'address': cashAddress, 'value': 10238, 'pkscript': script},
                ],
              },
            ]),
            '$base/block/best?notx=true': _json({
              'height': 10,
              'mainchain': true,
            }),
          }),
        );
        final item = (await p.getHistory(addr, start: 0, size: 1)).single;
        expect(item.confirmations, 2);
        expect(item.outputs!.single.addresses, [addr]);
        expect(item.total, 10238);
      },
    );

    test(
      'broadcast submits once and ties acknowledgement to the raw transaction',
      () async {
        const expected =
            '9a538906e6466ebd2617d321f71bc94e56056ce213d366773699e28158e00614';
        final calls = <(String, String, dynamic)>[];
        final p = BchProvider(
          fetch: _fetchByUrl({
            '$base/transactions': const HttpStatusResult(202, {
              'txid': expected,
            }),
          }, calls: calls),
        );
        expect(await p.broadcast('BCH', '00'), expected);
        expect(calls, [('$base/transactions', 'POST', '00')]);

        final wrongHash = BchProvider(
          fetch: _fetchByUrl({
            '$base/transactions': HttpStatusResult(202, {'txid': hash}),
          }),
        );
        await expectLater(
          wrongHash.broadcast('BCH', '00'),
          throwsA(
            isA<UtxoProviderException>().having(
              (e) => e.unknownOutcome,
              'unknown outcome',
              isTrue,
            ),
          ),
        );
      },
    );
  });
}
