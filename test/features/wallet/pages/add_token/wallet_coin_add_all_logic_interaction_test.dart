import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/api/chain_data_api.dart';
import 'package:n42_wallet/features/wallet/pages/add_token/wallet_coin_add_all.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

import '../../../../helpers/widget_test_helpers.dart';

class _WalletStore extends WalletActionProvider {
  _WalletStore(this.map);

  final Map<String, dynamic> map;
  @override
  Map<String, dynamic> get walletMap => map;
}

class _TokenListApi extends ChainDataApi {
  _TokenListApi(this.items);

  final List<dynamic> items;

  @override
  Future<MessageModel> getChainListAll({
    String chains = '',
    String coins = '',
  }) async => MessageModel()..data = items;
}

Map<String, dynamic> _ethChain() => {
  'isTest': false,
  'baseInfo': {
    'blockchainType': 'Ethereum',
    'coinType': 'ETH',
    'name': 'Ethereum',
    'miniName': 'ETH',
    'unit': 'ETH',
    'decimals': 18,
    'service': 'https://rpc.synthetic.invalid',
    'canEdit': true,
  },
  'mainnets': <String, dynamic>{},
  'testnets': [
    {'testnetContract': <String, dynamic>{}},
  ],
};

Map<String, dynamic> _tokenListEntry() => {
  'coin_name': 'ETH',
  'class_name': 'Ethereum',
  'fullname': 'Ethereum',
  'unit': 'ETH',
  'chain_name': 'Ethereum',
  'contract': '',
  'derivation': jsonEncode([
    {'path': "m/44'/60'/0'/0/0"},
  ]),
  'main_net_url': 'https://rpc.synthetic.invalid',
  'test_net_url': '',
  'rules': 'ERC-20',
  'coins': [
    {
      'coin_name': 'USDC',
      'fullname': 'USD Coin',
      'contract': '0xsynthetic-usdc',
      'decimals': 6,
      'icon': 'https://synthetic.invalid/usdc.png',
      'unit': 'USDC',
    },
  ],
};

