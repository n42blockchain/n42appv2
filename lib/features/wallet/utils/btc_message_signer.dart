// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:web3dart/web3dart.dart' as web3;

/// Address type a BIP-137 signature is made for; it selects the header byte
/// so verifiers know which address to derive from the recovered key.
enum BtcSigAddressKind { p2pkh, p2shP2wpkh, p2wpkh }

/// "Signed Message" signing (BIP-137), as produced by Bitcoin Core, Electrum,
/// Sparrow and Trezor. WalletCore's BitcoinMessageSigner only handles legacy
/// P2PKH addresses, while this wallet's default BTC address is native SegWit.
class BtcMessageSigner {
  BtcMessageSigner._();

  static const bitcoinPrefix = 'Bitcoin Signed Message:\n';
  static const litecoinPrefix = 'Litecoin Signed Message:\n';

  /// Address kind for [address] (BTC/LTC, mainnet or testnet), or null for
  /// types BIP-137 cannot express (e.g. Taproot, which needs BIP-322).
  static BtcSigAddressKind? kindOf(String address) {
    final a = address.toLowerCase();
    if (RegExp(r'^(bc1q|tb1q|ltc1q|tltc1q)').hasMatch(a)) {
      return BtcSigAddressKind.p2wpkh;
    }
    if (RegExp(r'^(bc1p|tb1p)').hasMatch(a)) return null;
    final first = address.isEmpty ? '' : address[0];
    if ('3M2'.contains(first) && first.isNotEmpty) {
      return BtcSigAddressKind.p2shP2wpkh;
    }
    if ('1Lmn'.contains(first) && first.isNotEmpty) {
      return BtcSigAddressKind.p2pkh;
    }
    return null;
  }

  /// Double SHA-256 of the prefixed, length-framed message.
  static Uint8List messageHash(
    String message, {
    String prefix = bitcoinPrefix,
  }) {
    final p = utf8.encode(prefix);
    final m = utf8.encode(message);
    final framed = BytesBuilder()
      ..add(_varInt(p.length))
      ..add(p)
      ..add(_varInt(m.length))
      ..add(m);
    final once = crypto.sha256.convert(framed.toBytes()).bytes;
    return Uint8List.fromList(crypto.sha256.convert(once).bytes);
  }

  /// Base64 compact signature: header byte, then r and s (32 bytes each).
  static String sign({
    required Uint8List privateKey,
    required String message,
    required BtcSigAddressKind kind,
    String prefix = bitcoinPrefix,
    bool compressed = true,
  }) {
    // Deterministic (RFC 6979), low-s, with recovery id in v (27 + recId).
    final sig = web3.sign(messageHash(message, prefix: prefix), privateKey);
    final recId = sig.v - 27;
    if (recId < 0 || recId > 3) {
      throw StateError('Unexpected recovery id ${sig.v}');
    }
    final int base = switch (kind) {
      BtcSigAddressKind.p2pkh => compressed ? 31 : 27,
      BtcSigAddressKind.p2shP2wpkh => 35,
      BtcSigAddressKind.p2wpkh => 39,
    };
    final out = Uint8List(65)
      ..[0] = base + recId
      ..setRange(1, 33, _uint256(sig.r))
      ..setRange(33, 65, _uint256(sig.s));
    return base64.encode(out);
  }

  static Uint8List _varInt(int n) {
    if (n < 0xfd) return Uint8List.fromList([n]);
    if (n <= 0xffff) return Uint8List.fromList([0xfd, n & 0xff, n >> 8]);
    return Uint8List.fromList([
      0xfe,
      n & 0xff,
      (n >> 8) & 0xff,
      (n >> 16) & 0xff,
      (n >> 24) & 0xff,
    ]);
  }

  static Uint8List _uint256(BigInt v) {
    final hex = v.toRadixString(16).padLeft(64, '0');
    return Uint8List.fromList(web3.hexToBytes(hex));
  }
}
