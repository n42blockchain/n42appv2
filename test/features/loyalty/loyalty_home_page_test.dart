import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';

import '../../helpers/test_current_user.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:n42_wallet/features/loyalty/models/loyalty_models.dart';
import 'package:n42_wallet/features/loyalty/pages/loyalty_home_page.dart';
import 'package:n42_wallet/features/loyalty/services/loyalty_service.dart';

import '../../helpers/widget_test_helpers.dart';

void main() {
  const walletA = '0x1111111111111111111111111111111111111111';
  const walletB = '0x2222222222222222222222222222222222222222';

  testWidgets('offchain check-in never claims chain confirmation or rewards', (
    tester,
  ) async {
    final paths = <String>[];
    final service = LoyaltyService(
      offchain: true,
      client: MockClient((request) async {
        paths.add(request.url.path);
        final data = switch (request.url.pathSegments.last) {
          'challenge' => {'nonce': 'a' * 64},
          'verify' => {'ledger': 'offchain', 'token': 'b' * 64},
          'account' => {'ledger': 'offchain', 'wallet_address': walletA},
          'tasks' => [
            {'id': 'daily-checkin', 'points': 10},
          ],
          'check-in' => {'points_earned': 10, 'ledger': 'offchain'},
          _ => [],
        };
        return http.Response(jsonEncode({'data': data}), 200);
      }),
    );
    addTearDown(service.dispose);
    await service.signIn(walletA, (_) async => '0x${'1' * 130}');
    await tester.pumpWidget(
      wrapForTest(LoyaltyHomePage(walletAddress: walletA, service: service)),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();
    expect(find.text('Off-chain points +10'), findsOneWidget);
    expect(find.text('Referrals'), findsNothing);
    expect(find.text('Rewards'), findsNothing);
    expect(paths, isNot(contains('/loyalty/v1/rewards')));
    expect(paths, isNot(contains('/loyalty/v1/referral/list')));
  });

  testWidgets('local points use signing ETH model and stop on owner change', (
    tester,
  ) async {
    final user = TestCurrentUser('');
    final wallet = _Wallet()..select(walletA);
    wallet.coinModels.addAll([
      ...wallet.coinList,
      CoinModel()
        ..coin = {'coinType': 'ETH'}
        ..address = walletB,
    ]);
    final service = LoyaltyService(offchain: true);
    addTearDown(service.dispose);
    await tester.pumpWidget(
      wrapForTest(
        LoyaltyWalletPage(ownerUuid: 'alice', service: service),
        overrides: [
          currentUserProvider.overrideWith((ref) => user),
          wapBridgeProvider.overrideWith((ref) => wallet),
        ],
      ),
    );
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<LoyaltyHomePage>(find.byType(LoyaltyHomePage))
          .walletAddress,
      walletB,
    );
    user.select('bob');
    await tester.pumpAndSettle();
    expect(find.byType(FilledButton), findsNothing);
  });

  testWidgets(
    'offchain login waits for confirmation and cancel sends no signature',
    (tester) async {
      final requests = <String>[];
      final service = LoyaltyService(
        offchain: true,
        client: MockClient((request) async {
          requests.add(request.url.path);
          return http.Response(
            jsonEncode({
              'data': {'nonce': 'a' * 64},
            }),
            200,
          );
        }),
      );
      addTearDown(service.dispose);
      await tester.pumpWidget(
        wrapForTest(LoyaltyHomePage(walletAddress: walletA, service: service)),
      );
      await tester.pumpAndSettle();
      expect(requests, isEmpty);
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsOneWidget);
      await tester.tap(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextButton),
        ),
      );
      await tester.pumpAndSettle();
      expect(requests, ['/loyalty/v1/auth/challenge']);
      expect(service.signedIn, false);
    },
  );

  testWidgets(
    'loyalty follows current wallet models and rejects another owner',
    (tester) async {
      final user = TestCurrentUser('alice');
      final wallet = _Wallet();
      final service = _ScriptedLoyaltyService(
        onLoad: (_) async => _snapshot(42),
      );
      addTearDown(service.dispose);
      wallet.select(walletA, ready: false);
      await tester.pumpWidget(
        wrapForTest(
          LoyaltyWalletPage(ownerUuid: 'alice', service: service),
          overrides: [
            currentUserProvider.overrideWith((ref) => user),
            wapBridgeProvider.overrideWith((ref) => wallet),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(service.loadedWallets, isEmpty);
      wallet.select(walletA);
      await tester.pumpAndSettle();
      wallet.select(walletB);
      await tester.pumpAndSettle();
      expect(find.text('42'), findsWidgets);
      user.select('bob');
      await tester.pumpAndSettle();
      expect(find.text('42'), findsNothing);
      expect(service.loadedWallets, [walletA, walletB]);
    },
  );

  testWidgets('late A load cannot replace B after same-State wallet switch', (
    tester,
  ) async {
    final pendingA = Completer<LoyaltySnapshot>();
    final service = _ScriptedLoyaltyService(
      onLoad: (wallet) =>
          wallet == walletA ? pendingA.future : Future.value(_snapshot(42)),
    );
    const pageKey = ValueKey('loyalty-account');

    await tester.pumpWidget(
      wrapForTest(
        LoyaltyHomePage(key: pageKey, walletAddress: walletA, service: service),
      ),
    );
    await tester.pumpWidget(
      wrapForTest(
        LoyaltyHomePage(key: pageKey, walletAddress: walletB, service: service),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(service.loadedWallets, [walletA, walletB]);
    expect(find.text('42'), findsWidgets);
    pendingA.complete(_snapshot(11));
    await tester.pumpAndSettle();
    expect(find.text('42'), findsWidgets);
    expect(find.text('11'), findsNothing);
    service.dispose();
  });

  testWidgets('late A load failure does not appear under B', (tester) async {
    final pendingA = Completer<LoyaltySnapshot>();
    final service = _ScriptedLoyaltyService(
      onLoad: (wallet) =>
          wallet == walletA ? pendingA.future : Future.value(_snapshot(42)),
    );
    const pageKey = ValueKey('loyalty-account');

    await tester.pumpWidget(
      wrapForTest(
        LoyaltyHomePage(key: pageKey, walletAddress: walletA, service: service),
      ),
    );
    await tester.pumpWidget(
      wrapForTest(
        LoyaltyHomePage(key: pageKey, walletAddress: walletB, service: service),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(service.loadedWallets, [walletA, walletB]);
    pendingA.completeError(StateError('A account failed'));
    await tester.pumpAndSettle();

    expect(find.text('42'), findsWidgets);
    expect(find.textContaining('A account failed'), findsNothing);
    service.dispose();
  });

  for (final succeeds in [true, false]) {
    testWidgets('late A check-in ${succeeds ? 'success' : 'error'} does not '
        'notify or refresh B', (tester) async {
      final pendingA = Completer<LoyaltyCheckInResult>();
      final service = _ScriptedLoyaltyService(
        onLoad: (wallet) =>
            Future.value(_snapshot(wallet == walletA ? 11 : 42)),
        onCheckIn: (wallet) => wallet == walletA
            ? pendingA.future
            : Future.value(const LoyaltyCheckInResult(points: 25)),
      );
      const pageKey = ValueKey('loyalty-account');

      await tester.pumpWidget(
        wrapForTest(
          LoyaltyHomePage(
            key: pageKey,
            walletAddress: walletA,
            service: service,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FilledButton));
      await tester.pump();
      expect(service.checkedInWallets, [walletA]);

      await tester.pumpWidget(
        wrapForTest(
          LoyaltyHomePage(
            key: pageKey,
            walletAddress: walletB,
            service: service,
          ),
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(service.loadedWallets, [walletA, walletB]);
      if (succeeds) {
        pendingA.complete(const LoyaltyCheckInResult(points: 25));
      } else {
        pendingA.completeError(StateError('A check-in failed'));
      }
      await tester.pumpAndSettle();

      expect(find.text('42'), findsWidgets);
      expect(find.byType(SnackBar), findsNothing);
      expect(service.loadedWallets, [walletA, walletB]);
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
      expect(service.checkedInWallets, [walletA, walletB]);
      service.dispose();
    });
  }

  testWidgets('late A check-in cannot clear B in-flight check-in', (
    tester,
  ) async {
    final pendingA = Completer<LoyaltyCheckInResult>();
    final pendingB = Completer<LoyaltyCheckInResult>();
    final service = _ScriptedLoyaltyService(
      onLoad: (wallet) => Future.value(_snapshot(wallet == walletA ? 11 : 42)),
      onCheckIn: (wallet) =>
          wallet == walletA ? pendingA.future : pendingB.future,
    );
    const pageKey = ValueKey('loyalty-account');

    await tester.pumpWidget(
      wrapForTest(
        LoyaltyHomePage(key: pageKey, walletAddress: walletA, service: service),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byType(FilledButton));
    await tester.pump();
    await tester.pumpWidget(
      wrapForTest(
        LoyaltyHomePage(key: pageKey, walletAddress: walletB, service: service),
      ),
    );
    await tester.pump();
    await tester.pump();
    await tester.tap(find.byType(FilledButton));
    await tester.pump();
    expect(service.checkedInWallets, [walletA, walletB]);

    pendingA.complete(const LoyaltyCheckInResult(points: 25));
    await tester.pump();
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
    );
    expect(service.loadedWallets, [walletA, walletB]);
    pendingB.complete(const LoyaltyCheckInResult(points: 25));
    await tester.pumpAndSettle();
    expect(service.loadedWallets, [walletA, walletB, walletB]);
    service.dispose();
  });

  testWidgets('empty wallet clears old account and disables check-in', (
    tester,
  ) async {
    final service = _ScriptedLoyaltyService(
      onLoad: (_) => Future.value(_snapshot(11)),
    );
    const pageKey = ValueKey('loyalty-account');

    await tester.pumpWidget(
      wrapForTest(
        LoyaltyHomePage(key: pageKey, walletAddress: walletA, service: service),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('11'), findsWidgets);
    await tester.pumpWidget(
      wrapForTest(
        LoyaltyHomePage(key: pageKey, walletAddress: '', service: service),
      ),
    );
    await tester.pump();

    expect(find.text('11'), findsNothing);
    expect(find.byType(FilledButton), findsNothing);
    expect(service.loadedWallets, [walletA]);
    service.dispose();
  });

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

class _ScriptedLoyaltyService extends LoyaltyService {
  _ScriptedLoyaltyService({
    required this.onLoad,
    Future<LoyaltyCheckInResult> Function(String)? onCheckIn,
  }) : onCheckIn =
           onCheckIn ?? ((_) async => const LoyaltyCheckInResult(points: 25)),
       super(
         client: MockClient((_) async => throw StateError('unexpected HTTP')),
         baseUrl: 'https://test',
       );

  final Future<LoyaltySnapshot> Function(String) onLoad;
  final Future<LoyaltyCheckInResult> Function(String) onCheckIn;
  final loadedWallets = <String>[];
  final checkedInWallets = <String>[];

  @override
  Future<LoyaltySnapshot> load(String walletAddress) {
    loadedWallets.add(walletAddress);
    return onLoad(walletAddress);
  }

  @override
  Future<LoyaltyCheckInResult> checkIn(String walletAddress) {
    checkedInWallets.add(walletAddress);
    return onCheckIn(walletAddress);
  }
}

LoyaltySnapshot _snapshot(int points) {
  return LoyaltySnapshot(
    account: LoyaltyAccount(
      totalPoints: points,
      availablePoints: points,
      usedPoints: 0,
      tier: LoyaltyTier.bronze,
      tierProgress: 0,
      nextTierPoints: 1000,
    ),
    tasks: const [
      LoyaltyTask(
        id: 'daily-checkin',
        title: 'Daily Check-in',
        description: 'Once per UTC day',
        points: 25,
        status: LoyaltyTaskStatus.available,
      ),
    ],
    rewards: const [],
    history: const [],
    referrals: const [],
    leaderboard: const [],
  );
}

class _Wallet extends WalletActionProvider {
  @override
  String get userUUID => 'alice';
  @override
  String get walletDataOwnerUuid => 'alice';
  @override
  bool hasCurrentCoinModels = false;

  void select(String address, {bool ready = true}) {
    coinList = [
      CoinModel()
        ..coin = {'coinType': 'N'}
        ..address = address,
    ];
    hasCurrentCoinModels = ready;
    refresh();
  }
}
