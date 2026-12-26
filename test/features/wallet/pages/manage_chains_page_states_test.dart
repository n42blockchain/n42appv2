import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/pages/manage_chains_page.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/wallet/widgets/transaction_rows_skeleton.dart';

import '../../../helpers/widget_test_helpers.dart';

void main() {
  testWidgets('no chains shows an explanation instead of a blank page', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapForTest(
        const ManageChainsPage(),
        overrides: [
          wapBridgeProvider.overrideWith((ref) => WalletActionProvider()),
        ],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(AppEmptyState), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('chains still being derived show a skeleton', (tester) async {
    await tester.pumpWidget(
      wrapForTest(
        const ManageChainsPage(),
        overrides: [
          wapBridgeProvider.overrideWith(
            (ref) => WalletActionProvider()..buildwallet = true,
          ),
        ],
      ),
    );
    await tester.pump();
    expect(find.byType(TransactionRowsSkeleton), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
