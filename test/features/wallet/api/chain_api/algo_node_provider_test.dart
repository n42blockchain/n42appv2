import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/algo_node_provider.dart';

/// A scripted transport: maps URL substring -> result. Unknown URLs count and
/// fail so tests can assert which nodes were attempted.
AlgoFetch scriptedFetch(
  Map<String, HttpStatusResult> responses,
  List<String> calls,
) {
  return (String url, {required String method, data, header, timeout}) async {
    calls.add(url);
    for (final entry in responses.entries) {
      if (url.contains(entry.key)) return entry.value;
    }
    return const HttpStatusResult(null, null);
  };
}

void main() {
  setUp(() => AlgoNodeProvider.resetBreakerForTest());
  tearDown(() => AlgoNodeProvider.resetBreakerForTest());

  group('AlgoNodeProvider.get', () {
    test('returns the first healthy node response', () async {
      final calls = <String>[];
      final provider = AlgoNodeProvider(
        fetch: scriptedFetch({
          'algonode.cloud': const HttpStatusResult(200, {
            'amount': 42,
            'min-balance': 10,
          }),
        }, calls),
      );
      final r = await provider.get('v2/accounts/X', isTest: false);
      expect(r.statusCode, 200);
      expect(r.jsonObject!['amount'], 42);
      expect(calls.length, 1);
      expect(calls.first, contains('mainnet-api.algonode.cloud'));
    });

    test('fails over to second node on transport failure', () async {
      final calls = <String>[];
      final provider = AlgoNodeProvider(
        fetch: scriptedFetch({
          'algonode.cloud': const HttpStatusResult(null, null),
          'nodely.dev': const HttpStatusResult(200, {'amount': 7}),
        }, calls),
      );
      final r = await provider.get('v2/accounts/X', isTest: false);
      expect(r.statusCode, 200);
      expect(r.jsonObject!['amount'], 7);
      expect(calls.length, 2);
      expect(calls[1], contains('nodely.dev'));
    });

    test(
      '200 with HTML body is treated as a dead node (legacy parked domain)',
      () async {
        final calls = <String>[];
        final provider = AlgoNodeProvider(
          fetch: scriptedFetch({
            'algonode.cloud': const HttpStatusResult(
              200,
              '<html>parked</html>',
            ),
            'nodely.dev': const HttpStatusResult(200, {'amount': 9}),
          }, calls),
        );
        final r = await provider.get('v2/accounts/X', isTest: false);
        expect(r.statusCode, 200);
        expect(r.jsonObject!['amount'], 9);
        expect(calls.length, 2);
      },
    );

    test('definite 404 is returned untouched (no failover)', () async {
      final calls = <String>[];
      final provider = AlgoNodeProvider(
        fetch: scriptedFetch({
          'algonode.cloud': const HttpStatusResult(404, {
            'message': 'no asset',
          }),
        }, calls),
      );
      final r = await provider.get('v2/accounts/X/assets/1', isTest: false);
      expect(r.statusCode, 404);
      expect(calls.length, 1);
    });

    test('throws when all nodes fail', () async {
      AlgoNodeProvider.resetBreakerForTest();
      final calls = <String>[];
      final provider = AlgoNodeProvider(fetch: scriptedFetch({}, calls));
      expect(
        () => provider.get('v2/accounts/X', isTest: false),
        throwsA(isA<AlgoNodeException>()),
      );
      expect(calls, isNotEmpty);
      expect(calls.every((u) => u.contains('mainnet')), isTrue);
    });

    test('uses testnet nodes when isTest', () async {
      final calls = <String>[];
      final provider = AlgoNodeProvider(
        fetch: scriptedFetch({
          'testnet-api.algonode.cloud': const HttpStatusResult(200, {}),
        }, calls),
      );
      await provider.get('v2/transactions/params', isTest: true);
      expect(calls.first, contains('testnet-api.algonode.cloud'));
    });

    test('cooling-down node is skipped', () async {
      var now = DateTime(2026, 1, 1);
      final calls = <String>[];
      final provider = AlgoNodeProvider(
        now: () => now,
        fetch: scriptedFetch({
          'algonode.cloud': const HttpStatusResult(null, null),
          'nodely.dev': const HttpStatusResult(200, {'amount': 1}),
        }, calls),
      );
      // Three transport failures on the first node put it into cooldown.
      for (var i = 0; i < 3; i++) {
        try {
          await provider.get('v2/accounts/X', isTest: false);
        } on AlgoNodeException {
          // Both nodes return null in this script; ignore.
        }
      }
      calls.clear();
      await provider.get('v2/accounts/X', isTest: false);
      expect(calls, isNotEmpty);
      expect(calls.first, isNot(contains('algonode.cloud')));
    });
  });

  group('AlgoNodeProvider.post', () {
    test('posts to one node only (no rebroadcast failover)', () async {
      final calls = <String>[];
      final provider = AlgoNodeProvider(
        fetch: scriptedFetch({
          'algonode.cloud': const HttpStatusResult(200, {'txId': 'ABC'}),
          'nodely.dev': const HttpStatusResult(200, {'txId': 'DEF'}),
        }, calls),
      );
      final r = await provider.post(
        'v2/transactions',
        isTest: false,
        data: [1, 2, 3],
      );
      expect(r.jsonObject!['txId'], 'ABC');
      expect(calls.length, 1);
    });

    test('throws pre-push when all nodes are cooling down', () async {
      var now = DateTime(2026, 1, 1);
      final calls = <String>[];
      // Drive both nodes into cooldown via GET failures.
      final provider = AlgoNodeProvider(
        now: () => now,
        fetch: scriptedFetch({}, calls),
      );
      for (var i = 0; i < 3; i++) {
        try {
          await provider.get('v2/accounts/X', isTest: false);
        } on AlgoNodeException {
          // expected
        }
      }
      calls.clear();
      expect(
        () => provider.post('v2/transactions', isTest: false, data: [1]),
        throwsA(isA<AlgoNodeException>()),
      );
      expect(calls, isEmpty);
    });
  });
}
