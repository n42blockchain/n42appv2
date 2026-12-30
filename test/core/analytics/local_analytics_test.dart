import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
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
