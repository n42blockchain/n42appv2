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

  test('runtime names and aggregate routes match the full catalog', () {
    String name(Enum v) => v.name.replaceAllMapped(
      RegExp('[A-Z]'),
      (m) => '_${m[0]!.toLowerCase()}',
    );
    final rows = File('docs/plans/analytics/events.csv')
        .readAsLinesSync()
        .skip(1)
        .map((row) => row.split(','));
    final names = rows.map((row) => row[3]);
    expect(
      rows.where((r) => r[4] == 'aggregate').map((r) => r[3]),
      unorderedEquals([
        for (final metric in ProductMetric.values)
          if (metric.aggregateOnly) name(metric),
        for (final metric in ChatMetric.values) 'chat_${name(metric)}',
      ]),
    );
    expect(
      names,
      unorderedEquals([
        ...ProductMetric.values.map(name),
        for (final metric in ChatMetric.values) 'chat_${name(metric)}',
        'surface_view',
      ]),
    );
  });

  test('all quality counters stay local and expire with consent', () {
    metrics.enabled = true;
    for (final metric in ProductMetric.values.where((m) => m.aggregateOnly)) {
      metrics.start(metric)(ProductResult.unknown);
    }
    expect(metrics.snapshot, hasLength(11));
    expect(metrics.pendingCount, 0);
    metrics.enabled = false;
    expect(metrics.snapshot, isEmpty);
  });

  test(
    'revocation while a measured request is running discards its result',
    () async {
      metrics.enabled = true;
      final result = metrics.measure(ProductMetric.nameResolution, () async {
        metrics.reset();
        metrics.enabled = true;
        return 'synthetic';
      });
      expect(await result, 'synthetic');
      expect(metrics.snapshot, isEmpty);
    },
  );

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
