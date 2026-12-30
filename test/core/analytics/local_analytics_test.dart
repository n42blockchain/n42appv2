import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_chat/n42_chat.dart' show ChatMetric;
import 'package:n42_wallet/core/analytics/local_analytics.dart';

void main() {
  final metrics = LocalAnalytics.instance;
  tearDown(metrics.reset);

  test('no retroactive observations or stale completions', () {
    final early = metrics.start(ProductMetric.walletCreate);
    metrics.enabled = true;
    early(ProductResult.success);
    final stale = metrics.start(ProductMetric.txSubmit);
    metrics.reset();
    metrics.enabled = true;
    stale(ProductResult.success);
    expect(metrics.snapshot, isEmpty);
  });

  test('one completion per attempt and one impression per visit', () {
    metrics.enabled = true;
    final finish = metrics.start(ProductMetric.txSubmit);
    finish(ProductResult.unknown);
    finish(ProductResult.success);
    metrics.view(Surface.wallet);
    metrics.view(Surface.wallet);
    metrics.view(null);
    metrics.view(Surface.wallet);
    expect(metrics.views[Surface.wallet], 2);
    expect(metrics.snapshot.keys.single.$2, ProductResult.unknown);
    expect(metrics.snapshot.values.single, 1);
    metrics.enabled = false;
    expect(metrics.snapshot, isEmpty);
    expect(metrics.views, isEmpty);
  });

  test('locking clears samples and rejects pending completions', () {
    metrics.enabled = true;
    final pending = metrics.start(ProductMetric.txSign);
    metrics.view(Surface.wallet);
    metrics.lock();
    pending(ProductResult.success);
    expect(metrics.views, isEmpty);
    expect(metrics.snapshot, isEmpty);
    metrics.start(ProductMetric.walletUnlock)(ProductResult.success);
    expect(metrics.snapshot.keys.single.$1, ProductMetric.walletUnlock);
  });

  test('runtime vocabulary matches P0 and the active P1 subset', () {
    String name(Enum v) => v.name.replaceAllMapped(
      RegExp('[A-Z]'),
      (m) => '_${m[0]!.toLowerCase()}',
    );
    final pilot = File('docs/plans/analytics/pilot.txt')
        .readAsLinesSync()
        .toSet();
    expect(pilot, hasLength(10));
    final names = File('docs/plans/analytics/events.csv')
        .readAsLinesSync()
        .where(
          (row) =>
              row.startsWith('P0,') ||
              (row.startsWith('P1,') && pilot.contains(row.split(',')[3])),
        )
        .map((row) => row.split(',')[3]);
    expect(
      names,
      unorderedEquals([
        ...ProductMetric.values.map(name),
        for (final metric in ChatMetric.values) 'chat_${name(metric)}',
        'surface_view',
      ]),
    );
  });

  test('local preview includes queued rows once and drains on pause', () {
    metrics.enabled = true;
    metrics.view(Surface.market);
    metrics.start(ProductMetric.txSign)(ProductResult.success);
    expect(metrics.pendingCount, 2);
    expect(metrics.views[Surface.market], 1);
    expect(metrics.snapshot.values.single, 1);
    metrics.pause();
    metrics.pause();
    expect(metrics.pendingCount, 0);
    expect(metrics.views[Surface.market], 1);
    expect(metrics.snapshot.values.single, 1);
    metrics.resume();
    metrics.view(Surface.wallet);
    metrics.reset();
    expect(metrics.pendingCount, 0);
    expect(metrics.views, isEmpty);
  });

  test('native analytics collection disabled before Dart runs', () {
    final plist = File('ios/Runner/Info.plist').readAsStringSync();
    final manifest = File('android/app/src/main/AndroidManifest.xml')
        .readAsStringSync();
    expect(
      plist,
      matches(
        RegExp(r'FIREBASE_ANALYTICS_COLLECTION_ENABLED</key>\s*<false/>'),
      ),
    );
    expect(
      manifest,
      matches(
        RegExp(
          r'firebase_analytics_collection_enabled"\s+android:value="false"',
        ),
      ),
    );
  });
}
