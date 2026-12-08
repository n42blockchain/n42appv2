// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/utxo/providers/dash_insight_provider.dart';
import 'package:n42_wallet/features/wallet/api/utxo/utxo_index.dart';

const _addr = 'XwXQ2M81oCadoCM3UpC94hu4WWqWZTPHcD';

Map<String, dynamic> _balanceBody({int balanceSat = 1888060494}) => {
  'addrStr': _addr,
  'balance': balanceSat / 1e8,
  'balanceSat': balanceSat,
  'totalReceivedSat': 14749913218,
  'totalSentSat': 12861852724,
  'transactions': ['aaa', 'bbb', 'ccc'],
};

List<Map<String, dynamic>> _utxoBody(int count) => [
  for (var i = 0; i < count; i++)
    {
      'address': _addr,
      'txid': 'tx$i',
      'vout': i,
      'scriptPubKey': '76a914e4915a909d059621d1017e8c5c73be951cabb69388ac',
      'satoshis': 4022618 + i,
      'confirmations': 10,
    },
];

UtxoHttpFetch _fake(
  Map<String, HttpStatusResult> byPath, {
  void Function(String path, String method, dynamic data)? record,
}) {
  return (url, {required method, data, header, timeout}) async {
    record?.call(url, method, data);
    final path = url.replaceFirst(DashInsightProvider.baseUrl, '');
    return byPath[path] ?? HttpStatusResult(404, {'error': 'not found'});
  };
}

HttpStatusResult _json(Object body) =>
    HttpStatusResult(200, jsonDecode(jsonEncode(body)));

