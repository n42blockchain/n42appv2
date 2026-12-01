import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/evm_sender.dart';
import 'package:n42_wallet/features/wallet/utils/chain/l1_data_fee.dart';
import 'package:n42_wallet/generated/l10n.dart';

class _FakeSigner extends Trustdart {
  final payloads = <Map<String, dynamic>>[];

  @override
  Future<Map> generateAddress(
    String coin,
    String path,
    String addressType, {
    String mnemonic = '',
    String passphrase = '',
    String pk = '',
    bool isImport = false,
    bool isTest = false,
    bool logFailure = true,
  }) async => {'legacy': '0x0000000000000000000000000000000000000001'};

  @override
  Future<String> signTransaction(
    String coin,
    String path,
    Map txData, {
    String mnemonic = '',
    String pk = '',
    String passphrase = '',
  }) async {
    payloads.add(Map<String, dynamic>.from(txData));
    return 'f8${List.filled(100, '0').join()}';
  }
}

/// Local RPC: gasPrice 1 (EIP-1559 → cap 2), estimate 21. On OP the sender
/// pads the limit ×1.5 then ×1.2 (→ 39), so the L2 execution fee is 78 wei.
class _Rpc {
  late final HttpServer server;
  final methods = <String>[];
  final oracleCalls = <String>[];
  final oracleTargets = <String>[];
  int chainId = 10;
  BigInt nativeBalance = BigInt.from(10000);
  BigInt tokenBalance = BigInt.from(1) << 100;

  /// Oracle reply; null simulates a chain/RPC without the predeploy.
  BigInt? l1Fee = BigInt.from(1000);

  /// Mantle `tokenRatio()` reply; null simulates a failed call.
  BigInt? tokenRatio = BigInt.one;
  BigInt operatorFee = BigInt.zero;

  static final _oracles = {
    L1DataFee.opStackOracle.toLowerCase(),
    L1DataFee.scrollOracle.toLowerCase(),
  };

