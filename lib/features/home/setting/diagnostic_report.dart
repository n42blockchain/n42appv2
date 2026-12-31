import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:n42_chat/n42_chat.dart' show ChatQuality;
import 'package:n42_wallet/core/analytics/local_analytics.dart';

/// Closed summary format. No account or device key.
abstract final class DiagnosticReport {
  static String name(Enum value) => value.name.replaceAllMapped(
    RegExp('[A-Z]'),
    (m) => '_${m[0]!.toLowerCase()}',
  );

  static Map<String, Object>? take({required bool chat}) {
    if (!kDebugMode) return null;
    final report = snapshot(chat: chat);
    if (report == null) return null;
    // Seal before handing bytes to the platform. A later consent generation
    // must not be cleared by an old file picker callback.
    if (chat) {
      ChatQuality.enabled = false;
    } else {
      LocalAnalytics.instance.enabled = false;
    }
    return report;
  }

  static Map<String, Object>? snapshot({
    required bool chat,
    Map<(String, String, String), int> sent = const {},
  }) {
    final metrics = LocalAnalytics.instance;
    if (chat ? !ChatQuality.enabled : !metrics.enabled) return null;
    final quality = <String>{};
    final rows = <List<Object>>[];
    if (chat) {
      for (final e in ChatQuality.snapshot.entries) {
        if (e.value < 5) continue;
        final (metric, result, latency) = e.key;
        rows.add(['chat_${name(metric)}', result.name, latency.name, e.value]);
      }
    } else {
      for (final e in metrics.views.entries) {
        rows.add(['surface_view', e.key.name, 'none', e.value]);
      }
      for (final e in metrics.snapshot.entries) {
        final (metric, result, latency) = e.key;
        if (metric.aggregateOnly) quality.add(name(metric));
        rows.add([name(metric), result.name, latency.name, e.value]);
      }
    }
    rows.removeWhere((row) {
      final key = (row[0] as String, row[1] as String, row[2] as String);
      final remaining = (row[3] as int) - (sent[key] ?? 0);
      row[3] = remaining;
      return remaining < (chat || quality.contains(key.$1) ? 5 : 1);
    });
    if (rows.isEmpty) return null;
    final rng = Random.secure();
    final id = List.generate(
      16,
      (_) => rng.nextInt(256).toRadixString(16).padLeft(2, '0'),
    ).join();
    return {
      'schema': 1,
      'id': id,
      'scope': chat ? 'chat' : 'wallet',
      'day': DateTime.now().toUtc().toIso8601String().substring(0, 10),
      'rows': rows,
    };
  }
}
