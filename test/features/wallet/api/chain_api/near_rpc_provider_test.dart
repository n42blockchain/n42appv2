import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/near_rpc_provider.dart';

void main() {
  setUp(() => NearRpcProvider.resetBreakerForTest());

  const urls = ['https://node-a', 'https://node-b', 'https://node-c'];

  NearRpcProvider provider(
    Future<HttpStatusResult> Function(String url) respond, {
    DateTime Function()? now,
    bool? enableBreaker = false,
  }) {
    return NearRpcProvider(
      mainnetUrls: urls,
      testnetUrls: urls,
      enableBreaker: enableBreaker,
      now: now,
      fetch: (url, {required method, data, header, timeout}) => respond(url),
    );
  }

  test('uses the first healthy endpoint', () async {
    final called = <String>[];
    final p = provider((url) async {
      called.add(url);
      return HttpStatusResult(200, {
        'result': {'amount': '42'},
      });
    });
    final r = await p.call({'method': 'query'}, isTest: false);
    expect(r.hasResult, isTrue);
    expect(r.endpointUsed, urls[0]);
    expect(called, [urls[0]]);
  });

  test('falls back to next endpoint on HTTP error', () async {
    final called = <String>[];
    final p = provider((url) async {
      called.add(url);
      if (url == urls[0]) return const HttpStatusResult(500, null);
      return HttpStatusResult(200, {
        'result': {'amount': '42'},
      });
    });
    final r = await p.call({'method': 'query'}, isTest: false);
    expect(r.hasResult, isTrue);
    expect(r.endpointUsed, urls[1]);
    expect(called, [urls[0], urls[1]]);
  });

  test('falls back on transport exception', () async {
    final called = <String>[];
    final p = provider((url) async {
      called.add(url);
      if (url == urls[0]) throw 'socket closed';
      return HttpStatusResult(200, {
        'result': {'amount': '42'},
      });
    });
    final r = await p.call({'method': 'query'}, isTest: false);
    expect(r.hasResult, isTrue);
    expect(r.endpointUsed, urls[1]);
    expect(called, [urls[0], urls[1]]);
  });

  test(
    'a JSON-RPC error is returned as a business answer, no fallback',
    () async {
      final called = <String>[];
      final p = provider((url) async {
        called.add(url);
        return HttpStatusResult(200, {
          'error': {'name': 'HANDLER_ERROR'},
        });
      });
      final r = await p.call({'method': 'query'}, isTest: false);
      expect(r.transportFailed, isFalse);
      expect(r.error, isNotNull);
      expect(r.hasResult, isFalse);
      // Business error must not fan out to other nodes.
      expect(called, [urls[0]]);
    },
  );

  test('every endpoint failing transport => transportFailed', () async {
    final p = provider((url) async => const HttpStatusResult(null, null));
    final r = await p.call({'method': 'query'}, isTest: false);
    expect(r.transportFailed, isTrue);
    expect(r.response, isNull);
  });

  test(
    'breaker cools down an endpoint after 3 failures and skips it',
    () async {
      var now = DateTime(2026, 1, 1);
      final called = <String>[];
      // Breaker on; node-a always fails, node-b is healthy.
      final p = provider(
        (url) async {
          called.add(url);
          if (url == urls[0]) return const HttpStatusResult(500, null);
          return HttpStatusResult(200, {
            'result': {'amount': '42'},
          });
        },
        now: () => now,
        enableBreaker: true,
      );
      for (var i = 0; i < 3; i++) {
        final r = await p.call({'method': 'query'}, isTest: false);
        expect(r.endpointUsed, urls[1]);
      }
      // node-a now has 3 failures -> cooling down. Advance but stay in window.
      called.clear();
      now = now.add(const Duration(seconds: 30));
      final r = await p.call({'method': 'query'}, isTest: false);
      expect(r.endpointUsed, urls[1]);
      expect(called, [urls[1]], reason: 'cooling node-a must be skipped');
      // After the cooldown elapses node-a is tried again.
      called.clear();
      now = now.add(const Duration(seconds: 40));
      await p.call({'method': 'query'}, isTest: false);
      expect(called.first, urls[0]);
    },
  );
}
