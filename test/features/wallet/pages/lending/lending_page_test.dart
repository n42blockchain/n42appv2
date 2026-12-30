import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/pages/lending/lending_page.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../../../helpers/widget_test_helpers.dart';

void main() {
  testWidgets('a failed load is an error with retry, not "no markets"', (
    tester,
  ) async {
    var calls = 0;
    await tester.pumpWidget(
      wrapForTest(
        LendingPage(
          chainId: 1,
          walletAddress: '0xsynthetic',
          reservesLoader: (chainId, {bool throwOnError = false}) async {
            calls++;
            if (throwOnError) throw StateError('down');
            return [];
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text(S.current.g_key_5), findsOneWidget);
    expect(find.text(S.current.g_ui3_no_markets), findsNothing);
    await tester.tap(find.text(S.current.g_key_retry));
    await tester.pumpAndSettle();
    expect(calls, 2);
  });
}
