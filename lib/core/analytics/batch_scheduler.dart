import 'dart:async';
import 'dart:math';

typedef Sample<T> = ({int id, T value});

/// One in-memory queue per consent generation. The receiver acknowledges a
/// complete batch. Retries keep the sample IDs and never overlap a delivery.
final class BatchScheduler<T> {
  BatchScheduler(
    this._send, {
    int Function()? jitterMs,
    Duration Function()? now,
  }) : _jitter = jitterMs ?? _randomDelay,
       _clock = now ?? _stopwatch();

  static final _random = Random();
  static int _randomDelay() => _random.nextInt(1001);
  static Duration Function() _stopwatch() {
    final watch = Stopwatch()..start();
    return () => watch.elapsed;
  }

  final FutureOr<bool> Function(List<Sample<T>>) _send;
  final int Function() _jitter;
  final Duration Function() _clock;
  final _items = <({Duration at, Sample<T> sample})>[];
  int _id = 0;
  int _failures = 0;
  bool _closed = false;
  bool _paused = false;
  bool _busy = false;
  bool _tail = false;
  Timer? _timer;
  Duration? _retryAt;
  int? _retryThrough;
  Duration? _fullAt;

  Iterable<T> get pending => _items.map((e) => e.sample.value);
  Duration get _spread => Duration(milliseconds: _jitter());

  void add(T value) {
    if (_closed) return;
    // Do not drop the first fresh event behind an expired background queue.
    // Never prune an in-flight prefix until its acknowledgement arrives.
    if (_items.length >= 200 && !_busy) _expire(_clock());
    if (_items.length >= 200) return;
    _items.add((at: _clock(), sample: (id: _id++, value: value)));
    _schedule();
  }

  void pause() {
    if (_closed || _paused) return;
    _paused = true;
    _timer?.cancel();
    _tail = _items.isNotEmpty;
    _schedule();
  }

  void resume() {
    if (_closed || !_paused) return;
    _paused = false;
    _tail = false;
    _schedule();
  }

  void close() {
    _closed = true;
    _timer?.cancel();
    _items.clear();
  }

  void _expire(Duration now) {
    _items.removeWhere((item) => now - item.at >= const Duration(minutes: 15));
    if (_items.isEmpty ||
        (_retryThrough != null && _items.first.sample.id > _retryThrough!)) {
      _failures = 0;
      _retryAt = null;
      _retryThrough = null;
    }
  }

  void _schedule() {
    if (_closed || _busy) return;
    _timer?.cancel();
    final now = _clock();
    _expire(now);
    if (_items.isEmpty) {
      _fullAt = null;
      _tail = false;
      return;
    }
    if (_paused) {
      if (!_tail || (_retryAt != null && _retryAt! > now)) return;
      _tail = false;
      unawaited(_flush());
      return;
    }

    final deadline = _items.first.at + const Duration(seconds: 30);
    final due = _items.length >= 20
        ? (_fullAt ??= now + _spread)
        : _items.last.at + const Duration(seconds: 5) + _spread;
    final target = _retryAt ?? (due < deadline ? due : deadline);
    _timer = Timer(target - now, () => unawaited(_flush()));
  }

  Future<void> _flush() async {
    if (_closed || _busy || _items.isEmpty) return;
    if (_clock() - _items.first.at >= const Duration(minutes: 15)) {
      _schedule();
      return;
    }
    _busy = true;
    _fullAt = null;
    final batch = List<Sample<T>>.unmodifiable(
      _items
          .take(20)
          .map((e) => e.sample)
          .takeWhile(
            (item) => _retryThrough == null || item.id <= _retryThrough!,
          ),
    );
    var accepted = false;
    try {
      final result = _send(batch);
      accepted = result is bool ? result : await result;
    } catch (_) {
      // No payload or receiver errors enter diagnostics.
    } finally {
      _busy = false;
    }
    if (_closed) return;
    if (accepted || _failures >= 4) {
      _items.removeRange(0, batch.length);
      _failures = 0;
      _retryAt = null;
      _retryThrough = null;
    } else {
      _retryThrough = batch.last.id;
      _retryAt = _clock() + Duration(seconds: 2 << _failures) + _spread;
      _failures++;
      _tail = false;
    }
    _schedule();
  }
}
