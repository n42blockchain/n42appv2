import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/features/mining_v2/api/mining_api.dart';
import 'package:n42_wallet/features/mining_v2/models/mining_withdrawals_daily.dart';
import 'package:n42_wallet/features/mining_v2/provider/mining_v2_provider.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

import '../../../helpers/widget_test_helpers.dart';

const _oneN = '1000000000000000000';

String _day(DateTime d) =>
    '${d.year}-${'${d.month}'.padLeft(2, '0')}-${'${d.day}'.padLeft(2, '0')}';

class _Api extends MiningApi {
  _Api() : super.init();

  /// Daily answers per address, held back until completed.
  final daily = <String, Completer<MessageModel>>{};

  @override
  Future<MessageModel> getMiningWithdrawalsDaily(
    String endDay,
    String address,
  ) => (daily[address] ??= Completer()).future;

  @override
  Future<MessageModel> getMiningWithdrawalsDailySummary(String address) async =>
      MessageModel()..data = _oneN;

  void answer(String address, String amount) =>
      (daily[address] ??= Completer()).complete(
        MessageModel()
          ..data = [MiningWithdrawalsDaily(3, _day(DateTime.now()), amount)],
      );
}

void main() {
  Future<(MiningV2Provider, _Api)> build(WidgetTester tester) async {
    await tester.pumpWidget(
      wrapForTest(
        Builder(
          builder: (context) {
            AppGlobals.appContext = context;
            return const SizedBox();
          },
        ),
      ),
    );
    final api = _Api();
    final mining = MiningV2Provider()
      ..debugMiningApi = api
      ..depositsEnable = true
      ..address = '0xA';
    addTearDown(mining.dispose);
    return (mining, api);
  }

  testWidgets('a refresh replaces the chart labels', (tester) async {
    final (mining, api) = await build(tester);
    api.answer('0xA', _oneN);
    await mining.getMiningWithdrawalsDaily();
    await mining.getMiningWithdrawalsDaily();
    expect(mining.barChartTitle, hasLength(kMiningHistoryDays));
    mining.endWithdrawalTimer();
  });

  testWidgets('the chart tooltip shows the same amount as the panel', (
    tester,
  ) async {
    final (mining, api) = await build(tester);
    api.answer('0xA', _oneN);
    await mining.getMiningWithdrawalsDaily();
    expect(mining.todayCycleRewardsValue, 1);
    expect(mining.barChartAlertMessageList.last.titles.last, '1 N');
    mining.endWithdrawalTimer();
  });

  testWidgets('a late answer for the previous wallet is dropped', (
    tester,
  ) async {
    final (mining, api) = await build(tester);
    final first = mining.getMiningWithdrawalsDaily();
    mining.address = '0xB';
    final second = mining.getMiningWithdrawalsDaily();
    api.answer('0xA', '9$_oneN');
    await first;
    expect(mining.todayCycleRewardsValue, 0);
    expect(mining.isLoading7DayData, isTrue);
    api.answer('0xB', _oneN);
    await second;
    expect(mining.todayCycleRewardsValue, 1);
    expect(mining.isLoading7DayData, isFalse);
    mining.endWithdrawalTimer();
  });

  testWidgets('switching wallets clears the previous figures', (tester) async {
    final (mining, api) = await build(tester);
    api.answer('0xA', _oneN);
    await mining.getMiningWithdrawalsDaily();
    mining.balanceInBeacon = 32;
    mining.walletNBalance = 100;
    mining.endWithdrawalTimer();
    mining.resetData();
    expect(mining.todayCycleRewardsValue, 0);
    expect(mining.miningTotalRevenue, 0);
    expect(mining.balanceInBeacon, 0);
    expect(mining.walletNBalance, isNull);
    expect(mining.totalRevenueKnown, isFalse);
    expect(mining.isShowDefaultBar, isTrue);
  });
}
