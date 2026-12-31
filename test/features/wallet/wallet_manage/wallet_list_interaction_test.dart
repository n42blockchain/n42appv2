import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_manage/wallet_list.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_manage/wallet_manage.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../../helpers/widget_test_helpers.dart';

class _Store extends WalletActionProvider {
  _Store(this.wallets);

  final List<WalletInfo> wallets;

  @override
  List<WalletInfo> get walletInfoLsit => wallets;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const toast = MethodChannel('PonnamKarthik/fluttertoast');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  setUp(() => messenger.setMockMethodCallHandler(toast, (_) async => true));
  tearDown(() => messenger.setMockMethodCallHandler(toast, null));

  Future<void> open(WidgetTester tester, List<WalletInfo> wallets) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      wrapForTest(
        const WalletList(),
        overrides: [
          wapBridgeProvider.overrideWith(
            (ref) => _Store(wallets)..walletIndex = 0,
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('password gate closes cleanly and blocks a wrong password', (
    tester,
  ) async {
    await open(tester, [
      WalletInfo(walletName: 'Locked', password: 'Synthetic8!'),
    ]);
    await tester.tap(find.text('Locked'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'wrong');
    await tester.tap(find.text(S.current.g_key_78));
    await tester.pumpAndSettle();
    // The dialog still paints its field while it fades out.
    expect(tester.takeException(), isNull);
    expect(find.byType(WalletManage), findsNothing);
    await tester.pump(const Duration(seconds: 8));
  });

  testWidgets('long lists build only the visible wallets', (tester) async {
    await open(tester, [
      for (var i = 0; i < 60; i++) WalletInfo(walletName: 'Wallet $i'),
    ]);
    expect(find.text('Wallet 0'), findsOneWidget);
    expect(find.byType(Slidable).evaluate().length, lessThan(30));
  });
}
