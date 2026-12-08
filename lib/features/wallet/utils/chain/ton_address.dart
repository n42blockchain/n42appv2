// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:convert';
import 'dart:typed_data';

/// A TON std address (workchain + 32-byte account ID).
///
/// TON shows the same account in two encodings: raw `0:<64 hex>` (what
/// toncenter v3 returns) and user-friendly base64 (`EQ…` bounceable,
/// `UQ…` non-bounceable, `kQ…`/`0Q…` on testnet), which carries a CRC16.
/// Comparing addresses therefore has to go through [TonAddress].
class TonAddress {
  const TonAddress(this.workchain, this.hash, {this.testnetOnly = false});

  final int workchain;
  final Uint8List hash;
  final bool testnetOnly;

  /// Parses raw or user-friendly form; null when malformed or the
  /// checksum does not match.
  static TonAddress? tryParse(String input) {
    final s = input.trim();
    final raw = RegExp(r'^(-?\d+):([0-9a-fA-F]{64})$').firstMatch(s);
    if (raw != null) {
      final wc = int.tryParse(raw.group(1)!);
      if (wc == null || wc < -128 || wc > 127) return null;
      final h = raw.group(2)!;
      return TonAddress(
        wc,
        Uint8List.fromList([
          for (var i = 0; i < 64; i += 2)
            int.parse(h.substring(i, i + 2), radix: 16),
        ]),
      );
    }
    if (s.length != 48) return null;
    final Uint8List bytes;
    try {
      bytes = base64.decode(s.replaceAll('-', '+').replaceAll('_', '/'));
    } on FormatException {
      return null;
    }
    if (bytes.length != 36) return null;
    final tag = bytes[0] & 0x7f; // 0x80 = testnet flag
    if (tag != 0x11 && tag != 0x51) return null;
    final crc = _crc16(bytes.sublist(0, 34));
    if (bytes[34] != crc >> 8 || bytes[35] != crc & 0xff) return null;
    final wc = bytes[1] >= 128 ? bytes[1] - 256 : bytes[1];
    return TonAddress(
      wc,
      Uint8List.fromList(bytes.sublist(2, 34)),
      testnetOnly: bytes[0] & 0x80 != 0,
    );
  }

  /// `0:<64 lowercase hex>`.
  String get raw =>
      '$workchain:${hash.map((b) => b.toRadixString(16).padLeft(2, '0')).join()}';

  /// URL-safe user-friendly form (`EQ…`/`UQ…`, testnet `kQ…`/`0Q…`).
  String friendly({bool bounceable = true, bool testnet = false}) {
    final b = Uint8List(36);
    b[0] = (bounceable ? 0x11 : 0x51) | (testnet ? 0x80 : 0);
    b[1] = workchain & 0xff;
    b.setRange(2, 34, hash);
    final crc = _crc16(b.sublist(0, 34));
    b[34] = crc >> 8;
    b[35] = crc & 0xff;
    return base64.encode(b).replaceAll('+', '-').replaceAll('/', '_');
  }

  bool sameAccount(TonAddress other) => raw == other.raw;

  /// True when [a] and [b] name the same account in any encoding.
  static bool same(String a, String b) {
    final x = tryParse(a), y = tryParse(b);
    return x != null && y != null && x.sameAccount(y);
  }

  static bool canSendTo(String from, String to, {required bool isTest}) {
    final recipient = tryParse(to);
    return recipient != null &&
        (isTest || !recipient.testnetOnly) &&
        tryParse(from)?.sameAccount(recipient) != true;
  }

  // CRC-16/XMODEM, as used by TON user-friendly addresses.
  static int _crc16(List<int> data) {
    var crc = 0;
    for (final byte in data) {
      crc ^= byte << 8;
      for (var i = 0; i < 8; i++) {
        crc = (crc & 0x8000) != 0 ? ((crc << 1) ^ 0x1021) : (crc << 1);
        crc &= 0xffff;
      }
    }
    return crc;
  }
}
