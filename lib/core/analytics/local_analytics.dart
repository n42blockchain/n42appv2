import 'package:n42_chat/n42_chat.dart' show ChatQuality;

import 'batch_scheduler.dart';

typedef _Observation = ({ProductBucket? flow, Surface? page});

/// Closed vocabulary. There is deliberately no arbitrary properties argument.
enum ProductMetric {
  appReady,
  deepLink,
  walletCreate,
  walletRestore,
  walletBackupCheck,
  walletUnlock,
  walletSwitch,
  transfer,
  feeEstimate,
  transferReview,
  txSign,
  txSubmit,
  txFinality,
  receive,
  swapQuote,
  swap,
  payment,
  paymentReconcile,
  aaSubmit,
  aaExecution,
  addressBook,
  nameResolution,
  pqSign,
  pqVerify,
  hardwareConnect,
  hardwareSign,
  wcDisconnect,
  dappSign,
  policyCheck,
  approvalReview,
  wcPair,
  wcRequest,
  dappConnect,
  networkSwitch,
  customNetwork,
  tokenDiscovery,
  assetRefresh,
  marketSearch,
  qrScan,
  authChallenge,
  bridgeTransfer,
  approvalRevoke,
  miningStart,
  miningReconnect,
  stake,
  unstake,
  earnSubscribe,
  airdropClaim,
  rewardRedeem,
  identityVerify,
  assistantRequest,
  livePlay,
  newsLoad;

  bool get aggregateOnly => switch (this) {
    ProductMetric.miningStart ||
    ProductMetric.miningReconnect ||
    ProductMetric.stake ||
    ProductMetric.unstake ||
    ProductMetric.earnSubscribe ||
    ProductMetric.airdropClaim ||
    ProductMetric.rewardRedeem ||
    ProductMetric.identityVerify ||
    ProductMetric.assistantRequest ||
    ProductMetric.livePlay ||
    ProductMetric.newsLoad => true,
    _ => false,
  };
}

enum ProductResult {
  success,
  failed,
  rejected,
  cancelled,
  unknown,
  pending,
  empty,
  partial,
}

enum Surface { wallet, market }

enum Latency { lt250ms, lt1s, lt3s, lt10s, lt30s, longer }

typedef ProductBucket = (ProductMetric, ProductResult, Latency);
typedef CompleteMetric = void Function(ProductResult);

/// Ephemeral opt-in diagnostics. Never persist, transmit or log samples.
final class LocalAnalytics {
  LocalAnalytics._();
  static final instance = LocalAnalytics._();
  Map<ProductBucket, int>? _counts;
  final _views = <Surface, int>{};
  BatchScheduler<_Observation>? _queue;
  int get pendingCount => _queue?.pending.length ?? 0;
  Surface? _last;
  Stopwatch? _background;

  bool get enabled => _counts != null;
  set enabled(bool value) {
    if (enabled == value) return;
    _queue?.close();
    _queue = value ? BatchScheduler<_Observation>(_receive) : null;
    if (_background != null) _queue?.pause();
    _counts?.clear();
    _counts = value ? {} : null;
    _views.clear();
    _last = null;
  }

  Future<T> measure<T>(
    ProductMetric metric,
    Future<T> Function() operation, {
    ProductResult Function(T)? outcome,
    ProductResult failure = ProductResult.failed,
  }) async {
    final finish = start(metric);
    try {
      final result = await operation();
      finish(outcome?.call(result) ?? ProductResult.success);
      return result;
    } catch (_) {
      finish(failure);
      rethrow;
    }
  }

  void Function()? onReset;
  void Function(bool)? onBackground;

  void reset() {
    onReset?.call();
    enabled = false;
    ChatQuality.enabled = false;
    _background = null;
  }

  // Same account after unlocking, with no samples from before the lock.
  void lock() {
    final keepProduct = enabled && onReset == null;
    reset();
    enabled = keepProduct;
    pause();
  }

  void pause() {
    if (_background == null) onBackground?.call(true);
    _background ??= Stopwatch()..start();
    _queue?.pause();
  }

  void resume() {
    if ((_background?.elapsed.inMinutes ?? 0) >= 30) reset();
    _background = null;
    _queue?.resume();
    onBackground?.call(false);
  }

  // The only receiver is this in-process aggregate. Preview pending samples
  // without forcing delivery or incrementing the committed counts twice.
  bool _receive(List<Sample<_Observation>> batch) {
    final counts = _counts;
    if (counts == null) return false;
    for (final entry in batch) {
      final value = entry.value;
      if (value.flow case final bucket?) _increment(counts, bucket);
      if (value.page case final surface?) _increment(_views, surface);
    }
    return true;
  }

  Map<ProductBucket, int> get snapshot {
    final counts = {...?_counts};
    for (final value in _queue?.pending ?? const <_Observation>[]) {
      if (value.flow case final bucket?) _increment(counts, bucket);
    }
    return Map.unmodifiable(counts);
  }

  Map<Surface, int> get views {
    final views = {..._views};
    for (final value in _queue?.pending ?? const <_Observation>[]) {
      if (value.page case final surface?) _increment(views, surface);
    }
    return Map.unmodifiable(views);
  }

  void view(Surface? surface) {
    if (!enabled || surface == _last) return;
    _last = surface;
    if (surface != null) _queue?.add((flow: null, page: surface));
  }

  static void _increment<T>(Map<T, int> counts, T key) {
    final n = counts[key] ?? 0;
    if (n < 100) counts[key] = n + 1;
  }

  static void _ignore(ProductResult _) {}

  /// Capture consent before queueing work. Later stages must not start under
  /// a newly granted session, even if the same account signs in again.
  CompleteMetric Function(ProductMetric) capture() {
    final owner = _counts;
    return (metric) =>
        owner != null && identical(_counts, owner) ? start(metric) : _ignore;
  }

  CompleteMetric start(ProductMetric metric) {
    final counts = _counts;
    if (counts == null) return _ignore;
    final timer = Stopwatch()..start();
    return (result) {
      if (!timer.isRunning || !identical(counts, _counts)) return;
      timer.stop();
      final bucket = switch (timer.elapsedMilliseconds) {
        < 250 => Latency.lt250ms,
        < 1000 => Latency.lt1s,
        < 3000 => Latency.lt3s,
        < 10000 => Latency.lt10s,
        < 30000 => Latency.lt30s,
        _ => Latency.longer,
      };
      if (metric.aggregateOnly) {
        _increment(counts, (metric, result, bucket));
      } else {
        _queue?.add((flow: (metric, result, bucket), page: null));
      }
    };
  }
}
