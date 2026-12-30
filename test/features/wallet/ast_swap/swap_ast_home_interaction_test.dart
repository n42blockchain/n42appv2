import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/wallet/api/chain_data_api.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/features/wallet/api/swap_ast_api.dart';
import 'package:n42_wallet/features/wallet/models/ast_swap/swap_ast_model.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/ast_swap/swap_ast_home.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

import '../../../helpers/widget_test_helpers.dart';

class _FailingSwapAstApi extends SwapAstApi {
  int listRequests = 0;

  @override
  Future<MessageModel> getNftOrAstList(int type) async {
    listRequests++;
    return MessageModel.error()..data = 'synthetic offline';
  }
}

class _WalletStore extends WalletActionProvider {
  _WalletStore(this.map);

  final Map<String, dynamic> map;

  @override
  Map<String, dynamic> get walletMap => map;
}

class _ChainData extends ChainDataApi {
  final balances = <(String, String, Completer<MessageModel?>)>[];

  @override
  Future<MessageModel?> getBalance(
    String blockchainType,
    String coinType,
    String address, {
    String contract = '',
    bool returnDouble = false,
    bool isTest = false,
    String? rpc,
  }) {
    final result = Completer<MessageModel?>();
    balances.add((coinType, contract, result));
    return result.future;
  }

  @override
  Future<MessageModel?> getGasPrice(
    String blockchainType,
    String coinType, {
    bool isTest = false,
    String? rpc,
    String signMessage = '',
  }) async => MessageModel.error()..data = 'gas offline';
}

