import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/bridge/api/lifi_api.dart';
import 'package:n42_wallet/features/bridge/models/bridge_models.dart';
import 'package:n42_wallet/features/bridge/pages/bridge_history_page.dart';
import 'package:n42_wallet/features/bridge/pages/bridge_home_page.dart';
import 'package:n42_wallet/features/bridge/provider/bridge_provider.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/widget_test_helpers.dart';

BridgeToken _token(int chainId) => BridgeToken(
  address: '0x0000000000000000000000000000000000000000',
  symbol: 'ETH',
  name: 'Ether',
  decimals: 18,
  chainId: chainId,
  logoUri: '',
);

class _Api implements BridgeApiClient {
  bool offline = false;
  int routeRequests = 0;

  @override
  Future<MessageModel> getChains() async => offline
      ? (MessageModel.error()..data = 'Request syntax error')
      : (MessageModel()
          ..data = [
            for (final (id, name) in [(1, 'Ethereum'), (42161, 'Arbitrum')])
              BridgeChain(
                chainId: id,
                key: name,
                name: name,
                logoUri: '',
                nativeToken: 'ETH',
                nativeDecimals: 18,
              ),
          ]);

  @override
  Future<MessageModel> getTokens({int? chainId}) async =>
      MessageModel()..data = [_token(chainId!)];

  @override
  Future<MessageModel> getRoutes(BridgeQuoteRequest request) async {
    routeRequests++;
    return MessageModel.error()..data = 'Request syntax error';
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _History extends BridgeProvider {
  @override
  List<BridgeTransaction> get transactions => [
    for (final amount in ['1248213400000000000', '12', '0.24'])
      BridgeTransaction(
        txHash: '0x1234567890abcdef$amount',
        fromChainId: 1,
        toChainId: 42161,
        fromToken: _token(1),
        toToken: _token(42161),
        fromAmount: '1.25',
        toAmount: amount,
        fromAddress: '0x1',
        toAddress: '0x1',
        status: BridgeTransactionStatus.completed,
        createdAt: DateTime(2026),
      ),
  ];
}

void main() {
  late _Api api;
  late BridgeProvider provider;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    api = _Api();
    provider = BridgeProvider(lifiApi: api);
  });

  Future<void> open(WidgetTester tester) async {
    await tester.pumpWidget(
      wrapForTest(
        BridgeHomePage(providerForTesting: provider),
        overrides: [
          wapBridgeProvider.overrideWith((ref) => WalletActionProvider()),
        ],
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a failed chain list explains itself and can be retried', (
    tester,
  ) async {
    api.offline = true;
    await open(tester);
    expect(find.textContaining('Request syntax error'), findsNothing);
    expect(find.text(S.current.g_iap_check_network), findsOneWidget);

    api.offline = false;
    await tester.tap(find.text(S.current.g_key_retry));
    await tester.pumpAndSettle();
    expect(find.text('Ethereum'), findsOneWidget);
    expect(find.text('Arbitrum'), findsOneWidget);
  });

  testWidgets('a chain the wallet has no coin for is never signed as ETH', (
    tester,
  ) async {
    await open(tester);
    final dynamic state = tester.state(find.byType(BridgeHomePage));
    expect(state.getChainSymbol(1), 'ETH');
    expect(state.getChainSymbol(59144), isNull, reason: 'Linea');
  });

  testWidgets('reversing the direction also clears the amount to quote', (
    tester,
  ) async {
    await open(tester);
    await tester.enterText(find.byType(TextField), '1.25');
    await tester.pump();
    expect(provider.fromAmount, '1.25');

    await tester.tap(find.byIcon(Icons.swap_vert));
    await tester.pump();
    expect(provider.fromAmount, isEmpty);
    // Without an amount there is nothing to ask a quote for.
    expect(tester.widget<AppButton>(find.byType(AppButton)).onPressed, isNull);
    expect(api.routeRequests, 0);
  });

  testWidgets('editing the amount drops the error of the previous quote', (
    tester,
  ) async {
    await open(tester);
    await tester.enterText(find.byType(TextField), '1.25');
    await tester.pump();
    await tester.tap(find.text(S.current.g_key_bridge_get_quote));
    await tester.pumpAndSettle();
    expect(
      find.textContaining(S.current.g_key_dex_quote_failed),
      findsOneWidget,
    );

    await tester.enterText(find.byType(TextField), '1.3');
    await tester.pump();
    expect(find.textContaining(S.current.g_key_dex_quote_failed), findsNothing);
    expect(provider.state, BridgeState.idle);
  });

  testWidgets('history shows received base units as a token amount', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapForTest(BridgeHistoryPage(provider: _History())),
    );
    await tester.pumpAndSettle();
    expect(find.text('1.248213 ETH'), findsOneWidget);
    // Never rounded down to zero.
    expect(find.text('0.000000000000000012 ETH'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pump();
    expect(find.text('0.24 ETH'), findsOneWidget);
  });
}
