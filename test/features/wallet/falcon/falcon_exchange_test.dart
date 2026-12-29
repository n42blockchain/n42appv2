import 'dart:convert';
import 'dart:ffi';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_crypto.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_exchange.dart';
import 'package:n42_wallet/features/wallet/falcon/falcon_transaction.dart';

void main() {
  final path = Platform.environment['N42_PQ_LIBRARY'];
  if (path == null) {
    test('Falcon exchange requires native library', () {}, skip: true);
    return;
  }
  final crypto = FalconCrypto(DynamicLibrary.open(path));
  final pair = crypto.generate();
  final tx = FalconTransaction(
    chainId: BigInt.from(94),
    nonce: BigInt.zero,
    recipient: '0x2222222222222222222222222222222222222222',
    value: BigInt.from(123456789),
    gas: BigInt.from(21000),
    tipCap: BigInt.one,
    feeCap: BigInt.from(20),
    publicKey: pair.publicKey,
  );
  tearDownAll(() => pair.secretKey.fillRange(0, pair.secretKey.length, 0));

  test(
    'signed transfer verifies independently and matches exact exported bytes',
    () {
      final encoded = FalconExchange.transfer(
        tx,
        crypto.sign(pair.secretKey, tx.digest),
      );
      final checked = FalconExchange.verifyTransfer(encoded, crypto);
      expect(checked.tx.review(), tx.review());
      final map = jsonDecode(encoded) as Map<String, dynamic>;
      for (final field in map.keys) {
        final bad = jsonEncode({...map, field: '${map[field]}0'});
        expect(
          () => FalconExchange.verifyTransfer(bad, crypto),
          throwsFormatException,
          reason: field,
        );
      }
      final badSig = checked.signature..[12] ^= 1;
      expect(
        () => FalconExchange.verifyTransfer(
          FalconExchange.transfer(tx, badSig),
          crypto,
        ),
        throwsFormatException,
      );
      expect(
        () => FalconExchange.verifyTransfer(' ' * 20000, crypto),
        throwsFormatException,
      );
      final out = Platform.environment['N42_FALCON_PUBLIC_FIXTURE'];
      if (out != null) File(out).writeAsStringSync(encoded);
    },
  );

  test(
    'address proof binds a fresh challenge, independent sender and chain',
    () {
      final challenge = FalconExchange.challenge();
      final digest = FalconExchange.proofDigest(
        tx.chainId,
        tx.sender,
        challenge,
      );
      final proof = FalconExchange.proof(
        pair.publicKey,
        crypto.sign(pair.secretKey, digest),
      );
      bool verify(BigInt chain, String address, String nonce) =>
          FalconExchange.verifyProof(proof, crypto, chain, address, nonce);
      expect(verify(tx.chainId, tx.sender, challenge), isTrue);
      final out = Platform.environment['N42_FALCON_PUBLIC_FIXTURE'];
      if (out != null) {
        File('$out.proof').writeAsStringSync(
          jsonEncode({'challenge': challenge, 'proof': jsonDecode(proof)}),
        );
      }
      expect(verify(tx.chainId, tx.recipient, challenge), isFalse);
      expect(verify(BigInt.one, tx.sender, challenge), isFalse);
      expect(
        verify(tx.chainId, tx.sender, FalconExchange.challenge()),
        isFalse,
      );
      expect(() => verify(tx.chainId, tx.sender, '123'), throwsFormatException);
      expect(
        FalconExchange.verifyProof(
          FalconExchange.proof(
            pair.publicKey,
            crypto.sign(pair.secretKey, tx.digest),
          ),
          crypto,
          tx.chainId,
          tx.sender,
          challenge,
        ),
        isFalse,
      );
    },
  );
}
