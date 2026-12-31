import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/core/providers/service_providers.dart';
import 'package:n42_wallet/features/mining/presentation/providers/mining_providers.dart';
import 'package:n42_wallet/features/mining_v2/pages/mining_full_node_v2.dart';
import 'package:n42_wallet/features/mining_v2/pages/mining_node_detail_page.dart';
import 'package:n42_wallet/features/mining_v2/pages/mining_today_v2.dart';
import 'package:n42_wallet/features/mining_v2/provider/mining_v2_provider.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../helpers/widget_test_helpers.dart';

void main() {
  Future<void> mount(
    WidgetTester tester,
    Widget page,
    MiningV2Provider mining, {
    double scale = 1,
  }) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final previous = AppConfig.isMainChainMining;
    AppConfig.isMainChainMining = true;
    addTearDown(() => AppConfig.isMainChainMining = previous);
    await tester.pumpWidget(
      wrapForTest(
        page,
        textScaler: TextScaler.linear(scale),
        overrides: [
          miningBridgeProvider.overrideWith((ref) => mining),
          walletServiceProvider.overrideWithValue(null),
        ],
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  }

  testWidgets('staked wallet shows no zero rewards before the first answer', (
    tester,
  ) async {
    await mount(
      tester,
      const MiningTodayV2(),
      MiningV2Provider()..depositsEnable = true,
      scale: 1.3,
    );
    expect(find.text('0.000000 N'), findsNothing);
    expect(find.text('\$0.0'), findsNothing);
    expect(find.text('0.00%'), findsNothing);
    expect(find.text('—'), findsWidgets);
  });

  testWidgets('a value without a price is unknown', (tester) async {
    await mount(
      tester,
      const MiningTodayV2(),
      MiningV2Provider()
        ..depositsEnable = true
        ..isShowDefaultBar = false
        ..barChartTitle = ['1', '2', '3', '4', '5', '6', '7']
        ..miningTotalRevenue = 2.75
        ..totalRevenueKnown = true,
    );
    expect(find.text('2.750000 N'), findsOneWidget);
    expect(find.text('\$0.0'), findsNothing);
  });

  testWidgets('an unread total or wallet balance is unknown', (tester) async {
    await mount(
      tester,
      const MiningTodayV2(),
      MiningV2Provider()
        ..depositsEnable = true
        ..isShowDefaultBar = false
        ..barChartTitle = ['1', '2', '3', '4', '5', '6', '7']
        ..todayCycleRewardsValue = 1
        ..yesterdayCycleRewardsValue = 1
        ..nPrice = 4,
    );
    expect(find.text('0.000000 N'), findsNothing);
    expect(find.text('\$0.0'), findsNothing);

    await mount(tester, const MiningTodayV2(), MiningV2Provider());
    expect(find.text('0.00'), findsNothing);
  });

  testWidgets('an unread activation time is not shown as now', (tester) async {
    await mount(
      tester,
      const MiningNodeDetailPage(),
      MiningV2Provider()
        ..depositsEnable = true
        ..miningKeypart = {'publicKey': '0x1234567890abcdef'},
    );
    expect(find.textContaining('${DateTime.now().year}-'), findsNothing);
  });

  testWidgets('an unread balance is not called insufficient', (tester) async {
    await mount(tester, const MiningFullNodeV2(nNum: 32), MiningV2Provider());
    expect(find.text(S.current.g_mining_key_43), findsNothing);
    expect(find.textContaining(': 0 N'), findsNothing);
    expect(find.text(S.current.g_key_retry), findsOneWidget);
  });
}
