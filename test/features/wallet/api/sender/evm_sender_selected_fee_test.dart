import 'package:n42_wallet/core/analytics/local_analytics.dart';

import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/evm_sender.dart';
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

/// eth_gasPrice = 1_000_000 (embeds a large suggested tip, like OP mainnet).
class _Rpc {
  late final HttpServer server;
  String estimate = '0x5208';
  Map<String, dynamic>? estimatedTx;
  String? latestBaseFee = '0x64'; // 100 wei; null → block lookup fails

  Future<void> start() async {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      final body = jsonDecode(
        await utf8.decoder.bind(request).join(),
      ) as Map<String, dynamic>;
      if (body['method'] == 'eth_estimateGas') {
        estimatedTx = (body['params'] as List).first as Map<String, dynamic>;
      }
      final Object? result = switch (body['method'] as String) {
        'eth_chainId' => '0x1',
        'eth_getBalance' => '0x${(BigInt.one << 100).toRadixString(16)}',
        'eth_gasPrice' => '0xf4240',
        'eth_estimateGas' => estimate,
        'eth_getBlockByNumber' =>
          latestBaseFee == null ? null : {'baseFeePerGas': latestBaseFee},
        'eth_sendRawTransaction' => '0xfixturehash',
        _ => '0x0',
      };
      request.response.headers.contentType = ContentType.json;
      request.response.write(
        jsonEncode({'jsonrpc': '2.0', 'id': body['id'], 'result': result}),
      );
      await request.response.close();
    });
  }

  String get url => 'http://127.0.0.1:${server.port}';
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
    String coinType = 'ETH',
    Future<void> Function(String)? persist,
    BigInt? cap,
    BigInt? tip,
    BigInt? tipOverride,
    BigInt? gasPriceOverride,
  }) => SendParams(
    coinType: coinType,
    beforeBroadcast: persist,
    fromAddress: '0x0000000000000000000000000000000000000001',
    toAddress: '0x0000000000000000000000000000000000000002',
    amount: 0,
    decimals: 18,
    path: '',
    privateKey: 'fixture-key',
    chainConfig: {'chainId': 1, 'service': rpc.url},
    nonceOverride: BigInt.zero,
    valueWeiOverride: BigInt.from(1000),
    selectedMaxFeePerGas: cap,
    selectedPriorityFeePerGas: tip,
    tipOverride: tipOverride,
    gasPriceOverride: gasPriceOverride,
  );

  String hex(int v) => v.toRadixString(16);

  for (final (estimate, limit) in [
    (21000, 21420),
    (204600, 208692),
    (204601, 208694),
  ]) {
    test('N42 native transfer signs RPC estimate $estimate plus 2%', () async {
      rpc.estimate = '0x${hex(estimate)}';
      final transfer = params(coinType: 'N');
      final result = await sender.send(transfer);
      expect(result.success, isTrue, reason: result.error);
      expect(rpc.estimatedTx!['to'], transfer.toAddress);
      expect(rpc.estimatedTx!['value'], '0x3e8');
      expect(rpc.estimatedTx, isNot(contains('gas')));
      expect(signer.payloads.single['gasLimit'], hex(limit));
    });
  }

  test('broadcast hash mismatch stays unknown in local metrics', () async {
    final metrics = LocalAnalytics.instance..enabled = true;
    addTearDown(metrics.reset);
    final result = await sender.send(params(persist: (_) async {}));
    expect(result.success, isFalse);
    expect(result.txHash, isNotNull);
    expect(metrics.snapshot.keys.map((k) => (k.$1, k.$2)), [
      (ProductMetric.txSign, ProductResult.success),
      (ProductMetric.txSubmit, ProductResult.unknown),
    ]);
  });

  test('a new session cannot observe an earlier queued broadcast', () async {
    final metrics = LocalAnalytics.instance..enabled = true;
    addTearDown(metrics.reset);
    await sender.send(
      params(
        persist: (_) async {
          metrics.reset();
          metrics.enabled = true;
        },
      ),
    );
    expect(metrics.snapshot, isEmpty);
  });

  test('without a selection the fee is derived from eth_gasPrice', () async {
    final metrics = LocalAnalytics.instance..enabled = true;
    addTearDown(metrics.reset);
    final r = await sender.send(params());
    expect(metrics.snapshot.keys.map((k) => (k.$1, k.$2)), [
      (ProductMetric.txSign, ProductResult.success),
      (ProductMetric.txSubmit, ProductResult.success),
    ]);
    expect(r.success, isTrue);
    expect(signer.payloads.single['gasPrice'], hex(2000000));
    expect(signer.payloads.single['gasPrice2'], hex(1000000));
  });

  test('signs with the fee cap and tip the user selected', () async {
    final r = await sender.send(
      params(cap: BigInt.from(20000), tip: BigInt.from(300)),
    );
    expect(r.success, isTrue);
    expect(signer.payloads.single['gasPrice'], hex(20000));
    expect(signer.payloads.single['gasPrice2'], hex(300));
  });

  test('a stale cap cannot exceed the user-approved maximum', () async {
    rpc.latestBaseFee = '0x2710'; // 10_000
    final r = await sender.send(
      params(cap: BigInt.from(5000), tip: BigInt.from(300)),
    );
    expect(r.success, isFalse);
    expect(signer.payloads, isEmpty);
  });

  test('base-fee lookup failure keeps the selected cap', () async {
    rpc.latestBaseFee = null;
    final r = await sender.send(
      params(cap: BigInt.from(5000), tip: BigInt.from(300)),
    );
    expect(r.success, isTrue);
    expect(signer.payloads.single['gasPrice'], hex(5000));
  });

  test('replacement overrides still raise a selected fee', () async {
    final r = await sender.send(
      params(
        cap: BigInt.from(20000),
        tip: BigInt.from(300),
        gasPriceOverride: BigInt.from(50000),
        tipOverride: BigInt.from(4000),
      ),
    );
    expect(r.success, isTrue);
    expect(signer.payloads.single['gasPrice'], hex(50000));
    expect(signer.payloads.single['gasPrice2'], hex(4000));
  });

  test('legacy chains sign with the selected gasPrice', () async {
    final r = await sender.send(
      params(coinType: 'ETC', cap: BigInt.from(7000), tip: BigInt.from(7000)),
    );
    expect(r.success, isTrue);
    expect(signer.payloads.single['gasPrice'], hex(7000));
    expect(signer.payloads.single['is1559'], 'false');
  });
}
