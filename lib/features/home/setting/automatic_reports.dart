import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart' show ChangeNotifier;
import 'package:http/http.dart' as http;
import 'package:n42_chat/n42_chat.dart' show ChatQuality;
import 'package:n42_wallet/core/analytics/local_analytics.dart';

import 'diagnostic_report.dart';

/// A compile-time destination and fresh, per-scope consent are both required.
final class AutomaticReports extends ChangeNotifier {
  AutomaticReports(String url, this._client, {DateTime Function()? clock})
    : destination = endpoint(url),
      _now = clock ?? DateTime.now;

  static final instance = AutomaticReports(
    const String.fromEnvironment('N42_ANALYTICS_URL'),
    http.Client.new,
  );
  static Uri? endpoint(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment ||
        uri.path != '/v1/analytics/reports' ||
        uri.port != 443) {
      return null;
    }
    return uri;
  }

  final DateTime Function() _now;
  final Uri? destination;
  final http.Client Function() _client;
  final _local = LocalAnalytics.instance;
  final _active = <bool, _Window>{};
  Timer? _timer;
  bool _paused = false;

  bool enabled(bool chat) =>
      _active.containsKey(chat) &&
      (chat ? ChatQuality.enabled : _local.enabled);

  void setEnabled(bool chat, bool value) {
    if (destination == null) return;
    _active.remove(chat)?.cancel();
    if (chat) {
      ChatQuality.enabled = false;
      if (value) ChatQuality.enabled = true;
    } else {
      _local.enabled = false;
      if (value) _local.enabled = true;
    }
    if (value) {
      _active[chat] = _Window();
      _local.onReset = _stop;
      _local.onBackground = _background;
    }
    if (_active.isEmpty) {
      _stop();
    } else {
      notifyListeners();
      _schedule();
    }
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
    for (final window in _active.values) {
      window.cancel();
    }
    _active.clear();
    _local.onReset = null;
    _local.onBackground = null;
    _paused = false;
    notifyListeners();
  }

  void _background(bool paused) {
    _paused = paused;
    if (paused) {
      _timer?.cancel();
      _timer = null;
      unawaited(flush());
    } else {
      _schedule();
    }
  }

  void _schedule() {
    if (_paused || _active.isEmpty) return;
    _timer ??= Timer(Duration(seconds: 60 + Random().nextInt(31)), () async {
      _timer = null;
      await flush();
      _schedule();
    });
  }

  Future<void> flush() async {
    for (final chat in _active.keys.toList()) {
      final window = _active[chat];
      if (window == null) continue;
      if (!enabled(chat) || window.day != _Window.today()) {
        setEnabled(chat, false);
        continue;
      }
      if (window.abort != null || _now().isBefore(window.retryAfter)) continue;
      final report = window.pending ??= DiagnosticReport.snapshot(
        chat: chat,
        sent: window.sent,
      );
      if (report == null) continue;
      final abort = window.abort = Completer<void>();
      final client = _client();
      try {
        final request =
            http.AbortableRequest(
                'POST',
                destination!,
                abortTrigger: abort.future,
              )
              ..followRedirects = false
              ..headers['Content-Type'] = 'application/json'
              ..bodyBytes = utf8.encode(jsonEncode(report));
        final response = await client
            .send(request)
            .timeout(const Duration(seconds: 10));
        if (_active[chat] != window) continue;
        if (response.statusCode == 204) {
          for (final row in report['rows']! as List<List<Object>>) {
            final key = (row[0] as String, row[1] as String, row[2] as String);
            window.sent[key] = (window.sent[key] ?? 0) + (row[3] as int);
          }
          window.pending = null;
          window.failures = 0;
        } else if (response.statusCode < 500 &&
            response.statusCode != 429 &&
            response.statusCode != 408) {
          setEnabled(chat, false);
        }
      } on Exception {
        // Retain the same report ID after an ambiguous delivery.
      } finally {
        if (!abort.isCompleted) abort.complete();
        client.close();
        window.abort = null;
        if (_active[chat] == window && window.pending != null) {
          window.failures = min(6, window.failures + 1);
          window.retryAfter = _now().add(
            Duration(seconds: 30 << window.failures),
          );
        }
      }
    }
  }
}

final class _Window {
  static String today() =>
      DateTime.now().toUtc().toIso8601String().substring(0, 10);
  final day = today();
  final sent = <(String, String, String), int>{};
  Map<String, Object>? pending;
  Completer<void>? abort;
  int failures = 0;
  DateTime retryAfter = DateTime.fromMillisecondsSinceEpoch(0);
  void cancel() {
    if (abort?.isCompleted == false) abort!.complete();
    pending = null;
    sent.clear();
  }
}
