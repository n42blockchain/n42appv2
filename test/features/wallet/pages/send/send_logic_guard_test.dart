import 'package:shared_preferences/shared_preferences.dart';

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/utils/regular.dart';
import 'package:n42_wallet/features/wallet/api/chain_data_api.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/gas_estimate_model.dart';
import 'package:n42_wallet/features/wallet/models/transation_record_model.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_chain_send_logic.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/wallet/utils/chain/l1_data_fee.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

import '../../../../helpers/widget_test_helpers.dart';

class _GasPriceApi extends ChainDataApi {
  String? blockchain;
  String? coinType;
  bool? isTest;
  String? rpc;
  MessageModel? response;

  @override
  Future<MessageModel?> getGasPrice(
    String blockchain,
    String coinType, {
    bool isTest = false,
    String? rpc,
    String signMessage = '',
  }) async {
    this.blockchain = blockchain;
    this.coinType = coinType;
    this.isTest = isTest;
    this.rpc = rpc;
    return response;
  }
}

/// Uses the production validation/navigation state machine. Only external
/// address resolution, gas estimation, and signing are substituted offline.
class _SendHarness extends ConsumerStatefulWidget {
  const _SendHarness({super.key, required this.coin});
  final CoinModel coin;

  @override
  ConsumerState<_SendHarness> createState() => _SendHarnessState();
}

