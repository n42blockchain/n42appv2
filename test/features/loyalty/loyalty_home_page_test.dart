import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:n42_wallet/features/loyalty/pages/loyalty_home_page.dart';
import 'package:n42_wallet/features/loyalty/services/loyalty_service.dart';

import '../../helpers/widget_test_helpers.dart';

void main() {
  testWidgets(
    'classify new redemptions by confirmation status in the same opt-in window',
    (tester) async {
      final metrics = LocalAnalytics.instance..enabled = true;
      addTearDown(metrics.reset);
      var used = 5;
      final entries = <Map<String, Object>>[];
      void add(String action, {bool status = true}) {
        used += 5;
        entries.insert(0, {
          'id': 'synthetic-$used',
          'points': 5,
          'action': action,
          if (status) 'status': 'completed',
          'created_at': DateTime.utc(2026, 1, 1, 0, used).toIso8601String(),
        });
      }

      add('redeem');
      final service = LoyaltyService(
        baseUrl: 'https://test',
        client: MockClient((request) async {
          expect(request.method, 'GET');
          final data = switch (request.url.path) {
            '/account' => {
              'used_points': used,
              'total_points': 100,
              'available_points': 100 - used,
            },
            '/history' => entries,
            _ => [],
          };
          return http.Response(jsonEncode({'code': 200, 'data': data}), 200);
        }),
      );
      addTearDown(service.dispose);
      await tester.pumpWidget(
        wrapForTest(LoyaltyHomePage(walletAddress: '0x1', service: service)),
      );
      await tester.pumpAndSettle();
      Future<void> refresh() async {
        await tester.tap(find.byIcon(Icons.refresh_rounded));
        await tester.pumpAndSettle();
      }

      for (final action in ['spend', 'expire', 'earn']) {
        add(action);
        await refresh();
      }
      expect(metrics.snapshot, isEmpty);
      add('redeem');
      await refresh();
      await refresh();
      expect(metrics.snapshot.keys.single.$1, ProductMetric.rewardRedeem);
      expect(metrics.snapshot.values.single, 1);
      expect(metrics.pendingCount, 0);
      expect(metrics.snapshot.toString(), isNot(contains('synthetic')));
      add('redeem', status: false);
      await refresh();
      await refresh();
      expect(
        metrics.snapshot.keys.map((key) => key.$2),
        unorderedEquals([ProductResult.success, ProductResult.unknown]),
      );
      expect(metrics.snapshot.values, everyElement(1));
      metrics.reset();
      metrics.enabled = true;
      add('redeem');
      await refresh();
      expect(metrics.snapshot, isEmpty);
    },
  );

  testWidgets('shows chain-configured daily points and referral action', (
    tester,
  ) async {
    final client = MockClient((request) async {
      final data = switch (request.url.path) {
        '/account' => {
          'available_points': 25,
          'total_points': 25,
          'used_points': 0,
          'tier': 'bronze',
          'tier_progress': 2,
          'next_tier_points': 975,
        },
        '/tasks' => [
          {
            'id': 'daily-checkin',
            'title': 'Daily Check-in',
            'description': 'Once per UTC day',
            'points': 25,
            'status': 'available',
          },
        ],
        '/rewards' || '/history' || '/referral/list' || '/leaderboard' => [],
        _ => throw StateError('unexpected route ${request.url.path}'),
      };
      return http.Response(jsonEncode({'code': 200, 'data': data}), 200);
    });
    final service = LoyaltyService(client: client, baseUrl: 'https://test');

    await tester.pumpWidget(
      wrapForTest(
        LoyaltyHomePage(
          walletAddress: '0x1111111111111111111111111111111111111111',
          service: service,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Earn 25 points'), findsOneWidget);
    expect(find.text('Leaderboard'), findsOneWidget);
    await tester.tap(find.text('Referrals'));
    await tester.pumpAndSettle();
    expect(find.text('Invite friends'), findsOneWidget);
    expect(
      find.text('No referrals yet. Share your code to get started.'),
      findsOneWidget,
    );

    service.dispose();
  });

  testWidgets('a section that failed is not shown as empty', (tester) async {
    final client = MockClient((request) async {
      if (const ['/history', '/referral/list'].contains(request.url.path)) {
        return http.Response('', 503);
      }
      final data = request.url.path == '/account' ? {'total_points': 5} : [];
      return http.Response(jsonEncode({'code': 200, 'data': data}), 200);
    });
    final service = LoyaltyService(client: client, baseUrl: 'https://test');

    await tester.pumpWidget(
      wrapForTest(LoyaltyHomePage(walletAddress: '0x1', service: service)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('Service unavailable'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    // Inviting needs no list.
    await tester.tap(find.text('Referrals'));
    await tester.pumpAndSettle();
    expect(find.text('Invite friends'), findsOneWidget);
    expect(find.text('Service unavailable'), findsOneWidget);

    service.dispose();
  });
}
