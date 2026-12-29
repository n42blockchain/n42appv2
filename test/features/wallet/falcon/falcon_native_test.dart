import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_crypto.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_transaction.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_vault.dart';
import 'package:web3dart/web3dart.dart' show bytesToHex, hexToBytes;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final path = Platform.environment['N42_PQ_LIBRARY'];
  if (path == null) {
    test(
      'native Falcon suite requires compiled library',
      () {},
      skip: 'Set N42_PQ_LIBRARY to libn42_pq',
    );
    return;
  }
  final crypto = FalconCrypto(DynamicLibrary.open(path));
  setUp(() => FlutterSecureStorage.setMockInitialValues({}));
  test(
    'vault binds signing to the digest supplied before storage awaits',
    () async {
      final vault = FalconVault(crypto, 'audit-digest-snapshot');
      await vault.create();
      final public = (await vault.publicKey())!;
      final digest = Uint8List(32)..[0] = 1;
      final expected = Uint8List.fromList(digest);
      final signing = vault.sign(digest);
      digest[0] = 2;
      final signature = await signing;
      expect(crypto.verify(public, expected, signature), isTrue);
      expect(crypto.verify(public, digest, signature), isFalse);
    },
  );

  test('real signatures reject changed message and wrong public key', () {
    final a = crypto.generate(), b = crypto.generate();
    final msg = Uint8List(32)..[0] = 1;
    final signature = crypto.sign(a.secretKey, msg);
    expect(signature.length, 666);
    expect(crypto.verify(a.publicKey, msg, signature), true);
    expect(crypto.verify(b.publicKey, msg, signature), false);
    msg[0] = 2;
    expect(crypto.verify(a.publicKey, msg, signature), false);
    a.secretKey.fillRange(0, a.secretKey.length, 0);
    b.secretKey.fillRange(0, b.secretKey.length, 0);
  });
  test('invalid imported secret key is rejected before native signing', () {
    final malformed = Uint8List(1281)..[0] = 0x59;
    expect(() => crypto.sign(malformed, Uint8List(32)), throwsA(anything));
  });
  // Public vector from N42-rs 2d7e88b, falcon512_wallet_v1.json.
  test(
    'N42_PQ_WALLET_INTERFACE_V1 published address, digest and signature',
    () {
      final data = jsonDecode(
        File('test/features/wallet/falcon/n42_v1_public.json')
            .readAsStringSync(),
      );
      final pub = hexToBytes(data['publicKey'] as String);
      final signature = hexToBytes(data['signature'] as String);
      final vector = FalconTransaction(
        chainId: BigInt.from(94),
        nonce: BigInt.zero,
        recipient: '0x2222222222222222222222222222222222222222',
        tipCap: BigInt.one,
        feeCap: BigInt.two,
        gas: BigInt.from(21000),
        value: BigInt.one,
        publicKey: pub,
      );
      expect(vector.sender, '0x8e1fda04fe3442cd9ca8b21b6b76d013cc54e863');
      expect(
        vector.review()['signingHash'],
        '0x556cca618a6a8a705a33c40d1f74e59fe4c29651e3c650f2a14fced3912b3dce',
      );
      expect(crypto.verify(pub, vector.digest, signature), isTrue);
      signature.first = 0;
      expect(() => vector.encodeSigned(signature), throwsArgumentError);
    },
  );
  test('transaction digest binds all fields and key ownership', () {
    final pair = crypto.generate();
    FalconTransaction tx({int chain = 94, int nonce = 0, int value = 1}) =>
        FalconTransaction(
          chainId: BigInt.from(chain),
          nonce: BigInt.from(nonce),
          recipient: '0x2222222222222222222222222222222222222222',
          value: BigInt.from(value),
          gas: BigInt.from(21000),
          tipCap: BigInt.one,
          feeCap: BigInt.two,
          publicKey: pair.publicKey,
        );
    // Host-only corpus. The network must independently verify these rules.
    for (var nonce = 0; nonce < 100; nonce++) {
      final digest = tx(nonce: nonce).digest;
      final signature = crypto.sign(pair.secretKey, digest);
      expect(crypto.verify(pair.publicKey, digest, signature), isTrue);
      for (final other in [tx(chain: 95, nonce: nonce), tx(nonce: nonce + 1)]) {
        expect(crypto.verify(pair.publicKey, other.digest, signature), isFalse);
      }
    }
    final base = tx();
    final sig = crypto.sign(pair.secretKey, base.digest);
    expect(crypto.verify(pair.publicKey, base.digest, sig), true);
    for (final other in [tx(chain: 95), tx(nonce: 1), tx(value: 2)]) {
      expect(crypto.verify(pair.publicKey, other.digest, sig), false);
    }
    final key = base.publicKey;
    key[0] ^= 1;
    expect(base.publicKey, pair.publicKey);
    final output = Platform.environment['N42_PQ_VECTOR_OUTPUT'];
    if (output != null) {
      File(output).writeAsStringSync(
        jsonEncode({
          ...base.review(),
          'preimage': bytesToHex(base.signingPreimage, include0x: true),
          'signature': bytesToHex(sig, include0x: true),
          'rawTransaction': bytesToHex(base.encodeSigned(sig), include0x: true),
        }),
      );
    }
    pair.secretKey.fillRange(0, pair.secretKey.length, 0);
  });
  test(
    'encrypted backup survives restart; wrong password and scope do not sign',
    () async {
      final vault = FalconVault(crypto, 'account-a');
      await vault.create();
      final before = await vault.publicKey();
      expect(await vault.backupVerified(), false);
      final blob = await vault.backup('long-test-password');
      expect((jsonDecode(blob) as Map).keys, isNot(contains('secret')));
      await vault.verifyBackup(blob, 'long-test-password');
      expect(await vault.backupVerified(), true);
      final restored = FalconVault(crypto, 'account-b');
      await expectLater(
        restored.restore(blob, 'wrong-password-123'),
        throwsA(anything),
      );
      expect(await restored.publicKey(), isNull);
      await restored.restore(blob, 'long-test-password');
      expect(await restored.publicKey(), before);
      final reopened = FalconVault(crypto, 'account-b');
      final msg = Uint8List(32)..[0] = 7;
      expect(crypto.verify(before!, msg, await reopened.sign(msg)), true);
      await expectLater(restored.create(), throwsStateError);
      await expectLater(
        restored.restore(blob, 'long-test-password'),
        throwsStateError,
      );
      await expectLater(
        FalconVault(crypto, 'empty').sign(msg),
        throwsStateError,
      );
    },
  );
}
