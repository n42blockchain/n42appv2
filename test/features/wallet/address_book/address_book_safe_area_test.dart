// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/features/sqlite/app_database.dart';
import 'package:n42_wallet/features/wallet/models/address_book_model.dart';
import 'package:n42_wallet/features/wallet/pages/address_book/add_address_page.dart';
import 'package:n42_wallet/features/wallet/pages/address_book/address_book_list.dart';
import 'package:n42_wallet/features/wallet/pages/address_book/choose_coins_page.dart';
import 'package:n42_wallet/features/wallet/pages/address_book/edit_address_page.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/shared/domain/entities/user_info.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../../helpers/widget_test_helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const native = MethodChannel('trustdart');
  const toast = MethodChannel('PonnamKarthik/fluttertoast');

  late Directory directory;
  late Database database;
  UserInfo? previousUser;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfiNoIsolate;
  });

  setUp(() async {
    directory = Directory.systemTemp.createTempSync('address_book_safe_area_');
    await databaseFactory.setDatabasesPath(directory.path);
    database = await AppDatabase().database;
    previousUser = AppGlobals.userInfo;
    AppGlobals.userInfo = UserInfo(uuid: 'address-book-owner');

    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(native, (call) async => false);
    messenger.setMockMethodCallHandler(toast, (call) async => true);
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      return call.method == 'Clipboard.getData' ? null : null;
    });
  });

  tearDown(() async {
    await database.close();
    await databaseFactory.setDatabasesPath(Directory.systemTemp.path);
    directory.deleteSync(recursive: true);
    AppGlobals.userInfo = previousUser;
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(native, null);
    messenger.setMockMethodCallHandler(toast, null);
    messenger.setMockMethodCallHandler(SystemChannels.platform, null);
  });

  Future<void> expectSafeBody(WidgetTester tester, Widget page) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      wrapForTest(
        page,
        overrides: [
          wapBridgeProvider.overrideWith((ref) => WalletActionProvider()),
        ],
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    // widget_test_helpers wraps every child in its own Scaffold; the page's
    // Scaffold is the nested (last) one.
    final body = tester.widget<Scaffold>(find.byType(Scaffold).last).body;
    expect(body, isA<SafeArea>(), reason: '${page.runtimeType} body');
    await tester.pumpWidget(const SizedBox.shrink());
  }

  testWidgets('Address Book list body is safe-area aware', (tester) async {
    await expectSafeBody(tester, const AddressBookList());
  });

  testWidgets('Add address body is safe-area aware', (tester) async {
    await expectSafeBody(tester, const AddAddressPage());
  });

  testWidgets('Edit address body is safe-area aware', (tester) async {
    await expectSafeBody(
      tester,
      EditAddressPage(
        info: AddressBookModel.fromJson({
          'id': 1,
          'coinName': 'BTC',
          'coinIcon': '',
          'address': 'synthetic-address',
          'name': 'Synthetic recipient',
          'desc': '',
        }),
      ),
    );
  });

  testWidgets('Choose coins body is safe-area aware', (tester) async {
    await expectSafeBody(tester, const ChooseCoinsPage());
  });
}
