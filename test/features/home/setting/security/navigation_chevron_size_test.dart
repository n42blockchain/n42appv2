import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_auth_platform_interface/local_auth_platform_interface.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/home/setting/security/security_setting.dart';
import 'package:n42_wallet/features/home/widgets/nav_setting_item.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../helpers/widget_test_helpers.dart';

/// Navigation chevrons are the primary affordance for "this row is tappable".
/// A 12pt chevron tinted with textTertiary is effectively invisible on phones,
/// so the whole feature tree is kept at >= 20pt with readable subtitle tint.
class _LocalAuth extends LocalAuthPlatform {
  @override
  Future<bool> isDeviceSupported() async => true;

  @override
  Future<bool> deviceSupportsBiometrics() async => true;

  @override
  Future<List<BiometricType>> getEnrolledBiometrics() async => [
    BiometricType.fingerprint,
  ];

  @override
  Future<bool> authenticate({
    required String localizedReason,
    required Iterable<AuthMessages> authMessages,
    AuthenticationOptions options = const AuthenticationOptions(),
  }) async => true;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late LocalAuthPlatform originalAuth;

  setUp(() {
    originalAuth = LocalAuthPlatform.instance;
    LocalAuthPlatform.instance = _LocalAuth();
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
  });

  tearDown(() => LocalAuthPlatform.instance = originalAuth);

  testWidgets('Security page navigation chevrons are 20pt and readable', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(wrapForTest(const SecuritySetting()));
    await tester.pumpAndSettle();

    final chevrons = find.byIcon(Icons.chevron_right_rounded);
    // Change Email + Connected DApps.
    expect(chevrons, findsNWidgets(2));
    final context = tester.element(chevrons.first);
    final expectedColor = AppColorTokens.of(context).textSubtitle;
    for (final icon in tester.widgetList<Icon>(chevrons)) {
      expect(icon.size, 20, reason: 'navigation chevron must be 20pt');
      expect(
        icon.color,
        expectedColor,
        reason: 'chevron must use textSubtitle',
      );
    }

    final changeEmailRow = find.ancestor(
      of: find.text('Change Email'),
      matching: find.byType(InkWell),
    );
    expect(
      find.descendant(
        of: changeEmailRow,
        matching: find.byIcon(Icons.chevron_right_rounded),
      ),
      findsOneWidget,
    );
  });

  testWidgets('NavSettingItem chevron is 20pt and readable', (tester) async {
    await tester.pumpWidget(
      wrapForTest(
        NavSettingItem(
          path: 'assets/home/about/w.png',
          action: 'Website',
          callback: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    final chevron = tester.widget<Icon>(
      find.byIcon(Icons.chevron_right_rounded),
    );
    expect(chevron.size, 20);
    expect(
      chevron.color,
      AppColorTokens.of(tester.element(find.byType(Icon))).textSubtitle,
    );
  });

  test('feature navigation chevrons are not smaller than 20pt', () {
    final featuresDir = Directory('lib/features');
    final iconCall = RegExp(
      r'Icons\.(?:chevron_right\w*|arrow_forward_ios\w*)[^;]{0,180}?\bsize:\s*(?:(AppSpacing\.space(\d+))|([0-9]+(?:\.[0-9]+)?))',
      dotAll: true,
    );

    // Compact decorative arrows inside tinted circular action buttons.
    const allowlist = {
      'lib/features/wallet/widgets/feature_entry_cards_items.dart': 16.0,
      'lib/features/wallet/pages/market/market_news_tab.dart': 12.0,
    };

    const spacingSizes = {2: 4.0, 4: 8.0, 6: 12.0, 8: 16.0, 12: 24.0, 16: 32.0};

    final violations = <String>[];
    for (final file in featuresDir.listSync(recursive: true)) {
      if (file is! File || !file.path.endsWith('.dart')) continue;
      final relative = file.path.replaceAll(r'\', '/');
      final source = file.readAsStringSync();
      for (final match in iconCall.allMatches(source)) {
        final size = match.group(2) != null
            ? spacingSizes[int.parse(match.group(2)!)] ?? 0
            : double.parse(match.group(3)!);
        if (size >= 20) continue;
        final allowed = allowlist[relative];
        if (allowed != null && size == allowed) continue;
        violations.add('$relative: explicit chevron size $size < 20');
      }
    }

    expect(violations, isEmpty, reason: violations.join('\n'));
  });
}
