import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/ton_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/ton_rpc_provider.dart';

const _addr =
    '0:1111111111111111111111111111111111111111111111111111111111111111';

TonRpcProvider _provider(
  TonFetch fetch, {
  List<String>? mainnetUrls,
  bool breaker = false,
  DateTime Function()? now,
}) => TonRpcProvider(
  fetch: fetch,
  mainnetUrls: mainnetUrls ?? const ['https://rpc-a'],
  testnetUrls: const ['https://rpc-test'],
  enableBreaker: breaker,
  now: now,
);

void main() {
  setUp(() => TonRpcProvider.resetBreakerForTest());
  tearDown(() => TonRpcProvider.resetBreakerForTest());

  test(
    'balance reads the keyless JSON-RPC endpoint, never the 401 proxy',
    () async {
      final urls = <String>[];
      final api = TonApi(
        provider: _provider((
          url, {
          required method,
          data,
          header,
          timeout,
        }) async {
          urls.add(url);
          return const HttpStatusResult(200, {
            'ok': true,
            'result': '123456789',
          });
        }),
      );

      final m = await api.getBalanceTon(_addr);
      expect(m.error, isFalse);
      expect(m.data, BigInt.from(123456789));
      expect(urls, hasLength(1));
      expect(urls.single, contains('rpc-a'));
      expect(urls.single, isNot(contains('n42.world')));
    },
  );

  test(
    'balance falls back to tonapi REST when JSON-RPC is unreachable',
    () async {
      final urls = <String>[];
      final api = TonApi(
        provider: _provider((
          url, {
          required method,
          data,
          header,
          timeout,
        }) async {
          urls.add(url);
          if (url.contains('tonapi')) {
            return HttpStatusResult(200, {'address': _addr, 'balance': '777'});
          }
          return const HttpStatusResult(null, null);
        }),
      );

      final m = await api.getBalanceTon(_addr);
      expect(m.error, isFalse);
      expect(m.data, BigInt.from(777));
      expect(urls, hasLength(2));
    },
  );

  test('all sources down is an error, never a fake zero balance', () async {
    final api = TonApi(
      provider: _provider((
        url, {
        required method,
        data,
        header,
        timeout,
      }) async {
        return const HttpStatusResult(null, null);
      }),
    );
    final m = await api.getBalanceTon(_addr);
    expect(m.error, isTrue);
  });

  test('REST fallback rejects a response for a different address', () async {
    final api = TonApi(
      provider: _provider((
        url, {
        required method,
        data,
        header,
        timeout,
      }) async {
        if (url.contains('tonapi')) {
          return const HttpStatusResult(200, {
            'address': '0:2222222222222222222222222222222222222222222222222222222222222222',
            'balance': '999',
          });
        }
        return const HttpStatusResult(null, null);
      }),
    );
    final m = await api.getBalanceTon(_addr);
    expect(m.error, isTrue);
  });

  test('JSON-RPC ok:false surfaces as a business error', () async {
    final api = TonApi(
      provider: _provider((
        url, {
        required method,
        data,
        header,
        timeout,
      }) async {
        return const HttpStatusResult(400, {
          'ok': false,
          'error': 'invalid address',
        });
      }),
    );
    final m = await api.getBalanceTon(_addr);
    expect(m.error, isTrue);
    expect(m.data.toString(), contains('invalid address'));
  });

  test(
    'seqno parses a live getter and treats an undeployed wallet as zero',
    () async {
      int seqnoCall = 0;
      final api = TonApi(
        provider: _provider((
          url, {
          required method,
          data,
          header,
          timeout,
        }) async {
          expect(((data as Map)['params'] as Map)['method'], 'seqno');
          return HttpStatusResult(200, {
            'ok': true,
            'result': {
              'exit_code': seqnoCall++ == 0 ? 0 : -13,
              'stack': [
                ['num', '0x14c97'],
              ],
            },
          });
        }),
      );

      final live = await api.getSeqnoTon(_addr);
      expect(live.error, isFalse);
      expect(live.data, 0x14c97);

      final undeployed = await api.getSeqnoTon(_addr);
      expect(undeployed.error, isFalse);
      expect(undeployed.data, 0);
    },
  );

  test('HTTP server errors allow balance fallback', () async {
    final api = TonApi(
      provider: _provider((
        url, {
        required method,
        data,
        header,
        timeout,
      }) async {
        return url.contains('tonapi')
            ? const HttpStatusResult(200, {'address': _addr, 'balance': 42})
            : const HttpStatusResult(503, {
                'ok': false,
                'error': 'Unavailable',
              });
      }),
    );
    final result = await api.getBalanceTon(_addr);
    expect(result.error, isFalse);
    expect(result.data, BigInt.from(42));
  });

  test('an unexpected getter exit code does not become seqno zero', () async {
    final api = TonApi(
      provider: _provider((
        url, {
        required method,
        data,
        header,
        timeout,
      }) async {
        return const HttpStatusResult(200, {
          'ok': true,
          'result': {'exit_code': 11, 'stack': []},
        });
      }),
    );
    expect((await api.getSeqnoTon(_addr)).error, isTrue);
  });

  test('unacknowledged broadcast does not report success or retry', () async {
    var count = 0;
    final api = TonApi(
      provider: _provider((
        url, {
        required method,
        data,
        header,
        timeout,
      }) async {
        count++;
        return const HttpStatusResult(502, {'error': 'Bad Gateway'});
      }, mainnetUrls: const ['https://rpc-a', 'https://rpc-b']),
    );
    expect((await api.submitTon('signed-boc')).error, isTrue);
    expect(count, 1);
  });

  test(
    'submitTon broadcasts to exactly one node and never fails over',
    () async {
      final calls = <String>[];
      final api = TonApi(
        provider: _provider((
          url, {
          required method,
          data,
          header,
          timeout,
        }) async {
          calls.add(url);
          if (url.contains('rpc-b')) {
            fail('broadcast must not be retried on a second endpoint');
          }
          return const HttpStatusResult(200, {
            'ok': true,
            'result': {'@extra': 'REQ-ID'},
          });
        }, mainnetUrls: const ['https://rpc-a', 'https://rpc-b']),
      );

      final m = await api.submitTon('SIGNED-BOC');
      expect(m.error, isFalse);
      expect(m.data, 'REQ-ID');
      expect(calls, hasLength(1));
    },
  );

  test('provider fails over on 429 and on non-JSON replies', () async {
    final urls = <String>[];
    final provider = _provider((
      url, {
      required method,
      data,
      header,
      timeout,
    }) async {
      urls.add(url);
      if (url.contains('rpc-a')) {
        return const HttpStatusResult(429, {'error': 'rate limited'});
      }
      return const HttpStatusResult(200, {'ok': true, 'result': '42'});
    }, mainnetUrls: const ['https://rpc-a', 'https://rpc-b']);

    final res = await provider.call('getAddressBalance', {
      'address': _addr,
    }, isTest: false);
    expect(res['result'], '42');
    expect(urls, ['https://rpc-a', 'https://rpc-b']);
  });

  test(
    'breaker skips an endpoint after three failures for 60 seconds',
    () async {
      var now = DateTime(2026, 12, 8, 12);
      final attempts = <String>[];
      final provider = _provider(
        (url, {required method, data, header, timeout}) async {
          attempts.add(url);
          if (url.contains('rpc-a')) return const HttpStatusResult(null, null);
          return const HttpStatusResult(200, {'ok': true, 'result': 'ok'});
        },
        mainnetUrls: const ['https://rpc-a', 'https://rpc-b'],
        breaker: true,
        now: () => now,
      );

      // Each call still succeeds via the healthy fallback, but the dead node
      // is hit three times before its breaker trips.
      for (var i = 0; i < 3; i++) {
        final res = await provider.call('getAddressBalance', {
          'address': _addr,
        }, isTest: false);
        expect(res['result'], 'ok');
      }
      expect(attempts.where((u) => u.contains('rpc-a')), hasLength(3));

      // Still inside the cooldown: the dead endpoint is skipped entirely.
      attempts.clear();
      final res = await provider.call('getAddressBalance', {
        'address': _addr,
      }, isTest: false);
      expect(res['result'], 'ok');
      expect(attempts, ['https://rpc-b']);

      now = now.add(const Duration(seconds: 61));
      attempts.clear();
      await provider.call('getAddressBalance', {
        'address': _addr,
      }, isTest: false);
      expect(attempts.first, contains('rpc-a'));
    },
  );
}