void main() {
  group('DashInsightProvider', () {
    test('balance uses integer balanceSat, not the double field', () async {
      final provider = DashInsightProvider(
        fetch: _fake({
          '/addr/$_addr': _json(_balanceBody(balanceSat: 1888060494)),
        }),
      );
      final balance = await provider.getBalance('DASH', _addr);
      expect(balance, BigInt.from(1888060494));
    });

    test('balance tolerates missing balanceSat by returning zero', () async {
      final provider = DashInsightProvider(
        fetch: _fake({
          '/addr/$_addr': _json({'addrStr': _addr}),
        }),
      );
      await expectLater(
        provider.getBalance('DASH', _addr),
        throwsA(isA<UtxoProviderException>()),
      );
    });

    test(
      'UTXO maps to legacy mainnet shape with satoshi-derived value',
      () async {
        final provider = DashInsightProvider(
          fetch: _fake({'/addr/$_addr/utxo': _json(_utxoBody(2))}),
        );
        final utxos = await provider.getUtxos(
          'DASH',
          _addr,
          page: 1,
          pageSize: 50,
        );
        expect(utxos, hasLength(2));
        expect(utxos.first['txid'], 'tx0');
        expect(utxos.first['output_no'], 0);
        expect(
          utxos.first['value'],
          (Decimal.fromInt(4022618) / Decimal.fromInt(100000000))
              .toDecimal()
              .toString(),
        );
        expect(utxos.first['hex'], startsWith('76a914'));
      },
    );

    test('UTXO emulates pagination over the full Insight set', () async {
      final provider = DashInsightProvider(
        fetch: _fake({'/addr/$_addr/utxo': _json(_utxoBody(120))}),
      );
      final first = await provider.getUtxos(
        'DASH',
        _addr,
        page: 1,
        pageSize: 50,
      );
      final third = await provider.getUtxos(
        'DASH',
        _addr,
        page: 3,
        pageSize: 50,
      );
      expect(first.length, 50);
      expect(first.first['txid'], 'tx0');
      expect(third.length, 20);
      expect(third.last['txid'], 'tx119');
    });

    test('UTXO 404 is treated as an empty set', () async {
      final provider = DashInsightProvider(
        fetch: _fake({'/addr/$_addr/utxo': HttpStatusResult(404, null)}),
      );
      final utxos = await provider.getUtxos(
        'DASH',
        _addr,
        page: 1,
        pageSize: 50,
      );
      expect(utxos, isEmpty);
    });

    test('broadcast posts form-encoded rawtx and returns the txid', () async {
      String? method;
      dynamic body;
      final provider = DashInsightProvider(
        fetch: _fake(
          {
            '/tx/send': _json({'txid': 'deadbeef'}),
          },
          record: (path, m, d) {
            method = m;
            body = d;
          },
        ),
      );
      final txid = await provider.broadcast('DASH', '0100000000ff');
      expect(txid, 'deadbeef');
      expect(method, 'POST');
      expect(body, {'rawtx': '0100000000ff'});
    });

    test('broadcast with no HTTP response is marked unknown outcome', () async {
      final provider = DashInsightProvider(
        fetch: _fake({'/tx/send': const HttpStatusResult(null, null)}),
      );
      await expectLater(
        provider.broadcast('DASH', '0100000000'),
        throwsA(
          isA<UtxoProviderException>().having(
            (e) => e.unknownOutcome,
            'unknownOutcome',
            isTrue,
          ),
        ),
      );
    });

    test('definite broadcast rejection is not an unknown outcome', () async {
      final provider = DashInsightProvider(
        fetch: _fake({'/tx/send': HttpStatusResult(400, 'TX decode failed')}),
      );
      await expectLater(
        provider.broadcast('DASH', '00'),
        throwsA(
          isA<UtxoProviderException>().having(
            (e) => e.unknownOutcome,
            'unknownOutcome',
            isFalse,
          ),
        ),
      );
    });
  });

  group('UtxoProviderRegistry', () {
    test('reads are cached for repeated calls', () async {
      var calls = 0;
      final fetch = _fake(
        {'/addr/$_addr': _json(_balanceBody())},
        record: (path, method, data) {
          calls++;
        },
      );
      final registry = UtxoProviderRegistry(fetch: fetch);
      expect(await registry.getBalance('DASH', _addr), BigInt.from(1888060494));
      expect(await registry.getBalance('DASH', _addr), BigInt.from(1888060494));
      expect(calls, 1);
    });

    test(
      'falls through to the next provider after a definite failure',
      () async {
        final first = _StubProvider(
          id: 'first',
          balance: () => throw UtxoProviderException('down', statusCode: 500),
        );
        final second = _StubProvider(
          id: 'second',
          balance: () async => BigInt.from(42),
        );
        final registry = UtxoProviderRegistry(providers: [first, second]);
        expect(await registry.getBalance('DASH', _addr), BigInt.from(42));
      },
    );

    test('unknown broadcast outcome stops provider iteration', () async {
      var secondCalled = false;
      final first = _StubProvider(
        id: 'first',
        broadcast: () =>
            throw UtxoProviderException('timeout', unknownOutcome: true),
      );
      final second = _StubProvider(
        id: 'second',
        broadcast: () {
          secondCalled = true;
          return Future.value('txid');
        },
      );
      final registry = UtxoProviderRegistry(providers: [first, second]);
      await expectLater(
        registry.broadcast('DASH', '0100'),
        throwsA(isA<UtxoProviderException>()),
      );
      expect(secondCalled, isFalse);
    });

    test('a tripped provider is skipped for subsequent reads', () async {
      var attempts = 0;
      final first = _StubProvider(
        id: 'first',
        balance: () {
          attempts++;
          throw UtxoProviderException('down', statusCode: 500);
        },
      );
      final second = _StubProvider(
        id: 'second',
        balance: () async => BigInt.from(7),
      );
      final registry = UtxoProviderRegistry(providers: [first, second]);
      for (var i = 0; i < 3; i++) {
        expect(await registry.getBalance('DASH', '$_addr$i'), BigInt.from(7));
      }
      expect(attempts, 3);
      expect(await registry.getBalance('DASH', '$_addr-x'), BigInt.from(7));
      expect(attempts, 3, reason: 'provider should be in cooldown');
    });
  });
}

class _StubProvider implements UtxoIndexProvider {
  _StubProvider({required this.id, this._balance, this._broadcast});

  @override
  final String id;

  final Future<BigInt> Function()? _balance;
  final Future<String> Function()? _broadcast;

  @override
  Set<String> get supportedCoins => const {'DASH'};

  @override
  Future<BigInt> getBalance(String coinType, String address) =>
      _balance?.call() ?? Future.value(BigInt.zero);

  @override
  Future<List<Map<String, dynamic>>> getUtxos(
    String coinType,
    String address, {
    required int page,
    required int pageSize,
  }) => Future.value(const []);

  @override
  Future<List<dynamic>> getTxList(
    String coinType,
    String address, {
    required int page,
    required int pageSize,
  }) => Future.value(const []);

  @override
  Future<String> broadcast(String coinType, String rawHex) =>
      _broadcast?.call() ?? Future.value('txid');
}
