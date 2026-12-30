import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_chat/n42_chat.dart'
    show ChatMetric, ChatOutcome, ChatQuality;
import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:n42_wallet/features/home/setting/local_diagnostics.dart';

void main() {
  testWidgets('separate consent, counts and purge', (tester) async {
    final metrics = LocalAnalytics.instance;
    addTearDown(metrics.reset);
    await tester.pumpWidget(const MaterialApp(home: LocalDiagnostics()));
    expect(metrics.enabled, isFalse);
    expect(ChatQuality.enabled, isFalse);
    await tester.tap(find.byType(SwitchListTile).first);
    await tester.pumpAndSettle();
    expect(metrics.enabled, isTrue);
    expect(ChatQuality.enabled, isFalse);
    metrics.start(ProductMetric.txSubmit)(ProductResult.unknown);
    await tester.tap(find.byType(SwitchListTile).last);
    await tester.pumpAndSettle();
    ChatQuality.start(ChatMetric.sync)(ChatOutcome.timeout);
    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();
    expect(find.textContaining('tx_submit'), findsOneWidget);
    expect(find.textContaining('chat_sync'), findsOneWidget);
    await tester.tap(find.byType(SwitchListTile).first);
    await tester.pumpAndSettle();
    expect(metrics.snapshot, isEmpty);
    expect(ChatQuality.snapshot, isNotEmpty);
    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();
    expect(ChatQuality.enabled, isFalse);
    expect(ChatQuality.snapshot, isEmpty);
  });
}
