import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/identity/pages/id_hub_sign_page.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../helpers/widget_test_helpers.dart';

class _Adapter implements LegacyWalletActionProviderAdapter {
  String owner = '';
  @override
  dynamic getAddress(String coinKey, {String addrType = 'legacy'}) => owner;
  @override
  List<CoinModel> get coinModels => [];
  @override
  dynamic noSuchMethod(Invocation i) => null;
}

void main() {
  final adapter = _Adapter();
  globalWapAdapter = adapter;

  Future<void> open(WidgetTester tester, String hub) async {
    await tester.pumpWidget(
      wrapForTest(IdHubSignPage(sessionId: 'not-a-uuid', hubUrl: hub)),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a failed load can be retried and runs the checks again', (
    tester,
  ) async {
    await open(tester, 'https://id.n42.world');
    expect(find.text(S.current.g_ui3_idhub_unlock_wallet), findsOneWidget);

    adapter.owner = '0x1111111111111111111111111111111111111111';
    await tester.tap(find.text(S.current.g_key_retry));
    await tester.pumpAndSettle();
    // Past the wallet check, now stopped by the session id check.
    expect(find.text(S.current.g_ui3_idhub_unlock_wallet), findsNothing);
    expect(find.text('Invalid session id'), findsOneWidget);
  });

  testWidgets('an untrusted server is blocked without a retry', (tester) async {
    await open(tester, 'https://evil.example');
    expect(find.text(S.current.g_ui3_idhub_untrusted_server), findsOneWidget);
    expect(find.text(S.current.g_key_retry), findsNothing);
  });
}