class _SendHarnessState extends ConsumerState<_SendHarness>
    with SendLogicMixin<_SendHarness> {
  @override
  CoinModel get coinModel => widget.coin;
  @override
  CoinModel? chainModel;
  @override
  final regular = Regular();
  ChainDataApi? api;
  @override
  ChainDataApi get chainDataApi =>
      api ?? (throw StateError('Unexpected live API access'));
  @override
  final toTextEditingController = TextEditingController(text: 'recipient');
  @override
  final valueTextEditingController = TextEditingController(text: '1');
  @override
  final noteTextEditingController = TextEditingController();

  String? resolvedAddress = '0x2222222222222222222222222222222222222222';
  Completer<String?>? addressGate;
  Completer<bool>? estimateGate;
  int addressChecks = 0;
  int estimates = 0;
  int signatures = 0;
  int dismissals = 0;
  String estimateError = '';
  BigInt? estimatedFee;
  String? lastEstimateAmountOverride;
  bool? lastEstimateDismissKeyboard;
  TransationRecordModel? confirmationRecord;
  bool realSigning = false;
  int submissions = 0;
  Completer<void>? submissionGate;
  final savedRecords = <Map<String, dynamic>>[];

  @override
  Future<int> persistPreparedTransaction(TransationRecordModel record) async {
    savedRecords.add(record.toMapDb());
    return 7;
  }

  @override
  Future<SendResult> submitWalletTransaction(SendParams params) async {
    submissions++;
    final hash = '0x${'a' * 64}';
    await params.beforeBroadcast!(hash);
    if (submissionGate != null) await submissionGate!.future;
    return SendResult.uncertain(hash, 'fixture response lost');
  }

  @override
  void initState() {
    super.initState();
    load = Load.finish;
  }

  @override
  Future<String?> toAddressCheck(String addr) async {
    addressChecks++;
    return addressGate == null ? resolvedAddress : await addressGate!.future;
  }

  @override
  void closeKeyboard() => dismissals++;

  bool useRpc = false;

  @override
  Future<dynamic> estimateGasEthLocal({
    String? resolvedRecipient,
    String? amountOverride,
    bool dismissKeyboard = true,
  }) async {
    if (useRpc) {
      return super.estimateGasEthLocal(
        resolvedRecipient: resolvedRecipient,
        amountOverride: amountOverride,
        dismissKeyboard: dismissKeyboard,
      );
    }
    estimates++;
    lastEstimateAmountOverride = amountOverride;
    lastEstimateDismissKeyboard = dismissKeyboard;
    if (estimateGate != null) await estimateGate!.future;
    totalGasPrice = estimatedFee ?? totalGasPrice;
    errorMessage = estimateError;
    return estimateError.isEmpty;
  }

  @override
  Future<void> signTx(TransationRecordModel trModel) async {
    if (realSigning) {
      await super.signTx(trModel);
    } else {
      signatures++;
    }
  }

  @override
  Widget buildWalletBaseSend(TransationRecordModel trModel, String chainUnit) {
    confirmationRecord = trModel;
    return Scaffold(
      body: Column(
        children: [
          Text('Confirm $chainUnit'),
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Approve'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => const SizedBox();

  @override
  void dispose() {
    toTextEditingController.dispose();
    valueTextEditingController.dispose();
    noteTextEditingController.dispose();
    super.dispose();
  }
}

void main() {
  const toastChannel = MethodChannel('PonnamKarthik/fluttertoast');

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(toastChannel, (_) async => true);
  });
  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(toastChannel, null);
  });

  Future<_SendHarnessState> mount(
    WidgetTester tester, {
    bool contract = false,
    int decimals = 6,
    String blockchain = 'Ethereum',
    BigInt? balance,
  }) async {
    final coin = CoinModel()
      ..coin = {
        'coinType': blockchain == 'Ripple' ? 'XRP' : 'ETH',
        'blockchainType': blockchain,
        'unit': 'ETH',
        'decimals': decimals,
        'isContract': contract,
        'contract': contract
            ? '0x1111111111111111111111111111111111111111'
            : '',
      }
      ..address = '0x3333333333333333333333333333333333333333'
      ..balance = balance ?? BigInt.from(10000000);
    final key = GlobalKey<_SendHarnessState>();
    await tester.pumpWidget(
      wrapForTest(
        _SendHarness(key: key, coin: coin),
        overrides: [
          wapBridgeProvider.overrideWith(
            (ref) => WalletActionProvider()..walletIndex = 2,
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    return key.currentState!;
  }

  testWidgets('native amount plus fee must fit balance exactly', (
    tester,
  ) async {
    final state = await mount(tester, balance: BigInt.from(1000100));
    state.totalGasPrice = BigInt.from(100);
    state.amountCheck(value: '1');
    expect(state.amountErrorMessage, isEmpty);
    expect(state.transferValue, BigInt.from(1000000));
    state.amountCheck(value: '1.000001');
    expect(state.amountErrorMessage, isNotEmpty);
  });

  testWidgets('gas price uses a custom chain test RPC and totals base fee', (
    tester,
  ) async {
    final state = await mount(tester, blockchain: 'Tron');
    final api = _GasPriceApi()
      ..response = (MessageModel()..data = BigInt.from(7));
    state.api = api;
    state.coinModel
      ..isTest = true
      ..coin['custom'] = true
      ..coin['service_test'] = 'https://test-rpc.example';
    state.gas = BigInt.from(3);

    await state.getGasPrice();

    expect(api.blockchain, 'Tron');
    expect(api.coinType, 'ETH');
    expect(api.isTest, isTrue);
    expect(api.rpc, 'https://test-rpc.example');
    expect(state.gasPrice, BigInt.from(7));
    expect(state.totalGasPrice, BigInt.from(21));
    expect(state.load, Load.finish);
  });

  testWidgets('gas price API errors retain message and leave fee calculable', (
    tester,
  ) async {
    final state = await mount(tester, blockchain: 'Tron');
    state.api = _GasPriceApi()
      ..response = (MessageModel.error()..data = 'offline');
    state.gas = BigInt.from(3);

    await state.getGasPrice();

    expect(state.errorMessage, 'offline');
    expect(state.gasPrice, BigInt.zero);
    expect(state.totalGasPrice, BigInt.zero);
    expect(state.load, Load.finish);
    await tester.pump(const Duration(seconds: 8));
  });

  testWidgets('missing gas price response falls back to a visible error', (
    tester,
  ) async {
    final state = await mount(tester, blockchain: 'Tron');
    final api = _GasPriceApi();
    state.api = api;

    await state.getGasPrice();

    expect(api.blockchain, 'Tron');
    expect(state.errorMessage, 'null');
    expect(state.load, Load.finish);
    await tester.pump(const Duration(seconds: 8));
  });

  testWidgets('gas price with an empty coin type exits without API call', (
    tester,
  ) async {
    final state = await mount(tester, blockchain: 'Tron');
    final api = _GasPriceApi();
    state.api = api;
    state.coinModel.coin['coinType'] = '';

    await state.getGasPrice();

    expect(state.errorMessage, 'Invalid coin configuration');
    expect(api.blockchain, isNull);
    expect(state.load, Load.finish);
    await tester.pump(const Duration(seconds: 8));
  });

  testWidgets('L1 data fee is skipped on chains without one', (tester) async {
    final state = await mount(tester, blockchain: 'Ethereum');
    state.coinModel.coin['chainId'] = 1;
    state.totalGasPrice = BigInt.from(500);

    await state.refreshL1DataFee();

    expect(state.l1DataFee, BigInt.zero);
    expect(state.totalGasPrice, BigInt.from(500));
  });

  testWidgets('OP Stack L1 data fee is added once and replaced on refresh', (
    tester,
  ) async {
    final state = await mount(tester, blockchain: 'Ethereum');
    var fee = BigInt.from(1000);
    final previousOverrides = HttpOverrides.current;
    await tester.runAsync(() async {
      HttpOverrides.global = null;
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      try {
        server.listen((request) async {
          final body =
              jsonDecode(await utf8.decoder.bind(request).join()) as Map;
          final call = (body['params'] as List).first as Map;
          expect(call['to'], L1DataFee.opStackOracle);
          request.response.headers.contentType = ContentType.json;
          request.response.write(
            jsonEncode({
              'jsonrpc': '2.0',
              'id': body['id'],
              'result': '0x${fee.toRadixString(16).padLeft(64, '0')}',
            }),
          );
          await request.response.close();
        });
        state.coinModel.coin
          ..['chainId'] = 10
          ..['service'] = 'http://127.0.0.1:${server.port}';
        state.totalGasPrice = BigInt.from(500);

        await state.refreshL1DataFee();
        expect(state.l1DataFee, BigInt.from(1000));
        expect(state.totalGasPrice, BigInt.from(1500));

        fee = BigInt.from(400);
        await state.refreshL1DataFee();
        expect(state.l1DataFee, BigInt.from(400));
        expect(state.totalGasPrice, BigInt.from(900));
      } finally {
        await server.close(force: true);
        HttpOverrides.global = previousOverrides;
      }
    });
  });

  testWidgets(
    'amount validation rejects zero, negative, exponent and excess scale',
    (tester) async {
      final state = await mount(tester);
      for (final value in ['0', '-1', '1e2', '0.0000001', 'not-a-number']) {
        state.amountCheck(value: value);
        expect(state.amountErrorMessage, isNotEmpty, reason: value);
      }
      state.amountCheck(value: '0.000001');
      expect(state.amountErrorMessage, isEmpty);
      expect(state.transferValue, BigInt.one);
    },
  );

  testWidgets('zero precision requires a positive whole unit', (tester) async {
    final state = await mount(tester, decimals: 0);
    state.amountCheck(value: '0.5');
    expect(state.amountErrorMessage, isNotEmpty);
    state.amountCheck(value: '1');
    expect(state.amountErrorMessage, isEmpty);
    expect(state.transferValue, BigInt.one);
  });

  testWidgets(
    'native amounts above double-safe integers preserve smallest units',
    (tester) async {
      final balance = BigInt.parse('9007199254740993123457');
      final state = await mount(tester, balance: balance);
      state.amountCheck(value: '9007199254740993.123456');
      expect(state.amountErrorMessage, isEmpty);
      expect(state.transferValue, BigInt.parse('9007199254740993123456'));
    },
  );

  testWidgets('XRP amount validation reserves ten coins as well as fee', (
    tester,
  ) async {
    final state = await mount(
      tester,
      blockchain: 'Ripple',
      balance: BigInt.from(11000100),
    );
    state.totalGasPrice = BigInt.from(100);
    state.amountCheck(value: '1');
    expect(state.amountErrorMessage, isEmpty);
    state.amountCheck(value: '1.000001');
    expect(state.amountErrorMessage, isNotEmpty);
  });

  testWidgets('XRP Max reserves ten coins after subtracting the fee', (
    tester,
  ) async {
    final state = await mount(
      tester,
      blockchain: 'Ripple',
      balance: BigInt.from(20000000),
    );
    state.totalGasPrice = BigInt.from(1000000);

    await state.maxTag();

    expect(state.transferValue, BigInt.from(9000000));
    expect(state.valueTextEditingController.text, '9');
    expect(state.amountErrorMessage, isEmpty);
  });

  testWidgets(
    'native Max estimates with zero then subtracts the refreshed fee',
    (tester) async {
      final state = await mount(tester, balance: BigInt.from(10000000));
      state.estimatedFee = BigInt.from(2000000);

      await state.maxTag();

      expect(state.lastEstimateAmountOverride, '0');
      expect(state.lastEstimateDismissKeyboard, isFalse);
      expect(state.transferValue, BigInt.from(8000000));
      expect(state.valueTextEditingController.text, '8');
      expect(state.amountErrorMessage, isEmpty);
    },
  );

  testWidgets('N42 Max and fee settings follow the recipient estimate', (
    tester,
  ) async {
    final state = await mount(tester, decimals: 18);
    state.useRpc = true;
    state.coinModel.coin['coinType'] = 'N';
    state.gasPrice = BigInt.one;
    state.gasEstimate = GasEstimateModel.fromFeeHistory(
      baseFeeHistory: [BigInt.one],
      rewardHistory: [],
      gasLimit: BigInt.from(50000),
      supportsEIP1559: false,
      chainSymbol: 'N',
      decimals: 18,
      unit: 'N',
    );
    final previous = HttpOverrides.current;
    await tester.runAsync(() async {
      HttpOverrides.global = null;
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      try {
        final fresh = state.resolvedAddress!;
        final requests = <Map>[];
        server.listen((request) async {
          final body =
              jsonDecode(await utf8.decoder.bind(request).join()) as Map;
          final tx = (body['params'] as List).first as Map;
          requests.add(tx);
          final createsAccount = tx['value'] != '0x0' && tx['to'] == fresh;
          request.response.headers.contentType = ContentType.json;
          request.response.write(
            jsonEncode({
              'jsonrpc': '2.0',
              'id': body['id'],
              'result': createsAccount ? '0x31f38' : '0x5208',
            }),
          );
          await request.response.close();
        });
        state.coinModel.coin['service'] = 'http://127.0.0.1:${server.port}';
        await state.maxTag();
        expect(requests.single['value'], '0x1');
        expect(state.gas, BigInt.from(208692));
        expect(state.gasEstimate!.gasLimit, state.gas);
        expect(state.transferValue, state.coinModel.balance - state.gas);
        state.resolvedAddress = '0x4444444444444444444444444444444444444444';
        await state.maxTag();
        expect(state.gas, BigInt.from(21420));
        expect(state.gasEstimate!.gasLimit, state.gas);
        expect(state.transferValue, state.coinModel.balance - state.gas);
      } finally {
        await server.close(force: true);
        HttpOverrides.global = previous;
      }
    });
  });

  testWidgets('native Max preserves an amount edited during fee estimation', (
    tester,
  ) async {
    final state = await mount(tester, balance: BigInt.from(10000000));
    state.estimatedFee = BigInt.from(1000000);
    state.estimateGate = Completer<bool>();
    final operation = state.maxTag();

    expect(state.lastEstimateAmountOverride, '0');
    state.valueTextEditingController.text = '3';
    state.estimateGate!.complete(true);
    await operation;

    expect(state.valueTextEditingController.text, '3');
    expect(state.amountErrorMessage, isEmpty);
  });

  testWidgets('token Max replaces stale errors with the full token balance', (
    tester,
  ) async {
    final state = await mount(
      tester,
      contract: true,
      balance: BigInt.from(5000000),
    );
    state.amountErrorMessage = 'stale invalid input';

    await state.maxTag();

    expect(state.lastEstimateAmountOverride, '5');
    expect(state.transferValue, BigInt.from(5000000));
    expect(state.valueTextEditingController.text, '5');
    expect(state.amountErrorMessage, isEmpty);
  });

  testWidgets('Max does not start another estimate while gas is loading', (
    tester,
  ) async {
    final state = await mount(tester);
    state.gasLimitLoad = Load.loading;
    state.valueTextEditingController.text = '2';

    await state.maxTag();

    expect(state.estimates, 0);
    expect(state.valueTextEditingController.text, '2');
    expect(state.transferValue, BigInt.zero);
  });

  testWidgets(
    'invalid amount returns before recipient lookup or fee estimate',
    (tester) async {
      final state = await mount(tester);
      state.valueTextEditingController.text = '0';
      await state.sendTransaction();
      expect(state.addressChecks, 0);
      expect(state.estimates, 0);
      expect(state.signatures, 0);
      expect(state.confirmationRecord, isNull);
      expect(state.load, Load.finish);
    },
  );

  testWidgets('unresolved recipient releases busy state without confirmation', (
    tester,
  ) async {
    final state = await mount(tester);
    state.resolvedAddress = null;
    await state.sendTransaction();
    expect(state.addressChecks, 1);
    expect(state.estimates, 0);
    expect(state.signatures, 0);
    expect(state.load, Load.finish);
  });

  testWidgets('fee estimation failure blocks confirmation and permits retry', (
    tester,
  ) async {
    final state = await mount(tester);
    state.estimateError = 'RPC refused estimate';
    await state.sendTransaction();
    expect(state.errorMessage, 'RPC refused estimate');
    expect(state.confirmationRecord, isNull);
    expect(state.signatures, 0);
    expect(state.load, Load.finish);
  });

  testWidgets('contract token needs parent-chain funds before confirmation', (
    tester,
  ) async {
    final state = await mount(tester, contract: true);
    state.estimatedFee = BigInt.one;
    await state.sendTransaction();
    expect(state.confirmationRecord, isNull);
    expect(state.signatures, 0);
    expect(state.load, Load.finish);
    expect(state.signTxCheck(), isFalse);
    state.chainModel = CoinModel()..balance = BigInt.one;
    expect(state.signTxCheck(), isTrue);
    state.totalGasPrice = BigInt.two;
    expect(state.signTxCheck(), isFalse);
    // Fluttertoast clears its display flag on a seven-second timer.
    await tester.pump();
    await tester.pump(const Duration(seconds: 8));
  });

  testWidgets('canceling confirmation never invokes signing and unlocks form', (
    tester,
  ) async {
    final state = await mount(tester);
    state.noteTextEditingController.text = '  test memo  ';
    final operation = state.sendTransaction();
    await tester.pumpAndSettle();
    expect(find.text('Confirm ETH'), findsOneWidget);
    expect(state.confirmationRecord!.walletIndex, 2);
    expect(state.confirmationRecord!.price, BigInt.from(1000000));
    expect(state.confirmationRecord!.message, 'test memo');
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    await operation;
    expect(state.signatures, 0);
    expect(state.load, Load.finish);
  });

  testWidgets(
    'duplicate taps while address lookup runs share one confirmation',
    (tester) async {
      final state = await mount(tester);
      state.addressGate = Completer<String?>();
      final first = state.sendTransaction();
      await state.sendTransaction();
      expect(state.addressChecks, 1);
      expect(state.load, Load.loading);
      state.addressGate!.complete(state.resolvedAddress);
      await tester.pumpAndSettle();
      expect(find.text('Confirm ETH'), findsOneWidget);
      await tester.tap(find.text('Approve'));
      await tester.pumpAndSettle();
      await first;
      expect(state.estimates, 1);
      expect(state.signatures, 1);
      await tester.pump(const Duration(seconds: 8));
    },
  );

  testWidgets(
    'leaving during pending address lookup does not confirm or sign',
    (tester) async {
      final state = await mount(tester);
      state.addressGate = Completer<String?>();
      final operation = state.sendTransaction();
      await tester.pumpWidget(const SizedBox());
      state.addressGate!.complete(state.resolvedAddress);
      await operation;
      expect(state.estimates, 0);
      expect(state.signatures, 0);
      expect(tester.takeException(), isNull);
    },
  );

  for (final field in ['amount', 'address', 'note', 'network']) {
    testWidgets('editing $field during gas lookup discards confirmation', (
      tester,
    ) async {
      final state = await mount(tester);
      state.estimateGate = Completer<bool>();
      final operation = state.sendTransaction();
      await tester.pump();
      expect(state.estimates, 1);
      switch (field) {
        case 'amount':
          state.valueTextEditingController.text = '2';
        case 'address':
          state.toTextEditingController.text = 'another-recipient';
        case 'note':
          state.noteTextEditingController.text = 'new-note';
        case 'network':
          state.coinModel.isTest = true;
      }
      state.estimateGate!.complete(true);
      await operation;
      await tester.pumpAndSettle();
      expect(state.confirmationRecord, isNull);
      expect(state.signatures, 0);
      expect(state.load, Load.finish);
    });
  }

  testWidgets('switching network during confirmation prevents signing', (
    tester,
  ) async {
    final state = await mount(tester);
    final operation = state.sendTransaction();
    await tester.pumpAndSettle();
    expect(find.text('Confirm ETH'), findsOneWidget);
    state.coinModel.isTest = true;
    await tester.tap(find.text('Approve'));
    await tester.pumpAndSettle();
    await operation;
    expect(state.signatures, 0);
    expect(state.load, Load.finish);
  });

  testWidgets(
    'prepared transaction survives leaving and cannot be signed twice',
    (tester) async {
      final state = await mount(tester);
      state.realSigning = true;
      state.submissionGate = Completer<void>();
      final record = TransationRecordModel()
        ..from1 = state.coinModel.address
        ..to1 = state.resolvedAddress!
        ..coin = state.coinModel.coin
        ..coinMiniName = 'ETH'
        ..price = BigInt.one;
      final first = state.signTx(record);
      await tester.pump();
      await state.signTx(record);
      expect(state.submissions, 1);
      expect(state.savedRecords, hasLength(1));
      expect(state.savedRecords.single['txHash'], '0x${'a' * 64}');
      await tester.pumpWidget(const SizedBox());
      state.submissionGate!.complete();
      await first;
      await state.signTx(record);
      expect(state.submissions, 1);
      expect(record.trId, 7);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('token overspend is rejected before confirmation or signing', (
    tester,
  ) async {
    final state = await mount(
      tester,
      contract: true,
      balance: BigInt.from(1000000),
    );
    state.chainModel = CoinModel()..balance = BigInt.from(100);
    state.estimatedFee = BigInt.one;
    state.valueTextEditingController.text = '1.000001';
    final operation = state.sendTransaction();
    await tester.pumpAndSettle();
    final confirmed = state.confirmationRecord != null;
    if (confirmed) {
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
    }
    await operation;
    expect(
      confirmed,
      isFalse,
      reason: 'Insufficient token units must not reach approval',
    );
    expect(state.signatures, 0);
    expect(state.amountErrorMessage, isNotEmpty);
    expect(state.addressChecks, 0);
    expect(state.estimates, 0);
  });

  testWidgets('N42 refreshes a stale high fee before rejecting the amount', (
    tester,
  ) async {
    final state = await mount(tester);
    state.coinModel.coin['coinType'] = 'N';
    state.totalGasPrice = BigInt.from(208692);
    state.valueTextEditingController.text = '9.95';
    state.amountCheck();
    state.estimatedFee = BigInt.from(21420);
    final operation = state.sendTransaction();
    await tester.pumpAndSettle();
    expect(state.confirmationRecord?.gasPrice, BigInt.from(21420));
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    await operation;
  });

  testWidgets('increased fee is revalidated before native confirmation', (
    tester,
  ) async {
    final state = await mount(tester, balance: BigInt.from(10000000));
    state.valueTextEditingController.text = '9';
    state.estimatedFee = BigInt.from(2000000);
    final operation = state.sendTransaction();
    await tester.pumpAndSettle();
    final confirmed = state.confirmationRecord != null;
    if (confirmed) {
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
    }
    await operation;
    expect(
      confirmed,
      isFalse,
      reason: 'Amount plus refreshed fee exceeds native balance',
    );
    expect(state.addressChecks, 1);
    expect(state.estimates, 1);
    expect(state.signatures, 0);
    expect(state.amountErrorMessage, isNotEmpty);
    expect(state.load, Load.finish);
  });

  testWidgets('amount plus refreshed fee exactly at balance can be confirmed', (
    tester,
  ) async {
    final state = await mount(tester, balance: BigInt.from(10000000));
    state.valueTextEditingController.text = '8';
    state.estimatedFee = BigInt.from(2000000);
    final operation = state.sendTransaction();
    await tester.pumpAndSettle();
    expect(find.text('Confirm ETH'), findsOneWidget);
    expect(state.confirmationRecord!.price, BigInt.from(8000000));
    expect(state.confirmationRecord!.gasPrice, BigInt.from(2000000));
    expect(state.amountErrorMessage, isEmpty);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    await operation;
    expect(state.signatures, 0);
    expect(state.load, Load.finish);
  });
}
