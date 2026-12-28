import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:web3dart/web3dart.dart' show bytesToHex, hexToBytes, keccak256;

import 'falcon_crypto.dart';
import 'falcon_transaction.dart';

/// Public, offline formats only. Never accept an arbitrary digest for signing.
abstract final class FalconExchange {
  static String _hex(Uint8List bytes) => bytesToHex(bytes, include0x: true);
  static String address(Uint8List key) => _hex(keccak256(key).sublist(12));

  static Map<String, dynamic> _parse(String text) {
    if (text.length > 12000) throw const FormatException();
    final data = jsonDecode(text);
    if (data is! Map<String, dynamic>) throw const FormatException();
    return data;
  }

  static Uint8List _bytes(Object? value, int size) {
    if (value is! String ||
        value.length != 2 + size * 2 ||
        !RegExp(r'^0x[0-9a-f]+$').hasMatch(value)) {
      throw const FormatException();
    }
    return hexToBytes(value);
  }

  static String transfer(FalconTransaction tx, Uint8List signature) =>
      jsonEncode({
        'format': 'n42-pq-offline-signature-v1',
        ...tx.review(),
        'signature': _hex(signature),
        'rawTransaction': _hex(tx.encodeSigned(signature)),
      });

  static ({FalconTransaction tx, Uint8List signature}) verifyTransfer(
    String text,
    FalconCrypto crypto,
  ) {
    final data = _parse(text);
    BigInt number(String field) {
      final value = data[field];
      if (value is! String || !RegExp(r'^[0-9]{1,78}$').hasMatch(value)) {
        throw const FormatException();
      }
      return BigInt.parse(value);
    }

    final signature = _bytes(data['signature'], FalconCrypto.maxSignatureSize);
    final recipient = data['recipient'];
    if (recipient is! String ||
        !RegExp(r'^0x[0-9a-fA-F]{40}$').hasMatch(recipient)) {
      throw const FormatException();
    }
    final FalconTransaction tx;
    try {
      tx = FalconTransaction(
        chainId: number('chainId'),
        nonce: number('nonce'),
        recipient: recipient,
        value: number('valueWei'),
        gas: number('gas'),
        tipCap: number('maxPriorityFeePerGas'),
        feeCap: number('maxFeePerGas'),
        publicKey: _bytes(data['publicKey'], FalconCrypto.publicKeySize),
      );
    } on ArgumentError {
      throw const FormatException();
    }
    // Match the original wallet export byte-for-byte, including sender, fees,
    // signing hash and raw RLP. Reject duplicate fields and appended metadata.
    if (transfer(tx, signature) != text.trim() ||
        !crypto.verify(tx.publicKey, tx.digest, signature)) {
      throw const FormatException('Invalid signed transfer');
    }
    return (tx: tx, signature: signature);
  }

  static String challenge() {
    final random = Random.secure();
    return _hex(
      Uint8List.fromList(List.generate(32, (_) => random.nextInt(256))),
    );
  }

  static Uint8List proofDigest(
    BigInt chainId,
    String sender,
    String challenge,
  ) {
    if (chainId <= BigInt.zero || chainId.bitLength > 64) {
      throw const FormatException();
    }
    _bytes(sender, 20);
    _bytes(challenge, 32);
    return keccak256(
      Uint8List.fromList(
        ascii.encode(
          'N42/Falcon-512/address-proof/v1\n$chainId\n$sender\n$challenge',
        ),
      ),
    );
  }

  static String proof(Uint8List key, Uint8List signature) => jsonEncode({
    'format': 'n42-falcon-address-proof-v1',
    'publicKey': _hex(key),
    'signature': _hex(signature),
  });

  // All three expectations come from the verifier, never from the proof.
  static bool verifyProof(
    String text,
    FalconCrypto crypto,
    BigInt chainId,
    String sender,
    String challenge,
  ) {
    final data = _parse(text);
    final key = _bytes(data['publicKey'], FalconCrypto.publicKeySize);
    final sig = _bytes(data['signature'], FalconCrypto.maxSignatureSize);
    return proof(key, sig) == text.trim() &&
        address(key) == sender &&
        crypto.verify(key, proofDigest(chainId, sender, challenge), sig);
  }
}
