import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:web3dart/web3dart.dart' as web3;

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:n42_wallet/features/wallet/api/dex_session.dart';

void main() {
  if (const bool.fromEnvironment('SWAP_PUBLIC_QUOTE')) {
    test(
      'public ETH login and quote with a disposable EOA, no broadcast',
      () async {
        final key = web3.EthPrivateKey.createRandom(Random.secure());
        final address = key.address.with0x;
        final session = DexSession(address);
        addTearDown(session.close);
        await session.login(
          (message) async => web3.bytesToHex(
            key.signPersonalMessageToUint8List(
              Uint8List.fromList(utf8.encode(message)),
            ),
            include0x: true,
          ),
        );
        expect(session.active, isTrue);
        final result = await session.getQuote(
          chain: 'ETH',
          tokenIn: DexSession.weth,
          tokenOut: DexSession.usdc,
          amountIn: '10000000000000000',
          userAddr: address,
        );
        expect(result.error, false);
        expect(
          await session.preflight(result.data['order_id'] as String),
          true,
        );
        final history = await session.getHistory('');
        expect(history.error, false);
        expect(
          (history.data as List).single['order_id'],
          result.data['order_id'],
        );
      },
      timeout: const Timeout(Duration(seconds: 80)),
    );
  }
  const wallet = '0x1111111111111111111111111111111111111111';
  test('session requires explicit approval, never forwards a UUID and expires on 401', () async {
    final routes = <String>[];
    final session = DexSession(
      wallet,
      client: MockClient((r) async {
        expect(r.followRedirects, false);
        expect(r.url.host, 'api.n42.world');
        expect(r.body, isNot(contains('legacy')));
        final path = r.url.pathSegments.last;
        routes.add(path);
        if (path == 'history') return http.Response('{}', 401);
        final data = switch (path) {
          'challenge' => {'nonce': 'f' * 64},
          'verify' => {'token': 'a' * 64},
          'commit' || 'preflight' => true,
          _ => throw StateError(path),
        };
        if (path == 'commit') {
          expect(r.headers['authorization'], 'Bearer ${'a' * 64}');
        }
        return http.Response(jsonEncode({'code': 200, 'data': data}), 200);
      }),
    );
    addTearDown(session.close);
    await session.login((_) async => null);
    expect(session.active, false);
    expect(routes, ['challenge']);
    await session.login((msg) async {
      expect(
        msg,
        'N42 Wallet | api.n42.world\nSign in to Swap only. No transaction or asset approval.\nWallet: $wallet\nNonce: ${'f' * 64}',
      );
      return 'signature';
    });
    expect(await session.preflight('eth_order'), true);
    expect(
      (await session.commit('legacy', 'eth_order', '0xhash')).error,
      false,
    );
    final expired = session.ended;
    expect((await session.getHistory('legacy')).error, true);
    await expired.timeout(const Duration(seconds: 1));
    expect(session.active, false);
    expect(await session.preflight('eth_order'), false);
    expect(routes, [
      'challenge',
      'challenge',
      'verify',
      'preflight',
      'commit',
      'history',
    ]);
  });
  test('pilot rejects incorrect token units and unknown contracts', () {
    expect(DexSession.validUnits(DexSession.weth, 18), true);
    expect(DexSession.validUnits(DexSession.usdc, 6), true);
    expect(DexSession.validUnits(DexSession.usdc, 18), false);
    expect(DexSession.validUnits(wallet, 18), false);
  });
  test('exact input ABI binds token pair, wallet, fee and minimum', () {
    String word(String hex) => hex.padLeft(64, '0');
    String data(String input, String min) =>
        '0x04e45aaf${word(input)}${word(DexSession.usdc.substring(2))}${word("1f4")}${word(wallet.substring(2))}${word("64")}${word(min)}${word("0")}';
    bool valid(String encoded) => DexSession.validSwap(
      encoded,
      DexSession.weth,
      DexSession.usdc,
      wallet,
      BigInt.from(100),
      BigInt.from(199),
    );
    expect(valid(data(DexSession.weth.substring(2), 'c7')), true);
    expect(valid(data(DexSession.weth.substring(2), '00')), false);
    expect(valid(data(wallet.substring(2), 'c7')), false);
  });
}
