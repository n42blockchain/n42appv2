// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/features/mining_v1/pages/mining_settings.dart';
import 'package:n42_wallet/features/mining_v1/provider/mining_provider.dart';
import 'package:n42_wallet/features/mining_v1/provider/mining_v1_providers.dart';
import 'package:n42_wallet/features/mining_v2/pages/key_management/mining_import.dart';
import 'package:n42_wallet/features/mining_v2/pages/key_management/mining_key_list.dart';
import 'package:n42_wallet/features/mining_v2/pages/key_management/mining_output_pk.dart';
import 'package:n42_wallet/features/mining_v2/pages/key_management/mining_output_tip.dart';
import 'package:n42_wallet/features/mining_v2/pages/mining_setting.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/widget_test_helpers.dart';

const _connectivityChannel = MethodChannel(
  'dev.fluttercommunity.plus/connectivity',
);
const _miningChannel = MethodChannel('flutter_mining');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    AppConfig.isMainChainMining = true;
    globalMiningV1 = MiningProvider()..walletIndex = 4;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      ..setMockMethodCallHandler(_connectivityChannel, (call) async {
        return <String>['wifi'];
      })
      ..setMockMethodCallHandler(_miningChannel, (call) async {
        return null;
      });
  });

  tearDown(() {
    globalMiningV1.dispose();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      ..setMockMethodCallHandler(_connectivityChannel, null)
      ..setMockMethodCallHandler(_miningChannel, null);
  });

  Future<void> expectSafeBody(WidgetTester tester, Widget page) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(wrapForTest(page));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    // wrapForTest wraps the child in its own Scaffold; the page's Scaffold is
    // the nested (last) one.
    final body = tester.widget<Scaffold>(find.byType(Scaffold).last).body;
    expect(body, isA<SafeArea>(), reason: '${page.runtimeType} body');
    await tester.pumpWidget(const SizedBox.shrink());
  }

  testWidgets('V1 MiningSettings body is safe-area aware', (tester) async {
    await expectSafeBody(tester, const MiningSettings());
  });

  testWidgets('V2 MiningSetting body is safe-area aware', (tester) async {
    await expectSafeBody(tester, const MiningSetting());
  });

  testWidgets('MiningImport body is safe-area aware', (tester) async {
    await expectSafeBody(tester, const MiningImport());
  });

  testWidgets('MiningKeyList body is safe-area aware', (tester) async {
    await expectSafeBody(tester, const MiningKeyList());
  });

  testWidgets('MiningOutputTip body is safe-area aware', (tester) async {
    await expectSafeBody(
      tester,
      const MiningOutputTip(value: {'publicKey': 'fixture'}),
    );
  });

  testWidgets('MiningOutputPk body is safe-area aware', (tester) async {
    await expectSafeBody(
      tester,
      const MiningOutputPk(value: {'publicKey': 'fixture'}),
    );
  });
}
