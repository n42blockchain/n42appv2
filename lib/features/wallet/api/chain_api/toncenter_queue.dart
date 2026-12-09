// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:async';

import 'package:n42_wallet/core/network/base_http.dart';

/// App-wide queue for TonCenter requests.
///
/// Without an API key toncenter allows about one request per second per IP
/// (measured: of five concurrent requests two succeed, three get 429), so
/// requests fired together — balance refresh, the send flow's lookups,
/// status polling — would fail at random. The queue runs them one at a time,
/// at least [interval] apart, and retries a 429 up to [retries] times after
/// [retryDelay]. It keeps its turn while retrying so queued requests do not
/// trip the limit again. Broadcasts disable retries.
class TonCenterQueue {
  TonCenterQueue({
    this.interval = const Duration(milliseconds: 1100),
    this.retries = 2,
    this.retryDelay = const Duration(milliseconds: 1500),
    Future<void> Function(Duration)? delay,
    DateTime Function()? clock,
  }) : _delay = delay ?? Future<void>.delayed,
       _clock = clock ?? DateTime.now;

  /// Shared by TonCenter callers in the app.
  static final TonCenterQueue shared = TonCenterQueue();

  final Duration interval;
  final int retries;
  final Duration retryDelay;
  final Future<void> Function(Duration) _delay;
  final DateTime Function() _clock;

  Future<void> _tail = Future<void>.value();
  DateTime? _lastStart;

  /// Runs [send] in turn. Returns the last response (a 429 once retries are
  /// exhausted); errors thrown by [send] propagate to this caller only.
  Future<HttpStatusResult> run(
    Future<HttpStatusResult> Function() send, {
    bool retryThrottled = true,
  }) {
    final job = _tail.then((_) => _attempts(send, retryThrottled));
    // A failed request must not block the requests queued behind it.
    _tail = job.then<void>((_) {}, onError: (Object _) {});
    return job;
  }

  Future<HttpStatusResult> _attempts(
    Future<HttpStatusResult> Function() send,
    bool retryThrottled,
  ) async {
    for (var attempt = 0; ; attempt++) {
      await _waitForSlot();
      final result = await send();
      if (!retryThrottled || result.statusCode != 429 || attempt >= retries) {
        return result;
      }
      await _delay(retryDelay);
    }
  }

  Future<void> _waitForSlot() async {
    final last = _lastStart;
    if (last != null) {
      final wait = last.add(interval).difference(_clock());
      if (wait > Duration.zero) await _delay(wait);
    }
    _lastStart = _clock();
  }
}
