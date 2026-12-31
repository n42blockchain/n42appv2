import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/analytics/batch_scheduler.dart';

void main() {
  const second = Duration(seconds: 1);

  test('idle restarts on activity with bounded jitter', () {
    fakeAsync((t) {
      final sent = <List<int>>[];
      final q = BatchScheduler<int>(
        (batch) {
          sent.add(batch.map((item) => item.value).toList());
          return true;
        },
        jitterMs: () => 800,
        now: () => t.elapsed,
      );
      q.add(1);
      t.elapse(second * 4);
      q.add(2);
      t.elapse(const Duration(milliseconds: 5799));
      expect(sent, isEmpty);
      t.elapse(const Duration(milliseconds: 1));
      expect(sent, [
        [1, 2],
      ]);
      expect(t.nonPeriodicTimerCount, 0);
    });
  });

  test('continuous activity cannot defer the first sample beyond 30s', () {
    fakeAsync((t) {
      var sent = 0;
      final q = BatchScheduler<int>(
        (batch) {
          sent += batch.length;
          return true;
        },
        jitterMs: () => 900,
        now: () => t.elapsed,
      );
      for (var i = 0; i < 10; i++) {
        q.add(i);
        t.elapse(second * 3);
      }
      expect(sent, 10);
    });
  });

  test('failed tail stays queued, resume and activity respect backoff', () {
    fakeAsync((t) {
      final attempts = <Duration>[];
      final ids = <int>[];
      final q = BatchScheduler<int>(
        (batch) {
          attempts.add(t.elapsed);
          ids.add(batch.first.id);
          if (attempts.length == 1) throw StateError('fixture');
          return attempts.length > 2;
        },
        jitterMs: () => 0,
        now: () => t.elapsed,
      );
      q.add(1);
      q.pause();
      q.pause();
      expect(attempts, [Duration.zero]);
      expect(t.nonPeriodicTimerCount, 0);
      q.resume();
      q.add(2);
      q.pause();
      q.resume();
      t.elapse(second * 2);
      expect(attempts, [Duration.zero, second * 2]);
      t.elapse(second * 4);
      expect(attempts.last, second * 6);
      expect(ids, [0, 0, 0, 1]);
      expect(q.pending, isEmpty);
    });
  });

  test(
    'background drains only one remaining batch after in-flight success',
    () {
      fakeAsync((t) {
        final gate = Completer<bool>();
        final sizes = <int>[];
        final q = BatchScheduler<int>(
          (batch) {
            sizes.add(batch.length);
            return sizes.length == 1 ? gate.future : true;
          },
          jitterMs: () => 0,
          now: () => t.elapsed,
        );
        for (var i = 0; i < 43; i++) {
          q.add(i);
        }
        t.elapse(Duration.zero);
        q.pause();
        expect(sizes, [20]);
        gate.complete(true);
        t.flushMicrotasks();
        expect(sizes, [20, 20]);
        expect(q.pending, orderedEquals([40, 41, 42]));
        t.elapse(second * 20);
        expect(sizes, hasLength(2));
        q.resume();
        t.elapse(second * 6);
        expect(sizes, [20, 20, 3]);
      });
    },
  );

  test('revocation clears pending and ignores a late failure', () {
    fakeAsync((t) {
      final gate = Completer<bool>();
      var calls = 0;
      final q = BatchScheduler<int>((batch) {
        calls++;
        return gate.future;
      }, now: () => t.elapsed);
      q.add(1);
      q.pause();
      q.close();
      gate.complete(false);
      q.resume();
      q.add(2);
      t.elapse(second * 90);
      expect(calls, 1);
      expect(q.pending, isEmpty);
      expect(t.nonPeriodicTimerCount, 0);
    });
  });

  test('retry exhaustion cannot drop a newer sample', () {
    fakeAsync((t) {
      final batches = <List<int>>[];
      final q = BatchScheduler<int>(
        (batch) {
          batches.add(batch.map((e) => e.value).toList());
          return batch.first.value == 2;
        },
        jitterMs: () => 0,
        now: () => t.elapsed,
      );
      q.add(1);
      t.elapse(second * 34);
      q.add(2);
      t.elapse(second * 6);
      expect(batches, [
        [1],
        [1],
        [1],
        [1],
        [1],
        [2],
      ]);
      expect(q.pending, isEmpty);
    });
  });

  test('background entries expire and capacity is bounded', () {
    fakeAsync((t) {
      final q = BatchScheduler<int>(
        (_) => fail('expired data'),
        now: () => t.elapsed,
      );
      q.pause();
      for (var i = 0; i < 300; i++) {
        q.add(i);
      }
      expect(q.pending, hasLength(200));
      t.elapse(const Duration(minutes: 15));
      q.resume();
      t.elapse(second * 10);
      expect(q.pending, isEmpty);
    });
  });

  test('expired full queue makes room for the first new background event', () {
    fakeAsync((t) {
      final sent = <int>[];
      final q = BatchScheduler<int>((batch) {
        sent.addAll(batch.map((e) => e.value));
        return true;
      }, now: () => t.elapsed);
      q.pause();
      for (var i = 0; i < 200; i++) {
        q.add(i);
      }
      t.elapse(const Duration(minutes: 15));
      q.add(201);
      q.resume();
      t.elapse(second * 6);
      expect(sent, [201]);
    });
  });
}
