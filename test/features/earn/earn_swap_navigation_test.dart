import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/earn/pages/earn_page.dart';
import 'package:n42_wallet/features/earn/pages/earn_page_logic.dart';
import 'package:n42_wallet/features/wallet/pages/ast_swap/swap_ast_home.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../helpers/widget_test_helpers.dart';

class _SwapNavHarness extends EarnPage {
  const _SwapNavHarness();

  @override
  ConsumerState<EarnPage> createState() => _SwapNavHarnessState();
}

class _SwapNavHarnessState extends ConsumerState<EarnPage>
    with EarnPageLogicMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TextButton(
        onPressed: () => navigateToSwap(context),
        child: const Text('Open Swap'),
      ),
    );
  }
}

class _WalletStore extends WalletActionProvider {
  @override
  Map<String, dynamic> get walletMap => const {};
}

void main() {
  testWidgets('Earn Swap opens Swap to N directly without a selection sheet', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapForTest(
        const _SwapNavHarness(),
        overrides: [wapBridgeProvider.overrideWith((ref) => _WalletStore())],
      ),
    );
    await tester.tap(find.text('Open Swap'));
    await tester.pumpAndSettle();

    expect(find.byType(SwapAstHome), findsOneWidget);
    expect(
      find.text(
        S.of(tester.element(find.byType(SwapAstHome))).g_key_earn_select_swap,
      ),
      findsNothing,
    );
  });
}
