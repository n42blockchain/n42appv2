import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/core/utils/event_bus.dart';
import 'package:n42_wallet/features/mining_v1/pages/mining_home_page.dart';
import 'package:n42_wallet/features/mining_v1/provider/mining_provider.dart';
import 'package:n42_wallet/features/mining_v1/provider/mining_v1_providers.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';
import 'package:n42_wallet/features/widgets/empty.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/widget_test_helpers.dart';

const _miningChannel = MethodChannel('flutter_mining');

class _Wallet extends Fake implements LegacyWalletActionProviderAdapter {
  @override
  int walletIndex = 1;

  @override
  bool isWalletReady = true;

  @override
  List<WalletInfo> walletInfoLsit = [WalletInfo(), WalletInfo()];

  @override
  String get walletDataOwnerUuid => 'wallet-owner';
}

class _MiningProbe extends MiningProvider {
  final checkedIndices = <int>[];

  @override
  Future<void> checkAddressMiningStatus({int wIndex = -1}) async {
    checkedIndices.add(wIndex == -1 ? walletIndex : wIndex);
  }
}

void main() {
  setUpAll(() => globalWapAdapter = _Wallet());
  final nativeCalls = <String>[];
  late _MiningProbe mining;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    final wallet = globalWapAdapter as _Wallet;
    wallet.isWalletReady = true;
    mining = _MiningProbe();
    globalMiningV1 = mining;
    nativeCalls.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_miningChannel, (call) async {
          final request = jsonDecode(call.arguments as String) as Map;
          nativeCalls.add(request['type'] as String);
          return jsonEncode({'code': 0, 'data': 'stopped'});
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_miningChannel, null);
    mining.dispose();
  });

  testWidgets('switching to V1 and refreshing use the selected wallet', (
    tester,
  ) async {
    await tester.pumpWidget(wrapForTest(const SizedBox()));
    eventBus.fire(
      const EventPublic(
        EventPublicType.selectWallet,
        intValue: 1,
        stringValue: 'wallet',
      ),
    );
    await tester.pump();
    await tester.pumpWidget(wrapForTest(const MiningHomePage()));
    await tester.pumpAndSettle();

    expect(mining.checkedIndices, [1]);
    expect(nativeCalls, isNot(contains('start')));
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();

    final wallet = globalWapAdapter as _Wallet;
    final sp = SPUtil();
    await sp.setIsMainChainMining(false);
    await sp.setMiningOpen(true);
    wallet.isWalletReady = false;
    await tester.pumpWidget(wrapForTest(const MiningHomePage()));
    await tester.pumpAndSettle();
    expect(mining.checkedIndices, [1]);

    wallet.isWalletReady = true;
    tester.widget<EmptyView>(find.byType(EmptyView)).onPressed!();
    await tester.pumpAndSettle();
    expect(mining.checkedIndices, [1, 1]);
    expect(await sp.getIsMainChainMining(), isTrue);
    expect(await sp.getOpenMining(), isFalse);
    expect(nativeCalls, isNot(contains('start')));
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });
}
