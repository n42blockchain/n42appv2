import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:n42_chat/n42_chat.dart'
    show ChatQuality, ChatMetric, ChatOutcome;
import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:n42_wallet/features/home/setting/automatic_reports.dart';

void main() {
  final local = LocalAnalytics.instance;
  const url = 'https://analytics.example.org/v1/analytics/reports';
  tearDown(local.reset);

  test('invalid destinations never enable collection', () {
    for (final value in [
      '',
      'http://example.org/v1/analytics/reports',
      '$url?x=1',
      'https://example.org/api/import',
    ]) {
      expect(AutomaticReports.endpoint(value), isNull);
    }
  });

  test('retry is stable and only new counts follow a receipt', () async {
    var now = DateTime.now();
    final sent = <String>[];
    final reports = AutomaticReports(
      url,
      () => MockClient((request) async {
        expect(request.followRedirects, isFalse);
        sent.add(request.body);
        return http.Response('', sent.length == 1 ? 503 : 204);
      }),
      clock: () => now,
    );
    await reports.flush();
    expect(sent, isEmpty);
    reports.setEnabled(false, true);
    local.start(ProductMetric.txSubmit)(ProductResult.pending);
    await reports.flush();
    local.start(ProductMetric.txSubmit)(ProductResult.pending);
    await reports.flush();
    expect(sent, hasLength(1));
    now = now.add(const Duration(minutes: 2));
    await reports.flush();
    await reports.flush();
    expect(sent, hasLength(3));
    expect(sent[0], sent[1]);
    expect(sent[2], isNot(sent[1]));
    expect(jsonDecode(sent.last)['rows'].single.last, 1);
    local.lock();
    expect(local.enabled, isFalse);
    await reports.flush();
    expect(sent, hasLength(3));
    expect(reports.enabled(false), isFalse);
  });

  test(
    'chat suppresses sparse counts and reset aborts pending delivery',
    () async {
      final response = Completer<http.Response>();
      var calls = 0;
      final reports = AutomaticReports(
        url,
        () => MockClient((request) {
          calls++;
          return response.future;
        }),
      );
      reports.setEnabled(true, true);
      for (var i = 0; i < 4; i++) {
        ChatQuality.start(ChatMetric.sync)(ChatOutcome.success);
      }
      await reports.flush();
      expect(calls, 0);
      ChatQuality.start(ChatMetric.sync)(ChatOutcome.success);
      final pending = reports.flush();
      await Future<void>.delayed(Duration.zero);
      expect(calls, 1);
      local.lock();
      response.complete(http.Response('', 503));
      await pending;
      expect(reports.enabled(true), isFalse);
      await reports.flush();
      expect(calls, 1);
    },
  );
}