void main() {
  const toastChannel = MethodChannel('PonnamKarthik/fluttertoast');
  const trustdartChannel = MethodChannel('trustdart');
  late List<String> toasts;
  late List<Map<dynamic, dynamic>> validations;
  late _WalletStore store;

  setUp(() {
    toasts = [];
    validations = [];
    store = _WalletStore({'ETH': _ethChain()});
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(toastChannel, (call) async {
          if (call.method == 'showToast') {
            toasts.add((call.arguments as Map)['msg'].toString());
          }
          return true;
        });
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(trustdartChannel, (call) async {
          expect(call.method, 'validateAddress');
          validations.add(Map<dynamic, dynamic>.from(call.arguments as Map));
          return true;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(toastChannel, null);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(trustdartChannel, null);
  });

  Future<void> openImportForm(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      wrapForTest(
        WalletCoinAddAll('', chainDataApi: _TokenListApi([])),
        overrides: [wapBridgeProvider.overrideWith((ref) => store)],
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text(S.current.g_token_m_key_5));
    await tester.pumpAndSettle();
  }

  testWidgets('Custom Token fields fill the grey surface without borders', (
    tester,
  ) async {
    await openImportForm(tester);

    final fields = tester
        .widgetList<TextField>(find.byType(TextField))
        .toList();
    expect(fields.length, 3);
    final hints = [
      find.text(S.current.g_key_155),
      find.text(S.current.g_token_m_key_7),
      find.text(S.current.g_token_m_key_8),
    ];

    for (var i = 0; i < fields.length; i++) {
      final deco = fields[i].decoration!;
      expect(deco.border, InputBorder.none);
      expect(deco.enabledBorder, InputBorder.none);
      expect(deco.focusedBorder, InputBorder.none);
      expect(deco.errorBorder, InputBorder.none);
      expect(deco.focusedErrorBorder, InputBorder.none);
      expect(deco.disabledBorder, InputBorder.none);
      expect(deco.isCollapsed, isNot(true));
      expect(deco.isDense, isNot(true));
      expect(deco.contentPadding, EdgeInsets.zero);
      expect(fields[i].style?.height, isNull);
      expect(deco.hintStyle?.height, isNull);

      final fieldRect = tester.getRect(find.byType(TextField).at(i));
      final hintRect = tester.getRect(
        find.descendant(of: find.byType(TextField).at(i), matching: hints[i]),
      );
      final fieldCenter = (fieldRect.top + fieldRect.bottom) / 2;
      final hintCenter = (hintRect.top + hintRect.bottom) / 2;
      expect(
        (fieldCenter - hintCenter).abs(),
        lessThan(2.5),
        reason: 'field $i hint center=$hintCenter field center=$fieldCenter',
      );
    }
  });

  testWidgets('empty contract address short-circuits native validation', (
    tester,
  ) async {
    await openImportForm(tester);

    await tester.tap(find.text(S.current.g_token_m_key_9));
    await tester.pumpAndSettle();

    expect(validations, isEmpty);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(toasts, isEmpty);
  });

  testWidgets(
    'contract validation uses the selected chain before form checks',
    (tester) async {
      await openImportForm(tester);
      await tester.enterText(
        find.byType(TextField).at(0),
        '0xsynthetic-address',
      );

      await tester.tap(find.text(S.current.g_token_m_key_9));
      await tester.pumpAndSettle();

      expect(validations, isNotEmpty);
      expect(validations, everyElement(containsPair('coin', 'ETH')));
      expect(
        validations,
        everyElement(containsPair('address', '0xsynthetic-address')),
      );
      expect(toasts, isEmpty);
      expect(find.byType(CircularProgressIndicator), findsNothing);
    },
  );

  testWidgets('empty symbol validation is rendered after import is rejected', (
    tester,
  ) async {
    await openImportForm(tester);
    await tester.enterText(find.byType(TextField).at(0), '0xsynthetic-address');

    await tester.tap(find.text(S.current.g_token_m_key_9));
    await tester.pumpAndSettle();

    expect(find.text(S.current.g_key_41), findsOneWidget);
  });

  testWidgets(
    'invalid decimals validation is rendered after import is rejected',
    (tester) async {
      await openImportForm(tester);
      await tester.enterText(
        find.byType(TextField).at(0),
        '0xsynthetic-address',
      );
      await tester.enterText(find.byType(TextField).at(1), 'USD');
      await tester.enterText(find.byType(TextField).at(2), 'not-a-number');

      await tester.tap(find.text(S.current.g_token_m_key_9));
      await tester.pumpAndSettle();

      expect(find.text(S.current.g_token_m_key_2), findsOneWidget);
    },
  );

  testWidgets('search matches token symbol and full name case-insensitively', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      wrapForTest(
        WalletCoinAddAll('', chainDataApi: _TokenListApi([_tokenListEntry()])),
        overrides: [wapBridgeProvider.overrideWith((ref) => store)],
      ),
    );
    await tester.pumpAndSettle();

    final search = find.byType(TextField).first;
    await tester.enterText(search, 'usd');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(find.text('USD Coin'), findsOneWidget);

    await tester.enterText(search, 'USDC');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(find.text('USD Coin'), findsOneWidget);

    await tester.enterText(search, 'missing');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(find.text('USD Coin'), findsNothing);
  });

  testWidgets('typing filters the list after a short pause', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      wrapForTest(
        WalletCoinAddAll('', chainDataApi: _TokenListApi([_tokenListEntry()])),
        overrides: [wapBridgeProvider.overrideWith((ref) => store)],
      ),
    );
    await tester.pumpAndSettle();
    final before = find.text('USD Coin').evaluate().length;

    await tester.enterText(find.byType(TextField).first, 'missing');
    await tester.pump(const Duration(milliseconds: 100));
    // Still the full list: no "no results" flash while typing.
    expect(find.text('USD Coin').evaluate().length, before);
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('USD Coin'), findsNothing);

    await tester.enterText(find.byType(TextField).first, '');
    await tester.pump();
    expect(find.text('USD Coin').evaluate().length, before);
  });
}
