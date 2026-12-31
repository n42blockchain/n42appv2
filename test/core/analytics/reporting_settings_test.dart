import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_chat/n42_chat.dart' show ChatQuality;
import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:n42_wallet/features/home/setting/automatic_reports.dart';
import 'package:n42_wallet/features/home/setting/reporting_settings.dart';

void main() {
  testWidgets('upload consent is optional and separate for each scope', (
    tester,
  ) async {
    final reports = AutomaticReports(
      'https://analytics.example.org/v1/analytics/reports',
      () => throw StateError('unexpected traffic'),
    );
    final metrics = LocalAnalytics.instance;
    addTearDown(metrics.reset);
    await tester.pumpWidget(
      MaterialApp(home: ReportingSettings(reports: reports)),
    );
    final toggles = find.byType(SwitchListTile);
    expect(toggles, findsNWidgets(2));
    expect(find.textContaining('analytics.example.org'), findsOneWidget);
    expect(metrics.enabled, isFalse);
    expect(ChatQuality.enabled, isFalse);
    await tester.ensureVisible(toggles.last);
    await tester.tap(toggles.last);
    await tester.pumpAndSettle();
    expect(metrics.enabled, isFalse);
    expect(ChatQuality.enabled, isTrue);
    await tester.tap(toggles.last);
    await tester.pumpAndSettle();
    expect(ChatQuality.enabled, isFalse);
    await tester.tap(toggles.first);
    await tester.pumpAndSettle();
    expect(metrics.enabled, isTrue);
    metrics.lock();
    await tester.pumpAndSettle();
    expect(tester.widget<SwitchListTile>(toggles.first).value, isFalse);
    metrics.reset();
  });
}
