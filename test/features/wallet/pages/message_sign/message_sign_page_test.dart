import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/message_sign/message_sign_page.dart';
import 'package:n42_wallet/generated/l10n.dart';

import '../../../../helpers/widget_test_helpers.dart';

void main() {
  testWidgets('editing the message drops the signature of the old text', (
    tester,
  ) async {
    const channel = MethodChannel('trustdart');
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (_) async => 'signature-of-a');
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    await tester.pumpWidget(
      wrapForTest(
        MessageSignPage(
          walletInfo: WalletInfo()..walletName = 'Main',
          model: CoinModel()
            ..address = 'So1anaAddress1111111111111111111111111111111'
            ..coin = {'coinType': 'SOL', 'blockchainType': 'Solana'},
          path: "m/44'/501'/0'",
        ),
      ),
    );
    await tester.pumpAndSettle();
    // The signer is shown in full.
    expect(
      find.text('So1anaAddress1111111111111111111111111111111'),
      findsOneWidget,
    );

    await tester.enterText(find.byType(TextField), 'message a');
    await tester.tap(find.text(S.current.g_key_msgsign_btn));
    await tester.pumpAndSettle();
    expect(find.text('signature-of-a'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'message b');
    await tester.pumpAndSettle();
    expect(find.text('signature-of-a'), findsNothing);
  });
}
