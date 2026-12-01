// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:convert';

/// Decodes an ERC-20 `symbol()` result: ABI `string`, or the legacy
/// `bytes32` form some early tokens (e.g. MKR) return.
String decodeAbiStringOrBytes32(Object? raw) {
  if (raw is! String || !raw.startsWith('0x')) {
    throw const FormatException('Invalid eth_call result');
  }
  final hex = raw.substring(2);
  List<int> bytes(String h) => [
    for (var i = 0; i + 1 < h.length; i += 2)
      int.parse(h.substring(i, i + 2), radix: 16),
  ];
  String clean(List<int> b) =>
      utf8.decode(b.where((c) => c != 0).toList(), allowMalformed: true).trim();
  if (hex.length == 64) return clean(bytes(hex));
  if (hex.length < 128) throw const FormatException('Short string result');
  final offset = int.parse(hex.substring(0, 64), radix: 16) * 2;
  final length = int.parse(hex.substring(offset, offset + 64), radix: 16) * 2;
  final start = offset + 64;
  if (length > 64 * 2 || start + length > hex.length) {
    throw const FormatException('Bad string length');
  }
  return clean(bytes(hex.substring(start, start + length)));
}
