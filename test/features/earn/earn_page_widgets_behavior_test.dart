import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/earn/pages/earn_page.dart';
import 'package:n42_wallet/features/earn/pages/earn_page_widgets.dart';
import 'package:n42_wallet/features/earn/provider/earn_provider.dart';
import 'package:n42_wallet/features/staking/models/staking_models.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../helpers/widget_test_helpers.dart';

class _WidgetsHarness extends EarnPage {
  const _WidgetsHarness({required this.earnState, this.onTap});

  final EarnState earnState;
  final VoidCallback? onTap;

  @override
  ConsumerState<EarnPage> createState() => _WidgetsHarnessState();
}

class _WidgetsHarnessState extends ConsumerState<EarnPage>
    with EarnPageWidgetsMixin {
  @override
  Widget build(BuildContext context) {
    final harness = widget as _WidgetsHarness;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            buildEarningsCard(context, harness.earnState),
            Row(
              children: [
                buildFeatureCard(
                  context,
                  title: 'Stake',
                  icon: Icons.savings,
                  onTap: harness.onTap,
                ),
                buildToolItem(
                  context,
                  icon: Icons.swap_horiz,
                  label: 'Swap',
                  onTap: harness.onTap,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> pumpHarness(
    WidgetTester tester,
    EarnState state, {
    VoidCallback? onTap,
  }) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      wrapForTest(_WidgetsHarness(earnState: state, onTap: onTap)),
    );
  }

  testWidgets('a total that is still loading is a dash', (tester) async {
    await pumpHarness(tester, const EarnState(positionsLoading: true));

    expect(find.text('—'), findsOneWidget);
    expect(find.text(S.current.g_key_stake_updating), findsOneWidget);
    expect(find.textContaining('\$'), findsNothing);
  });

  testWidgets('a wallet without positions has a known zero', (tester) async {
    var taps = 0;
    await pumpHarness(tester, const EarnState(), onTap: () => taps++);

    expect(find.text('\$0.00'), findsOneWidget);
    await tester.tap(find.text('Stake'));
    await tester.tap(find.text('Swap'));
    expect(taps, 2);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a missing price and a failed lookup name their reason', (
    tester,
  ) async {
    final position = StakingPosition(
      id: 'p',
      protocol: StakingProtocols.solNative,
      stakedAmount: BigInt.from(2000000000),
      rewardsEarned: BigInt.zero,
      pendingRewards: BigInt.zero,
      stakedAt: DateTime(2026),
      status: StakingPositionStatus.active,
    );
    await pumpHarness(tester, EarnState(activePositions: [position]));
    expect(find.text('—'), findsOneWidget);
    expect(find.text(S.current.g_wallet_prices_unavailable), findsOneWidget);

    await pumpHarness(tester, const EarnState(positionsIncomplete: true));
    expect(find.text('—'), findsOneWidget);
    expect(find.text(S.current.g_audit_defi_error), findsOneWidget);
    expect(find.text('\$0.00'), findsNothing);
  });
}
