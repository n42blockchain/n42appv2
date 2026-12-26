import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/features/sqlite/app_database.dart';
import 'package:n42_wallet/features/wallet/models/address_book_model.dart';
import 'package:n42_wallet/features/wallet/pages/address_book/address_book_list.dart';
import 'package:n42_wallet/features/wallet/pages/address_book/edit_address_page.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/shared/domain/entities/user_info.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../../helpers/widget_test_helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const native = MethodChannel('trustdart');
  const toast = MethodChannel('PonnamKarthik/fluttertoast');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  late Directory directory;
  late Database database;
  UserInfo? previousUser;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfiNoIsolate;
  });

  setUp(() async {
    directory = Directory.systemTemp.createTempSync('address_book_failure_');
    await databaseFactory.setDatabasesPath(directory.path);
    database = await AppDatabase().database;
    previousUser = AppGlobals.userInfo;
    AppGlobals.userInfo = UserInfo(uuid: 'address-book-owner');
    messenger.setMockMethodCallHandler(native, (_) async => true);
    messenger.setMockMethodCallHandler(toast, (_) async => true);
    for (final name in ['Alice', 'Bob']) {
      await database.insert('AddressBook', {
        'coinName': 'N',
        'coinIcon': '',
        'address': 'synthetic-$name',
        'name': name,
        'desc': '',
        'userUuid': 'address-book-owner',
      });
    }
  });

  tearDown(() async {
    await database.close();
    await databaseFactory.setDatabasesPath(Directory.systemTemp.path);
    directory.deleteSync(recursive: true);
    AppGlobals.userInfo = previousUser;
    messenger.setMockMethodCallHandler(native, null);
    messenger.setMockMethodCallHandler(toast, null);
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> open(WidgetTester tester, Widget page) async {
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
    await settle(tester);
  }

  testWidgets('contact comes back when a confirmed delete fails', (
    tester,
  ) async {
    await tester.runAsync(
      () => database.execute(
        'CREATE TRIGGER refuse BEFORE DELETE ON AddressBook '
        "BEGIN SELECT RAISE(ABORT, 'synthetic'); END",
      ),
    );
    await open(tester, const AddressBookList());
    expect(find.text('Alice'), findsOneWidget);
    await tester.drag(find.text('Alice'), const Offset(-380, 0));
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(Dialog),
        matching: find.widgetWithText(FilledButton, S.current.g_key_113),
      ),
    );
    await settle(tester);
    await settle(tester);

    expect(tester.takeException(), isNull);
    expect(find.text('Alice'), findsOneWidget);
    expect(find.text('Bob'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('avatar keeps an emoji name whole', (tester) async {
    await tester.runAsync(
      () => database.update('AddressBook', {'name': '🐳 Vault'}),
    );
    await open(tester, const AddressBookList());
    expect(tester.takeException(), isNull);
    expect(find.text('🐳'), findsWidgets);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('failed load shows a retry instead of an empty list', (
    tester,
  ) async {
    await tester.runAsync(
      () => database.execute('ALTER TABLE AddressBook RENAME TO Hidden'),
    );
    await open(tester, const AddressBookList());
    expect(find.text(S.current.g_key_retry), findsOneWidget);
    expect(find.text(S.current.g_key_132), findsNothing);

    await tester.runAsync(
      () => database.execute('ALTER TABLE Hidden RENAME TO AddressBook'),
    );
    await tester.tap(find.text(S.current.g_key_retry));
    await settle(tester);
    expect(find.text('Alice'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('failed update tells the user and keeps the draft', (
    tester,
  ) async {
    await tester.runAsync(
      () => database.execute(
        'CREATE TRIGGER refuse BEFORE UPDATE ON AddressBook '
        "BEGIN SELECT RAISE(ABORT, 'synthetic'); END",
      ),
    );
    await open(
      tester,
      EditAddressPage(
        info: AddressBookModel.fromJson({
          'id': 1,
          'coinName': 'N',
          'coinIcon': '',
          'address': 'synthetic-Alice',
          'name': 'Alice',
          'desc': '',
        }),
      ),
    );
    await tester.enterText(find.byType(TextField).at(1), 'Alice draft');
    await tester.tap(find.text(S.current.g_key_115));
    await settle(tester);
    expect(find.text(S.current.g_ui_save_failed), findsOneWidget);
    expect(find.text('Alice draft'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
