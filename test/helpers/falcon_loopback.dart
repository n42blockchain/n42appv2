import 'dart:ffi';
import 'dart:io';

import 'package:web3dart/web3dart.dart' show bytesToHex;

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_crypto.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_network.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_exchange.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // Flutter normally replaces HttpClient with a fake. Use the local node only.
  HttpOverrides.global = null;
  test('actual loopback N42 Falcon node', () async {
    final work = Platform.environment['N42_TEST_DIR']!;
    FlutterSecureStorage.setMockInitialValues({});
    final crypto = FalconCrypto(
      DynamicLibrary.open(Platform.environment['N42_PQ_LIBRARY']!),
    );
    final signed = FalconExchange.verifyTransfer(
      File('$work/wallet.json').readAsStringSync(),
      crypto,
    );
    final tx = signed.tx;
    final endpoint = File('$work/endpoint');
    final url = endpoint.readAsStringSync();
    expect(url, matches(r'^http://127\.0\.0\.1:[0-9]+/?$'));
    final net = FalconNetwork.endpoint(url);
    expect(tx.chainId, BigInt.from(1142));
    final quote = await net.suggest(tx.chainId, tx.sender);
    expect(quote.nonce, tx.nonce);
    expect(quote.cap, greaterThanOrEqualTo(quote.tip));
    await net.validate(tx);
    final hash = await net.submit(
      tx,
      signed.signature,
      crypto,
      isOwnerCurrent: () => true,
    );
    debugPrint('Submitted $hash');
    for (int i = 0; i < 100; i++) {
      final state = await net.reconcileAccount(
        tx.chainId,
        tx.sender,
        expectedHash: hash,
      );
      if (state == 'confirmed') {
        final r = await net.rpc('eth_getTransactionReceipt', [hash]) as Map;
        expect(FalconNetwork.quantity(r['type']), BigInt.from(5));
        expect(
          FalconNetwork.quantity(
            await net.rpc('eth_getBalance', [tx.recipient, 'latest']),
          ),
          tx.value,
        );
        expect(
          FalconNetwork.quantity(
            await net.rpc('eth_getTransactionCount', [tx.sender, 'latest']),
          ),
          BigInt.one,
        );
        final mined = await net.rpc('eth_getTransactionByHash', [hash]) as Map;
        expect(mined['hash'], hash);
        debugPrint('RPC fields ${mined.keys.toList()}');
        expect(mined['type'], '0x5');
        expect(mined['algType'], '0x0');
        expect(mined['pubkeyMode'], '0x0');
        expect(mined['pubkey'], tx.review()['publicKey']);
        expect(
          mined['signature'],
          bytesToHex(signed.signature, include0x: true),
        );
        expect(await net.pending(tx), isNull);
        debugPrint(
          'Confirmed at ${await net.rpc("eth_blockNumber", [])} type=${r["type"]}, credited=${tx.value}, nonce=1',
        );
        File('$work/confirmed').writeAsStringSync(hash);
        return;
      }
      expect(state, 'pending');
      await Future.delayed(const Duration(milliseconds: 500));
    }
    fail('no confirmation');
  }, timeout: Timeout(const Duration(minutes: 15)));
}
