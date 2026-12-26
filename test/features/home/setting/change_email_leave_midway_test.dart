import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/features/home/setting/change_email_api.dart';
import 'package:n42_wallet/features/home/setting/change_email_page.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/shared/domain/entities/user_info.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/widget_test_helpers.dart';

class _Api implements ChangeEmailApi {
  final update = Completer<void>();

  @override
  Future<dynamic> sendUpdateEmailCode(String newEmail) async {}

  @override
  Future<dynamic> verifyUpdateEmailCode(String code) async {}

  @override
  Future<dynamic> updateEmail({
    required String newEmail,
    required String code,
  }) => update.future;
}

void main() {
  testWidgets('an email changed on the server is saved after leaving', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    final previous = AppGlobals.userInfo;
    AppGlobals.userInfo = UserInfo.fromJson({
      'uuid': 'u1',
      'email': 'old@example.com',
    });
    addTearDown(() => AppGlobals.userInfo = previous);
    final api = _Api();
    late WidgetRef ref;

    await tester.pumpWidget(
      wrapForTest(
        Consumer(
          builder: (context, r, _) {
            ref = r;
            return TextButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChangeEmailPage(apiForTesting: api),
                ),
              ),
              child: const Text('open'),
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('change_email_email_field')),
      'new@example.com',
    );
    await tester.tap(find.text(S.current.g_ui_send_code));
    await tester.pump(const Duration(seconds: 1));
    await tester.enterText(find.byType(TextField), '123456');
    await tester.tap(
      find.widgetWithText(FilledButton, S.current.g_ui_verify_code),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text(S.current.g_ui_update_email));
    await tester.pump();

    await tester.pageBack();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(ChangeEmailPage), findsNothing);
    api.update.complete();
    await tester.pump(const Duration(seconds: 5));

    expect(ref.read(currentUserProvider)?.email, 'new@example.com');
  });
}