void main() {
  late _WalletStore walletStore;
  late _FailingSwapAstApi swapApi;

  setUp(() {
    walletStore = _WalletStore({
      'ETH': {
        'mainnets': {
          '0XTOKEN': {'symbol': 'USDC'},
        },
      },
    });
    swapApi = _FailingSwapAstApi();
  });

  Future<dynamic> open(WidgetTester tester) async {
    await tester.pumpWidget(
      wrapForTest(
        SwapAstHome(swapAstApiForTesting: swapApi),
        overrides: [wapBridgeProvider.overrideWith((ref) => walletStore)],
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    return tester.state(find.byType(SwapAstHome));
  }

  SwapAstModel payOption({double price = 2, double balance = 12}) =>
      SwapAstModel(
          7,
          'AST',
          'Synthetic option',
          '',
          100,
          'ETH',
          'USDC',
          '0xToken',
          6,
          'uuid',
          '0xRecipient',
          2,
          0,
          0,
          0,
        )
        ..price = price
        ..balance = balance;

  testWidgets('failed catalogue load renders an error and retries on demand', (
    tester,
  ) async {
    await open(tester);

    expect(find.text('synthetic offline'), findsOneWidget);
    expect(swapApi.listRequests, 1);
    await tester.tap(find.text(S.current.g_swap_key_6));
    await tester.pumpAndSettle();

    expect(swapApi.listRequests, 2);
    expect(find.text('synthetic offline'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('amount entry converts by price and checks available balance', (
    tester,
  ) async {
    final dynamic state = await open(tester);
    state.youPay = payOption();
    state.getCoinModel = CoinModel()..coinPrice = 5;

    state.payInput(value: '2');
    expect(state.getTextEditingController.text, '0.8');
    state.getInput(value: '1.25');
    expect(state.payTextEditingController.text, '3.125');

    state.getInput(value: 'Infinity');
    expect(state.payTextEditingController.text, '3.125');
    expect(state.checkPayInput(), isTrue);
    state.payTextEditingController.text = '13';
    expect(state.checkPayInput(), isFalse);
    state.payTextEditingController.text = 'not-an-amount';
    expect(state.checkPayInput(), isFalse);

    state.load = Load.finish;
    state.youPay.balance = 12.0;
    state.percentTap(25);
    // Clean formatting drops trailing zeros ("3.0" -> "3") while keeping
    // the value parseable by double.tryParse on the reverse conversion.
    expect(state.payTextEditingController.text, '3');
    expect(state.getTextEditingController.text, '1.2');

    state.payTextEditingController.text = 'unchanged';
    state.youPay.balance = 0.0;
    state.percentTap(50);
    expect(state.payTextEditingController.text, 'unchanged');
    expect(tester.takeException(), isNull);
  });

  testWidgets('a token payment is scaled by the token decimals', (
    tester,
  ) async {
    final dynamic state = await open(tester);
    state.youPay = payOption();
    state.payCoinModel = CoinModel()
      ..coin = {'coinType': 'ETH', 'decimals': 18}
      ..address = '0xSender';

    final params = state.buildPayParams(12.5) as SendParams;
    expect(params.contractAddress, '0xToken');
    expect(params.tokenDecimals, 6);
    expect(params.decimals, 18);

    state.youPay.payCoinDecimal = null;
    expect(state.buildPayParams(12.5), isNull);
  });

  testWidgets('price data and token lookup use normalized coin keys', (
    tester,
  ) async {
    final dynamic state = await open(tester);
    state.youPay = payOption(price: 4);
    state.getCoinModel = CoinModel();
    state.coinMarketInfo = [
      {'coin': 'N', 'price': '2'},
      {'coin': 'usdc', 'price': 4},
    ];

    expect(state.setCoinModelPrice(), isTrue);
    expect(state.getCoinModel.coinPrice, 2);
    expect(state.youPay.price, 4);

    state.getUsdtMap('eth', '0xtoken');
    expect(state.token['symbol'], 'USDC');
    state.getUsdtMap('ETH', '');
    expect(state.token, isNull);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a late balance stays with the chain it was asked for', (
    tester,
  ) async {
    final chain = _ChainData();
    await tester.pumpWidget(
      wrapForTest(
        SwapAstHome(
          swapAstApiForTesting: swapApi,
          chainDataApiForTesting: chain,
        ),
        overrides: [wapBridgeProvider.overrideWith((ref) => walletStore)],
      ),
    );
    await tester.pumpAndSettle();
    final dynamic state = tester.state(find.byType(SwapAstHome));
    CoinModel coin(String type) => CoinModel()
      ..address = '0x$type'
      ..coin = {'coinType': type, 'blockchainType': 'Ethereum'};
    final eth = payOption(balance: 0);
    final bnb = payOption(balance: 0);
    final ethCoin = coin('ETH');
    final bnbCoin = coin('BNB');

    state.youPay = eth;
    state.payCoinModel = ethCoin;
    unawaited(state.getBalancePay() as Future<void>);
    unawaited(state.getBalanceChainPay() as Future<void>);
    state.youPay = bnb;
    state.payCoinModel = bnbCoin;
    unawaited(state.getBalancePay() as Future<void>);
    unawaited(state.getBalanceChainPay() as Future<void>);
    // Token and gas balance are both requested for the new chain.
    expect(chain.balances.map((r) => r.$1), ['ETH', 'ETH', 'BNB', 'BNB']);

    chain.balances[0].$3.complete(MessageModel()..data = '5000000');
    chain.balances[1].$3.complete(MessageModel()..data = '7');
    await tester.pump();
    expect(eth.balance, 5);
    expect(bnb.balance, 0);
    expect(ethCoin.balance, BigInt.from(7));
    expect(bnbCoin.balance, BigInt.zero);

    chain.balances[2].$3.complete(MessageModel.error());
    chain.balances[3].$3.complete(MessageModel()..data = '9');
    await tester.pump();
    expect(bnb.load, Load.error, reason: 'unknown is not a zero balance');
    expect(bnbCoin.balance, BigInt.from(9));
    expect(state.payLoad, Load.finish);
  });

  testWidgets('a failed gas price lookup releases the preview button', (
    tester,
  ) async {
    await tester.pumpWidget(
      wrapForTest(
        SwapAstHome(
          swapAstApiForTesting: swapApi,
          chainDataApiForTesting: _ChainData(),
        ),
        overrides: [wapBridgeProvider.overrideWith((ref) => walletStore)],
      ),
    );
    await tester.pumpAndSettle();
    final dynamic state = tester.state(find.byType(SwapAstHome));
    state.youPay = payOption();
    state.payCoinModel = CoinModel()
      ..balance = BigInt.one
      ..coin = {'coinType': 'ETH', 'blockchainType': 'Ethereum'};
    state.payTextEditingController.text = '2';
    state.readStatement = true;
    state.load = Load.finish;
    state.rebuild();
    await tester.pump();
    await tester.tap(find.text(S.current.g_swap_key_5));
    await tester.pump();
    await tester.pump();
    expect(state.errorMessage, 'gas offline');
    expect(state.load, Load.finish);
  });
}
