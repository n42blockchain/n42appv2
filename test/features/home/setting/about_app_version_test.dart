import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/home/setting/about_app.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../helpers/widget_test_helpers.dart';

class _OfflineClient implements HttpClient {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw const SocketException('offline');
}

class _Offline extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) => _OfflineClient();
}

void main() {
  testWidgets('a failed version check does not claim the latest version', (
    tester,
  ) async {
    final previous = HttpOverrides.current;
    HttpOverrides.global = _Offline();
    addTearDown(() => HttpOverrides.global = previous);
    PackageInfo.setMockInitialValues(
      appName: 'N42',
      packageName: 'ai.n42.www',
      version: '2.5.0',
      buildNumber: '100',
      buildSignature: '',
    );

    await tester.pumpWidget(wrapForTest(const AboutApp()));
    await tester.pumpAndSettle();

    expect(find.text('v 2.5.0 (100)'), findsOneWidget);
    expect(find.text(S.current.g_key_v_k4), findsNothing);
  });
}
