import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_chat/n42_chat.dart'
    show ChatQuality, ChatMetric, ChatOutcome;
import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:n42_wallet/features/home/setting/diagnostic_report.dart';

void main() {
  final local = LocalAnalytics.instance;
  tearDown(local.reset);

  test('export requires active consent and omits sparse quality buckets', () {
    expect(DiagnosticReport.take(chat: true), isNull);
    ChatQuality.enabled = true;
    for (var i = 0; i < 4; i++) {
      ChatQuality.start(ChatMetric.sync)(ChatOutcome.timeout);
    }
    expect(DiagnosticReport.take(chat: true), isNull);
    expect(ChatQuality.enabled, isTrue);
    ChatQuality.start(ChatMetric.sync)(ChatOutcome.timeout);
    ChatQuality.start(ChatMetric.mediaSend)(ChatOutcome.cancelled);
    local.enabled = true;
    local.view(Surface.market);
    local.start(ProductMetric.txSubmit)(ProductResult.pending);
    local.start(ProductMetric.rewardRedeem)(ProductResult.success);
    final report = DiagnosticReport.take(chat: true)!;
    expect(
      report.keys,
      unorderedEquals(['schema', 'scope', 'id', 'day', 'rows']),
    );
    expect(report['rows'], [
      ['chat_sync', 'timeout', 'lt250ms', 5],
    ]);
    expect(ChatQuality.enabled, isFalse);
    expect(local.enabled, isTrue);
    expect(DiagnosticReport.take(chat: true), isNull);
    final wallet = DiagnosticReport.take(chat: false)!;
    expect(wallet['id'], isNot(report['id']));
    expect(
      wallet['rows'],
      unorderedEquals([
        ['surface_view', 'market', 'none', 1],
        ['tx_submit', 'pending', 'lt250ms', 1],
      ]),
    );
    expect(local.enabled, isFalse);
    expect(local.pendingCount, 0);
    expect(jsonEncode(wallet), isNot(contains('chat_')));
  });
}
