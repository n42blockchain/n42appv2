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
    // On a cold Android launch the first frame can precede viewport metrics.
    final switches = find.byType(SwitchListTile);
    for (var i = 0; i < 50 && switches.evaluate().length != 2; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.pumpAndSettle();
    expect(switches, findsNWidgets(2));
    expect(metrics.enabled, isFalse);
    expect(ChatQuality.enabled, isFalse);
    await tester.ensureVisible(switches.first);
    await tester.tap(switches.first);
    await tester.pumpAndSettle();
    expect(metrics.enabled, isTrue);
    expect(ChatQuality.enabled, isFalse);
    metrics.start(ProductMetric.txSubmit)(ProductResult.unknown);
    await tester.ensureVisible(switches.last);
    await tester.tap(switches.last);
    await tester.pumpAndSettle();
    ChatQuality.start(ChatMetric.sync)(ChatOutcome.timeout);
    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();
    expect(find.textContaining('tx_submit'), findsOneWidget);
    expect(find.textContaining('chat_sync'), findsOneWidget);
    final exportWallet = find.byIcon(Icons.download_outlined).first;
    await tester.ensureVisible(exportWallet);
    await tester.tap(exportWallet);
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    await tester.tap(find.byType(TextButton).last);
    await tester.pumpAndSettle();
    expect(metrics.enabled, isTrue);
    expect(metrics.snapshot, isNotEmpty);
    expect(ChatQuality.enabled, isTrue);
    await tester.ensureVisible(switches.first);
    await tester.tap(switches.first);
    await tester.pumpAndSettle();
    expect(metrics.snapshot, isEmpty);
    expect(ChatQuality.snapshot, isNotEmpty);
    await tester.tap(find.byIcon(Icons.delete_outline));
    await tester.pumpAndSettle();
    expect(ChatQuality.enabled, isFalse);
    expect(ChatQuality.snapshot, isEmpty);
  });
}
