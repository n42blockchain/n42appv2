import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/toncenter_queue.dart';

/// Fake time: delays advance the clock instantly and are recorded.
class _Time {
  DateTime now = DateTime(2026, 12, 1);
  final waits = <Duration>[];
  Future<void> delay(Duration d) async {
    waits.add(d);
    now = now.add(d);
  }
}

void main() {
  late _Time time;
  late TonCenterQueue queue;
  setUp(() {
    time = _Time();
    queue = TonCenterQueue(delay: time.delay, clock: () => time.now);
  });

  HttpStatusResult ok([Object? body]) => HttpStatusResult(200, body ?? 'ok');
  const limited = HttpStatusResult(429, {'code': 429});

  test('runs requests one at a time, in order, 1.1 s apart', () async {
    final started = <int>[];
    final calls = [
      for (var i = 0; i < 3; i++)
        queue.run(() async {
          started.add(i);
          return ok(i);
        }),
    ];
    final results = await Future.wait(calls);
    expect(started, [0, 1, 2]);
    expect(results.map((r) => r.data), [0, 1, 2]);
    expect(time.waits, [
      const Duration(milliseconds: 1100),
      const Duration(milliseconds: 1100),
    ]);
  });

  test(
    'no wait when the previous request is older than the interval',
    () async {
      await queue.run(() async => ok());
      time.now = time.now.add(const Duration(seconds: 5));
      await queue.run(() async => ok());
      expect(time.waits, isEmpty);
    },
  );

  test('retries a 429 twice, then succeeds', () async {
    var n = 0;
    final r = await queue.run(() async => ++n < 3 ? limited : ok('done'));
    expect(r.statusCode, 200);
    expect(r.data, 'done');
    expect(n, 3);
    // retry pause, then the spacing remainder is already covered
    expect(time.waits.first, const Duration(milliseconds: 1500));
  });

  test('gives up after the retries and returns the 429', () async {
    var n = 0;
    final r = await queue.run(() async {
      n++;
      return limited;
    });
    expect(r.statusCode, 429);
    expect(n, 3); // first try + 2 retries
  });

  test('a throttled broadcast uses one request', () async {
    var count = 0;
    final result = await queue.run(() async {
      count++;
      return limited;
    }, retryThrottled: false);
    expect(result.statusCode, 429);
    expect(count, 1);
  });

  test('other errors are not retried', () async {
    var n = 0;
    final r = await queue.run(() async {
      n++;
      return const HttpStatusResult(500, 'boom');
    });
    expect(r.statusCode, 500);
    expect(n, 1);
  });

  test('a throwing request does not block the ones queued after it', () async {
    final failing = queue.run(() async => throw StateError('offline'));
    final next = queue.run(() async => ok('after'));
    await expectLater(failing, throwsStateError);
    expect((await next).data, 'after');
  });

  test(
    'a request queued during a retry waits for it (keeps its turn)',
    () async {
      final order = <String>[];
      var n = 0;
      final first = queue.run(() async {
        order.add('first#${++n}');
        return n < 2 ? limited : ok();
      });
      final second = queue.run(() async {
        order.add('second');
        return ok();
      });
      await Future.wait([first, second]);
      expect(order, ['first#1', 'first#2', 'second']);
    },
  );
}
