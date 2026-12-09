// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/enums/mining_engine_kind.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/features/home/setting/setting_home_page.dart';
import 'package:n42_wallet/features/home/setting/setting_sys_language.dart';
import 'package:n42_wallet/features/home/setting/setting_theme.dart';
import 'package:n42_wallet/features/mining_v3/pages/mobileverify_debug_page.dart';

import '../../../helpers/widget_test_helpers.dart';

class _SettingsSpUtil extends SPUtil {
  @override
  Future<String?> getSysLang() async => null;

  @override
  Future<int?> getThemeMode() async => null;

  @override
  Future<int?> getAccentColor() async => null;

  @override
  Future<MiningEngineKind> getMiningEngine() async => MiningEngineKind.v2;
}

void main() {
  Future<void> expectSafeBody(WidgetTester tester, Widget page) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      wrapForTest(
        page,
        overrides: [spUtilProvider.overrideWithValue(_SettingsSpUtil())],
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    // wrapForTest wraps the child in its own Scaffold; the page's Scaffold is
    // the nested (last) one.
    final body = tester.widget<Scaffold>(find.byType(Scaffold).last).body;
    expect(body, isA<SafeArea>(), reason: '${page.runtimeType} body');
    await tester.pumpWidget(const SizedBox.shrink());
  }

  testWidgets('Settings home body is safe-area aware', (tester) async {
    await expectSafeBody(tester, const SettingHomePage());
  });

  testWidgets('System language body is safe-area aware', (tester) async {
    await expectSafeBody(tester, const SettingSysLanguage('en'));
  });

  testWidgets('Theme settings body is safe-area aware', (tester) async {
    await expectSafeBody(tester, const SettingTheme());
  });

  testWidgets('Mining v3 debug page body is safe-area aware', (tester) async {
    await expectSafeBody(tester, const MobileVerifyDebugPage());
  });
}
