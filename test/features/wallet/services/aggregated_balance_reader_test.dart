import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:n42_wallet/features/wallet/models/aggregated_token.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/toncenter_queue.dart';
import 'package:n42_wallet/features/wallet/services/aggregated_balance_reader.dart';
import 'package:n42_wallet/features/wallet/utils/chain/ton_address.dart';

void main() {
  final eth = AggregatedTokens.usdt.chains.first;
  final sol = AggregatedTokens.usdc.chains.firstWhere((c) => c.rules == 'SPL');
  final trx = AggregatedTokens.usdt.chains.firstWhere(
    (c) => c.rules == 'TRC20',
  );
  const address = '0x0000000000000000000000000000000000000001';
  Map<String, dynamic> account(String id, String amount) => {
    'pubkey': id,
    'account': {
      'data': {
        'parsed': {
          'info': {
            'owner': 'owner',
            'mint': sol.contract,
            'tokenAmount': {'amount': amount, 'decimals': sol.decimals},
          },
        },
      },
    },
  };

  test('a stale RPC answer cannot replace a balance with zero', () async {
    final reader = AggregatedBalanceReader(
      clientFactory: () => MockClient(
        (_) async =>
            http.Response('{"jsonrpc":"2.0","id":1,"result":"0x0"}', 200),
      ),
    );
    expect(await reader.read(eth, address), BigInt.zero);
    await expectLater(reader.read(eth, address), throwsFormatException);
  });

  test('an uncorrelated empty SPL reply is unavailable, not zero', () async {
    final reader = AggregatedBalanceReader(
      clientFactory: () => MockClient(
        (_) async => http.Response('{"result":{"value":[]}}', 200),
      ),
    );
    await expectLater(reader.read(sol, 'owner'), throwsFormatException);
  });

  test('ERC20 uses exact ABI owner word and returns integer above double precision', () async {
    final reader = AggregatedBalanceReader(
      clientFactory: () => MockClient((request) async {
        final body = jsonDecode(request.body);
        expect(body['method'], 'eth_call');
        expect(body['params'][0]['to'], eth.contract);
        expect(body['params'][0]['data'], '0x70a08231${'1'.padLeft(64, '0')}');
        return http.Response(
          jsonEncode({'jsonrpc': '2.0', 'id': 1, 'result': '0x20000000000001'}),
          200,
        );
      }),
    );
    expect(await reader.read(eth, address), BigInt.parse('9007199254740993'));
  });

  for (final payload in [
    null,
    {},
    {
      'error': {'code': -1},
    },
    {'result': '0x'},
    {'result': '-1'},
    {'result': '0x1${'0' * 64}'},
  ]) {
    test('invalid ERC20 payload fails: $payload', () async {
      final reader = AggregatedBalanceReader(
        clientFactory: () => MockClient(
          (_) async => http.Response(
            jsonEncode(
              payload is Map
                  ? {'jsonrpc': '2.0', 'id': 1, ...payload}
                  : payload,
            ),
            200,
          ),
        ),
      );
      await expectLater(reader.read(eth, address), throwsFormatException);
    });
  }
  test('ERC20 accepts the maximum uint256 balance exactly', () async {
    final reader = AggregatedBalanceReader(
      clientFactory: () => MockClient(
        (_) async => http.Response(
          jsonEncode({'jsonrpc': '2.0', 'id': 1, 'result': '0x${'f' * 64}'}),
          200,
        ),
      ),
    );
    expect(await reader.read(eth, address), (BigInt.one << 256) - BigInt.one);
  });

  test('HTTP error with plausible balance is still rejected', () async {
    final reader = AggregatedBalanceReader(
      clientFactory: () => MockClient(
        (_) async =>
            http.Response('{"jsonrpc":"2.0","id":1,"result":"0x01"}', 503),
      ),
    );
    await expectLater(reader.read(eth, address), throwsFormatException);
    await expectLater(reader.read(eth, 'wrong'), throwsFormatException);
  });
  test('SPL sums all mint accounts rather than only the first', () async {
    final reader = AggregatedBalanceReader(
      clientFactory: () => MockClient((request) async {
        final body = jsonDecode(request.body);
        expect(body['params'][1], {'mint': sol.contract});
        return http.Response(
          jsonEncode({
            'jsonrpc': '2.0',
            'id': 1,
            'result': {
              'value': [account('a', '12'), account('b', '9007199254740993')],
            },
          }),
          200,
        );
      }),
    );
    expect(await reader.read(sol, 'owner'), BigInt.parse('9007199254741005'));
  });
  test('SPL empty account list is genuine zero', () async {
    final reader = AggregatedBalanceReader(
      clientFactory: () => MockClient(
        (_) async => http.Response(
          '{"jsonrpc":"2.0","id":1,"result":{"value":[]}}',
          200,
        ),
      ),
    );
    expect(await reader.read(sol, 'owner'), BigInt.zero);
  });
  for (final invalid in ['mint', 'owner', 'decimals', 'amount', 'duplicate']) {
    test('SPL rejects $invalid mismatch without reporting zero', () async {
      final row = account('a', '12');
      final info = row['account']['data']['parsed']['info'];
      if (invalid == 'mint' || invalid == 'owner') info[invalid] = 'other';
      if (invalid == 'decimals') info['tokenAmount']['decimals'] = 18;
      if (invalid == 'amount') info['tokenAmount']['amount'] = '-1';
      final reader = AggregatedBalanceReader(
        clientFactory: () => MockClient(
          (_) async => http.Response(
            jsonEncode({
              'jsonrpc': '2.0',
              'id': 1,
              'result': {
                'value': [row, if (invalid == 'duplicate') row],
              },
            }),
            200,
          ),
        ),
      );
      await expectLater(reader.read(sol, 'owner'), throwsFormatException);
    });
  }
  test(
    'TRON decodes and verifies Base58Check then removes the network byte',
    () async {
      final reader = AggregatedBalanceReader(
        clientFactory: () => MockClient((request) async {
          final body = jsonDecode(request.body);
          expect(request.url.path, '/wallet/triggerconstantcontract');
          expect(body['visible'], isTrue);
          expect(
            body['parameter'],
            '000000000000000000000000977c20977f412c2a1aa4ef3d49fee5ec4c31cdfb',
          );
          return http.Response(
            jsonEncode({
              'result': {'result': true},
              'constant_result': ['2a'.padLeft(64, '0')],
            }),
            200,
          );
        }),
      );
      expect(
        await reader.read(trx, 'TPnBjYQEMo4Yd4866KCzXdi4a169KGd63n'),
        BigInt.from(42),
      );
      await expectLater(
        reader.read(trx, 'TPnBjYQEMo4Yd4866KCzXdi4a169KGd63m'),
        throwsFormatException,
      );
    },
  );
  test('TRON execution failure cannot become a zero balance', () async {
    final reader = AggregatedBalanceReader(
      clientFactory: () => MockClient(
        (_) async => http.Response(
          '{"result":{"result":false},"constant_result":[]}',
          200,
        ),
      ),
    );
    await expectLater(
      reader.read(trx, 'TPnBjYQEMo4Yd4866KCzXdi4a169KGd63n'),
      throwsFormatException,
    );
  });

  group('USDT on TON (jetton)', () {
    final ton = AggregatedTokens.usdt.chains.firstWhere(
      (c) => c.rules == 'Jetton',
    );
    // Valid owner address (CRC) for the 0xAA..AA account.
    final ownerRaw = '0:${'aa' * 32}';
    late String ownerFriendly;
    TonCenterQueue noWait() => TonCenterQueue(delay: (_) async {});
    setUpAll(() {
      // Built from the raw form so the checksum is correct.
      ownerFriendly = _friendly(ownerRaw);
    });

    test(
      'reads balance from the owner jetton wallet for the USDT master',
      () async {
        final reader = AggregatedBalanceReader(
          tonQueue: noWait(),
          clientFactory: () => MockClient((request) async {
            expect(request.url.path, endsWith('/jetton/wallets'));
            expect(request.url.queryParameters['owner_address'], ownerFriendly);
            expect(request.url.queryParameters['jetton_address'], ton.contract);
            return http.Response(
              jsonEncode({
                'jetton_wallets': [
                  {
                    'address': '0:${'bb' * 32}',
                    'balance': '2500000',
                    'owner': ownerRaw.toUpperCase(),
                    'jetton': '0:B113A994B5024A16719F69139328EB759596C38A25F59028B146FECDC3621DFE',
                  },
                ],
              }),
              200,
            );
          }),
        );
        expect(await reader.read(ton, ownerFriendly), BigInt.from(2500000));
      },
    );

    test('no jetton wallet yet is a real zero', () async {
      final reader = AggregatedBalanceReader(
        tonQueue: noWait(),
        clientFactory: () => MockClient(
          (_) async => http.Response('{"jetton_wallets":[]}', 200),
        ),
      );
      expect(await reader.read(ton, ownerFriendly), BigInt.zero);
    });

    test('a foreign jetton or HTTP error is never read as zero', () async {
      final foreign = AggregatedBalanceReader(
        tonQueue: noWait(),
        clientFactory: () => MockClient(
          (_) async => http.Response(
            jsonEncode({
              'jetton_wallets': [
                {
                  'address': '0:${'bb' * 32}',
                  'balance': '9',
                  'owner': ownerRaw,
                  'jetton': '0:${'cc' * 32}',
                },
              ],
            }),
            200,
          ),
        ),
      );
      await expectLater(
        foreign.read(ton, ownerFriendly),
        throwsFormatException,
      );
      final down = AggregatedBalanceReader(
        tonQueue: noWait(),
        clientFactory: () => MockClient(
          (_) async => http.Response('{"jetton_wallets":[]}', 503),
        ),
      );
      await expectLater(down.read(ton, ownerFriendly), throwsFormatException);
    });

    test('a 429 is retried through the queue', () async {
      var calls = 0;
      final reader = AggregatedBalanceReader(
        tonQueue: noWait(),
        clientFactory: () => MockClient((_) async {
          calls++;
          if (calls == 1) {
            return http.Response('{"ok":false,"code":429}', 429);
          }
          return http.Response('{"jetton_wallets":[]}', 200);
        }),
      );
      expect(await reader.read(ton, ownerFriendly), BigInt.zero);
      expect(calls, 2);
    });
  });
}

String _friendly(String raw) =>
    TonAddress.tryParse(raw)!.friendly(bounceable: false);
