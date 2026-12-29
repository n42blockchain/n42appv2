import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../integration_test/chat_audit_device_test.dart'
    show registerChatAuditCases;
import '../../integration_test/chat_e2ee_placeholder_device_test.dart'
    show encryptedPlaceholderFixture;
import '../../integration_test/chat_coverage_device_cases.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  Future<void> settle(WidgetTester tester, String _) => tester.pumpAndSettle();
  registerChatCoverageDeviceCases(settle);
  registerChatAuditCases(settle);
  testWidgets(
    'device placeholder has Chat localization and hides key details',
    (tester) async {
      await tester.pumpWidget(encryptedPlaceholderFixture());
      await tester.pump(const Duration(seconds: 2));
      expect(
        find.byKey(const ValueKey('chat_encrypted_placeholder')),
        findsOneWidget,
      );
      expect(find.textContaining('session key'), findsNothing);
      expect(find.byKey(const ValueKey('chat_more_panel')), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