  Future<void> start() async {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      final body = jsonDecode(
        await utf8.decoder.bind(request).join(),
      ) as Map<String, dynamic>;
      final method = body['method'] as String;
      methods.add(method);
      Object? result;
      if (method == 'eth_call') {
        final call = (body['params'] as List).first as Map;
        final to = (call['to'] as String).toLowerCase();
        final data = call['data'] as String;
        if (_oracles.contains(to) && data == L1DataFee.tokenRatioCall) {
          result = tokenRatio == null ? '0x' : _word(tokenRatio!);
        } else if (_oracles.contains(to) && data.length == 74) {
          result = _word(operatorFee);
        } else if (_oracles.contains(to)) {
          oracleCalls.add(data);
          oracleTargets.add(to);
          result = l1Fee == null ? '0x' : _word(l1Fee!);
        } else {
          result = _word(tokenBalance);
        }
      } else {
        result = switch (method) {
          'eth_chainId' => _hex(BigInt.from(chainId)),
          'eth_getBalance' => _hex(nativeBalance),
          'eth_gasPrice' => '0x1',
          'eth_estimateGas' => '0x15',
          'eth_sendRawTransaction' => '0xfixturehash',
          _ => '0x0',
        };
      }
      request.response.headers.contentType = ContentType.json;
      request.response.write(
        jsonEncode({'jsonrpc': '2.0', 'id': body['id'], 'result': result}),
      );
      await request.response.close();
    });
  }

  String get url => 'http://127.0.0.1:${server.port}';
  static String _hex(BigInt v) => '0x${v.toRadixString(16)}';
  static String _word(BigInt v) => '0x${v.toRadixString(16).padLeft(64, '0')}';
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final previousHttpOverrides = HttpOverrides.current;
  setUpAll(() async {
    HttpOverrides.global = null;
    await S.load(const Locale('en'));
  });
  tearDownAll(() => HttpOverrides.global = previousHttpOverrides);

  late _Rpc rpc;
  late _FakeSigner signer;
  late EvmSender sender;
  setUp(() async {
    rpc = _Rpc();
    await rpc.start();
    addTearDown(() => rpc.server.close(force: true));
    signer = _FakeSigner();
    sender = EvmSender(trustdart: signer);
  });

  SendParams params({
    String coinType = 'OP',
    BigInt? value,
    String contract = '',
    bool sendMax = false,
  }) => SendParams(
    coinType: coinType,
    fromAddress: '0x0000000000000000000000000000000000000001',
    toAddress: '0x0000000000000000000000000000000000000002',
    amount: 1,
    decimals: 18,
    tokenDecimals: 18,
    path: '',
    contractAddress: contract,
    privateKey: 'fixture-key',
    chainConfig: {'chainId': rpc.chainId, 'service': rpc.url},
    nonceOverride: BigInt.zero,
    valueWeiOverride: contract.isEmpty ? value : null,
    tokenValueWeiOverride: contract.isEmpty ? null : value,
    sendMax: sendMax,
  );

  group('L1DataFee', () {
    test('encodes getL1Fee(bytes) with the canonical selector', () {
      final encoded = L1DataFee.encodeGetL1Fee(
        Uint8List.fromList([0xab, 0xcd]),
      );
      expect(encoded.substring(0, 10), '0x49948e0e');
      expect(
        encoded.substring(10),
        '${'20'.padLeft(64, '0')}${'2'.padLeft(64, '0')}'
        '${'abcd'.padRight(64, '0')}',
      );
    });

    test('decodes only a single uint256 word', () {
      expect(
        L1DataFee.decodeUint256('0x${'f'.padLeft(64, '0')}'),
        BigInt.from(15),
      );
      expect(L1DataFee.decodeUint256('0x'), isNull);
      expect(L1DataFee.decodeUint256(null), isNull);
      expect(L1DataFee.decodeUint256('0x-${'1' * 63}'), isNull);
    });

    test('encodes tokenRatio() with the canonical selector', () {
      expect(L1DataFee.tokenRatioCall, '0x06f837d3');
    });

    test('covers OP Stack, Scroll and Mantle but not Ethereum or Arbitrum', () {
      expect(L1DataFee.appliesTo(10), isTrue);
      expect(L1DataFee.appliesTo(8453), isTrue);
      expect(L1DataFee.oracles[534352]!.address, L1DataFee.scrollOracle);
      expect(L1DataFee.oracles[5000]!.scaleByTokenRatio, isTrue);
      expect(L1DataFee.oracles[10]!.scaleByTokenRatio, isFalse);
      expect(L1DataFee.appliesTo(1), isFalse);
      expect(L1DataFee.appliesTo(42161), isFalse);
      expect(L1DataFee.appliesTo(null), isFalse);
    });
  });

  test('send max on OP Stack leaves room for the buffered L1 fee', () async {
    final result = await sender.send(
      params(value: rpc.nativeBalance, sendMax: true),
    );
    expect(result.success, isTrue);
    // 10000 - 78 (L2) - 1200 (1000 L1 fee + 20%) = 8722, signed once.
    expect(signer.payloads, hasLength(1));
    expect(signer.payloads.last['amount'], BigInt.from(8722).toRadixString(16));
    expect(rpc.oracleCalls, hasLength(1));
    expect(rpc.methods.last, 'eth_sendRawTransaction');
  });

  test('send max reserves a separate operator fee in native units', () async {
    rpc
      ..chainId = 5000
      ..tokenRatio = BigInt.from(2)
      ..operatorFee = BigInt.from(100);
    final result = await sender.send(
      params(coinType: 'MNT', value: rpc.nativeBalance, sendMax: true),
    );
    expect(result.success, isTrue);
    expect(
      signer.payloads.single['amount'],
      (10000 - 52 - 2520).toRadixString(16),
    );
  });

  test('fixed amount that cannot also pay the L1 fee is rejected', () async {
    final result = await sender.send(params(value: BigInt.from(9000)));
    expect(result.success, isFalse);
    expect(result.error, S.current.g_key_wallet_m5('OP'));
    expect(signer.payloads, isEmpty);
    expect(rpc.methods, isNot(contains('eth_sendRawTransaction')));
  });

  test('token send fails when native balance cannot pay the L1 fee', () async {
    rpc.nativeBalance = BigInt.from(1000);
    final result = await sender.send(
      params(
        value: BigInt.from(5),
        contract: '0x0000000000000000000000000000000000000003',
      ),
    );
    expect(result.success, isFalse);
    expect(result.error, S.current.g_key_wallet_m5('OP'));
    expect(signer.payloads, isEmpty);
    expect(rpc.methods, isNot(contains('eth_sendRawTransaction')));
  });

  test('unreachable oracle falls back to the previous behaviour', () async {
    rpc.l1Fee = null;
    final result = await sender.send(params(value: BigInt.from(9000)));
    expect(result.success, isTrue);
    expect(signer.payloads, hasLength(1));
  });

  test('non-OP Stack chains never query the oracle', () async {
    rpc.chainId = 1;
    final result = await sender.send(
      params(coinType: 'ETH', value: BigInt.from(9000)),
    );
    expect(result.success, isTrue);
    expect(rpc.oracleCalls, isEmpty);
  });

  test('Scroll queries its own oracle and reserves the L1 fee', () async {
    rpc.chainId = 534352;
    final result = await sender.send(
      params(coinType: 'SCROLL', value: rpc.nativeBalance, sendMax: true),
    );
    expect(result.success, isTrue);
    expect(rpc.oracleTargets, [L1DataFee.scrollOracle.toLowerCase()]);
    // 10000 - 52 (L2, no OP gas padding) - 1200 (1000 L1 fee + 20%) = 8748.
    expect(signer.payloads.last['amount'], BigInt.from(8748).toRadixString(16));
  });

  test('Mantle scales the oracle fee by tokenRatio into MNT', () async {
    rpc
      ..chainId = 5000
      ..l1Fee = BigInt.from(2)
      ..tokenRatio = BigInt.from(500);
    final result = await sender.send(
      params(coinType: 'MNT', value: rpc.nativeBalance, sendMax: true),
    );
    expect(result.success, isTrue);
    // 2 × 500 = 1000 MNT-wei L1 fee → same reservation as above.
    expect(signer.payloads.last['amount'], BigInt.from(8748).toRadixString(16));
  });

  test('Mantle without tokenRatio never reserves an unscaled fee', () async {
    rpc
      ..chainId = 5000
      ..l1Fee = BigInt.from(2)
      ..tokenRatio = null;
    final result = await sender.send(
      params(coinType: 'MNT', value: rpc.nativeBalance, sendMax: true),
    );
    // Falls back to the pre-L1-fee behaviour: a single signature.
    expect(result.success, isTrue);
    expect(signer.payloads, hasLength(1));
  });
}
