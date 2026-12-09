// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/aa/models/smart_account.dart';
import 'package:n42_wallet/features/wallet/pages/aa/aa_account_create_page.dart';
import 'package:n42_wallet/features/wallet/pages/aa/aa_account_detail_page.dart';
import 'package:n42_wallet/features/wallet/pages/aa/aa_account_list_page.dart';
import 'package:n42_wallet/features/wallet/pages/aa/aa_batch_transaction_page.dart';
import 'package:n42_wallet/features/wallet/pages/aa/aa_home_page.dart';
import 'package:n42_wallet/features/wallet/pages/aa/aa_send_page.dart';
import 'package:n42_wallet/features/wallet/pages/aa/paymaster_select_page.dart';
import 'package:n42_wallet/features/wallet/pages/aa/session_key_manage_page.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/paymaster_option_card.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../../../helpers/widget_test_helpers.dart';

const _owner = '0x1111111111111111111111111111111111111111';

class _FailFastHttpClient implements HttpClient {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw const SocketException('Unexpected HTTP in AA safe-area test');
}

class _FailFastHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) =>
      _FailFastHttpClient();
}

SmartAccount _account() => SmartAccount(
  address: '0x2222222222222222222222222222222222222222',
  type: SmartAccountType.simpleAccount,
  ownerAddress: _owner,
  state: SmartAccountState.notDeployed,
  chainId: 1,
  salt: BigInt.zero,
  factoryAddress: '0x${'f' * 40}',
  createdAt: DateTime(2026, 1, 1),
);

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });
  setUp(() => HttpOverrides.global = _FailFastHttpOverrides());
  tearDown(() => HttpOverrides.global = null);

  Future<void> expectSafeBody(WidgetTester tester, Widget page) async {
    await tester.pumpWidget(wrapForTest(page));
    await tester.pump(const Duration(milliseconds: 100));
    // widget_test_helpers wraps every child in its own Scaffold; the page's
    // Scaffold is the nested (last) one.
    final body = tester.widget<Scaffold>(find.byType(Scaffold).last).body;
    expect(body, isA<SafeArea>(), reason: '${page.runtimeType} body');
    await tester.pumpWidget(const SizedBox.shrink());
  }

  testWidgets('AA Home body is safe-area aware', (tester) async {
    await expectSafeBody(
      tester,
      AAHomePage(
        walletAddress: _owner,
        accountInfo: AAAccountInfo(smartAccounts: {}),
      ),
    );
  });

  testWidgets('AA account create body is safe-area aware', (tester) async {
    await expectSafeBody(tester, AAAccountCreatePage(ownerAddress: _owner));
  });

  testWidgets('AA account list body is safe-area aware', (tester) async {
    await expectSafeBody(
      tester,
      AAAccountListPage(
        walletAddress: _owner,
        accountInfo: AAAccountInfo(smartAccounts: {}),
      ),
    );
  });

  testWidgets('AA account detail body is safe-area aware', (tester) async {
    await expectSafeBody(
      tester,
      AAAccountDetailPage(account: _account(), walletAddress: _owner),
    );
  });

  testWidgets('AA send body is safe-area aware', (tester) async {
    await expectSafeBody(
      tester,
      AASendPage(account: _account(), walletAddress: _owner),
    );
  });

  testWidgets('AA batch transaction body is safe-area aware', (tester) async {
    await expectSafeBody(
      tester,
      AABatchTransactionPage(account: _account(), walletAddress: _owner),
    );
  });

  testWidgets('AA session key body is safe-area aware', (tester) async {
    await expectSafeBody(tester, SessionKeyManagePage(account: _account()));
  });

  testWidgets('AA paymaster select body is safe-area aware', (tester) async {
    await expectSafeBody(
      tester,
      PaymasterSelectPage(
        currentOption: PaymasterOption.none,
        chainId: 1,
        loadOptionsForTesting: (_, _) async => const [PaymasterOption.none],
      ),
    );
  });
}
