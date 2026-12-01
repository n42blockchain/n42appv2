// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:decimal/decimal.dart';

/// Satoshi value of a UTXO as returned by the UTXO APIs: the testnet API
/// reports integer satoshis, the mainnet API a BTC decimal string.
int utxoSats(Map<String, dynamic> utxo, {required bool isTest}) {
  final raw = utxo['value'];
  if (raw is int) return raw;
  final parsed = Decimal.tryParse('$raw');
  if (parsed == null) return 0;
  if (isTest) return parsed.toBigInt().toInt();
  return (parsed * Decimal.fromInt(100000000)).toBigInt().toInt();
}

/// Orders UTXOs largest first for coin selection.
///
/// Inscriptions and runes usually sit in small "postage" outputs (330, 546
/// or 10,000 sats). Spending large outputs first keeps ordinary payments
/// away from them unless the balance really requires it, and also needs
/// fewer inputs (lower fee). It is not a substitute for an indexer check:
/// a sweep still spends every UTXO.
List<Map<String, dynamic>> utxosLargestFirst(
  Iterable<dynamic> utxos, {
  required bool isTest,
}) {
  final list = [for (final u in utxos) (u as Map).cast<String, dynamic>()];
  list.sort(
    (a, b) =>
        utxoSats(b, isTest: isTest).compareTo(utxoSats(a, isTest: isTest)),
  );
  return list;
}
