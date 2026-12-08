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
    const dogeBase = 'https://dogechain.info/api/v1';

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
    const script = '76a91476a04053bda0a88bda5177b86a15c3b29f55987388ac';
    const dashBase = 'https://api.blockchair.com/bitcoin-cash';

    test('balance uses integer balance satoshis', () async {
      final p = BchProvider(
        fetch: _fetchByUrl({
          '$dashBase/dashboards/address/$addr': _json({
            'data': {
              addr: {
                'address': {'balance': 5593777459},
              },
            },
          }),
        }),
      );
      expect(await p.getBalance('BCH', addr), BigInt.from(5593777459));
    });

    test('UTXO uses address script_hex for every output', () async {
      final p = BchProvider(
        fetch: _fetchByUrl({
          '$dashBase/dashboards/address/$addr?state=utxo': _json({
            'data': {
              addr: {
                'address': {'balance': 100, 'script_hex': script},
                'utxo': [
                  {'transaction_hash': 'txhash', 'index': 0, 'value': 10238},
                ],
              },
            },
          }),
        }),
      );
      final utxos = await p.getUtxos('BCH', addr, page: 1, pageSize: 10);
      expect(utxos, hasLength(1));
      expect(utxos.first['txid'], 'txhash');
      expect(utxos.first['output_no'], 0);
      expect(utxos.first['value'], '0.00010238');
      expect(utxos.first['hex'], script);
    });

    test('tx list returns txid strings', () async {
      final p = BchProvider(
        fetch: _fetchByUrl({
          '$dashBase/dashboards/address/$addr': _json({
            'data': {
              addr: {
                'address': {},
                'transactions': ['tx1', 'tx2'],
              },
            },
          }),
        }),
      );
      expect(await p.getTxList('BCH', addr, page: 1, pageSize: 10), [
        'tx1',
        'tx2',
      ]);
    });

    test(
      'broadcast returns Tatum RPC result and rejects JSON-RPC errors',
      () async {
        final p = BchProvider(
          fetch: _fetchByUrl({
            'https://bitcoin-cash-mainnet.gateway.tatum.io': _json({
              'result': 'b' * 64,
            }),
          }),
        );
        expect(await p.broadcast('BCH', 'rawhex'), 'b' * 64);

        final failing = BchProvider(
          fetch: _fetchByUrl({
            'https://bitcoin-cash-mainnet.gateway.tatum.io': _json({
              'error': {'code': -22, 'message': 'TX decode failed'},
            }),
          }),
        );
        await expectLater(
          failing.broadcast('BCH', '00'),
          throwsA(isA<UtxoProviderException>()),
        );
      },
    );
  });
}
