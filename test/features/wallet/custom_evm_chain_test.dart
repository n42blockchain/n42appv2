import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/utils/chain/custom_evm_chain.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final previousHttpOverrides = HttpOverrides.current;
  setUpAll(() => HttpOverrides.global = null);
  tearDownAll(() => HttpOverrides.global = previousHttpOverrides);

  test('built-in chains are found by mainnet chain ID', () {
    expect(CustomEvmChain.builtInKeyFor(10), 'OP');
    expect(CustomEvmChain.builtInKeyFor(1), 'ETH');
    expect(CustomEvmChain.chainIdExists(8453), isTrue);
    expect(CustomEvmChain.builtInKeyFor(987654321), isNull);
  });

  test(
    'user-added custom networks participate in chain ID conflict checks',
    () {
      final custom = CustomEvmChain.buildConfig(
        symbol: 'FOO',
        name: 'Foo Chain',
        decimals: 18,
        chainId: 4242,
        rpc: 'https://rpc.foo.example',
        genesisHash: '0xabc',
      );
      final wallet = <String, dynamic>{'FOO': custom};
      final networks = CustomEvmChain.customNetworks(wallet);

      expect(networks, hasLength(1));
      expect(
        CustomEvmChain.chainIdExists(4242, customChains: networks),
        isTrue,
      );
      expect(
        CustomEvmChain.chainIdExists(4243, customChains: networks),
        isFalse,
      );
      // Built-in conflicts still work with the new signature.
      expect(CustomEvmChain.chainIdExists(1, customChains: networks), isTrue);
      expect(CustomEvmChain.chainIdExists(987654321), isFalse);
    },
  );

  test('probe guard blocks IDN and insecure hosts before confirmation', () {
    expect(CustomEvmChain.canProbeRpc('https://rpc.example.com'), isTrue);
    expect(CustomEvmChain.canProbeRpc('https://xn--80ak6aa92e.com'), isFalse);
    expect(CustomEvmChain.canProbeRpc('http://rpc.example.com'), isFalse);
    expect(CustomEvmChain.canProbeRpc('not a url'), isFalse);
  });

  test('custom networks are built without a testnet', () {
    final c = CustomEvmChain.buildConfig(
      symbol: 'FOO',
      name: 'Foo Chain',
      decimals: 18,
      chainId: 4242,
      rpc: 'https://rpc.foo.example',
      genesisHash: '0xabc',
      browser: 'https://scan.foo.example',
    );
    final base = c['baseInfo'] as Map;
    expect(base['custom'], isTrue);
    expect(base['chainId'], 4242);
    expect(base['genesisHash'], '0xabc');
    expect(base['browser'], 'https://scan.foo.example/');
    expect(c['supportTest'], isFalse);
    expect(base['chainId_test'], 0);
    expect(c['testnetChainID'], 0);
  });

  group('verifyRpc', () {
    late HttpServer server;
    var reportedChainId = '0x1092'; // 4242
    var failAll = false;

    setUp(() async {
      reportedChainId = '0x1092';
      failAll = false;
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      server.listen((request) async {
        final body = jsonDecode(await utf8.decoder.bind(request).join()) as Map;
        if (failAll) {
          request.response.statusCode = 500;
          await request.response.close();
          return;
        }
        final Object result = switch (body['method']) {
          'eth_gasPrice' => '0x1',
          'eth_chainId' => reportedChainId,
          'eth_getBlockByNumber' => {'hash': '0x${'ab' * 32}', 'number': '0x0'},
          _ => '0x0',
        };
        request.response.headers.contentType = ContentType.json;
        request.response.write(
          jsonEncode({'jsonrpc': '2.0', 'id': body['id'], 'result': result}),
        );
        await request.response.close();
      });
    });
    tearDown(() => server.close(force: true));

    String rpc() => 'http://127.0.0.1:${server.port}';

    test('accepts a matching chain and pins the genesis hash', () async {
      final r = await CustomEvmChain.verifyRpc(rpc(), 4242);
      expect(r.isOk, isTrue);
      expect(r.genesisHash, isNotEmpty);
    });

    test('rejects an RPC reporting another chain ID', () async {
      reportedChainId = '0xa';
      final r = await CustomEvmChain.verifyRpc(rpc(), 4242);
      expect(r.failure, CustomRpcFailure.chainIdMismatch);
      expect(r.reportedChainId, 10);
    });

    test('reports an unreachable RPC', () async {
      failAll = true;
      final r = await CustomEvmChain.verifyRpc(rpc(), 4242);
      expect(r.failure, CustomRpcFailure.unreachable);
    });
  });
}
