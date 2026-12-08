// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:convert';
import 'dart:typed_data';

import 'package:fast_base58/fast_base58.dart';
import 'package:n42_wallet/features/wallet/api/substrate/substrate_index.dart';
import 'package:pointycastle/digests/blake2b.dart';

/// Reads the native balance directly from a relay-chain RPC via
/// `state_getStorage(System.Account)`. No indexer and no API key involved —
/// this is the same primitive every Substrate wallet ultimately relies on.
///
/// The storage key is:
///   twox128("System") ++ twox128("Account") ++ blake2_128(pubkey) ++ pubkey
/// and the `AccountInfo` SCALE layout begins with four u32 counters followed
/// by the `AccountData` free/reserved/frozen u128 values.
class RpcStorageProvider implements SubstrateBalanceProvider {
  RpcStorageProvider({SubstrateHttpFetch? fetch})
    : _fetch = fetch ?? defaultSubstrateFetch;

  final SubstrateHttpFetch _fetch;

  static const _timeout = Duration(seconds: 15);
  static const rpcUrls = {
    'KSM': 'https://kusama-rpc.polkadot.io/',
    'DOT': 'https://rpc.polkadot.io/',
  };

  @override
  String get id => 'substrate-rpc';

  @override
  Set<String> get supportedCoins => const {'KSM', 'DOT'};

  @override
  Future<BigInt> getBalance(String coinType, String address) async {
    final url = rpcUrls[coinType.toUpperCase()];
    if (url == null) {
      throw SubstrateProviderException('No RPC host for $coinType');
    }
    final pubkey = ss58PublicKey(address);
    final key = accountStorageKey(pubkey);
    final result = await _fetch(
      url,
      method: 'POST',
      data: {
        'jsonrpc': '2.0',
        'method': 'state_getStorage',
        'params': [key],
        'id': 1,
      },
      header: {'content-type': 'application/json'},
      timeout: _timeout,
    );
    if (result.statusCode != 200) {
      throw SubstrateProviderException(
        'RPC state_getStorage failed (status=${result.statusCode})',
        statusCode: result.statusCode,
      );
    }
    final body = result.jsonObject;
    if (body == null) {
      throw const SubstrateProviderException('RPC response is not an object');
    }
    final error = body['error'];
    if (error != null) {
      throw SubstrateProviderException('RPC error: $error');
    }
    if (!body.containsKey('result')) {
      throw const SubstrateProviderException('RPC response is missing result');
    }
    final value = body['result'];
    // No storage entry means the account was never seen on chain.
    if (value == null) return BigInt.zero;
    if (value is! String) {
      throw const SubstrateProviderException('RPC result is not a hex string');
    }
    return decodeFreeBalance(value);
  }

  /// Extracts the 32-byte public key from an SS58 address.
  static List<int> ss58PublicKey(String address) {
    final List<int> raw;
    try {
      raw = Base58Decode(address.trim());
    } catch (_) {
      throw const SubstrateProviderException('Invalid base58 SS58 address');
    }
    // Standard KSM/DOT addresses are 35 bytes: prefix + 32-byte pubkey + 2-byte
    // checksum. Reject anything else rather than deriving a wrong storage key.
    if (raw.length != 35) {
      throw SubstrateProviderException(
        'Unsupported SS58 address length: ${raw.length}',
      );
    }
    final pubkey = raw.sublist(1, 33);
    final checksum = Blake2bDigest(digestSize: 64)
        .process(
          Uint8List.fromList([
            ...utf8.encode('SS58PRE'),
            ...raw.sublist(0, 33),
          ]),
        )
        .sublist(0, 2);
    if (checksum[0] != raw[33] || checksum[1] != raw[34]) {
      throw const SubstrateProviderException('SS58 checksum mismatch');
    }
    return pubkey;
  }

  static String accountStorageKey(List<int> pubkey) {
    if (pubkey.length != 32) {
      throw const SubstrateProviderException(
        'Substrate public key must be 32 bytes',
      );
    }
    final key = <int>[
      ..._twox128(utf8.encode('System')),
      ..._twox128(utf8.encode('Account')),
      ...Blake2bDigest(digestSize: 16).process(Uint8List.fromList(pubkey)),
      ...pubkey,
    ];
    return '0x${_hex(key)}';
  }

  /// `AccountInfo` = 4 u32 counters + AccountData. `free` is the first u128.
  static BigInt decodeFreeBalance(String hex) {
    final clean = hex.startsWith('0x') ? hex.substring(2) : hex;
    if (clean.length < 64 ||
        !RegExp(r'^(?:[0-9a-fA-F]{2})+$').hasMatch(clean)) {
      throw const SubstrateProviderException('Malformed AccountInfo hex');
    }
    final bytes = _bytesFromHex(clean);
    // bytes 16..32 = free, little-endian u128.
    var value = BigInt.zero;
    for (var i = 16 + 15; i >= 16; i--) {
      value = (value << 8) | BigInt.from(bytes[i]);
    }
    return value;
  }

  static String _hex(List<int> bytes) =>
      bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

  static List<int> _bytesFromHex(String hex) => [
    for (var i = 0; i < hex.length; i += 2)
      int.parse(hex.substring(i, i + 2), radix: 16),
  ];

  static List<int> _twox128(List<int> input) => [
    ..._u64LeBytes(_xxHash64(input, 0)),
    ..._u64LeBytes(_xxHash64(input, 1)),
  ];

  static List<int> _u64LeBytes(BigInt value) => [
    for (var i = 0; i < 8; i++)
      ((value >> (8 * i)) & BigInt.from(0xFF)).toInt(),
  ];

  // xxHash64 implemented with BigInt so it is bit-identical on VM and web
  // (Dart ints are 64-bit on the VM but 53-bit in compiled JavaScript).
  static final BigInt _p1 = BigInt.parse('11400714785074694791');
  static final BigInt _p2 = BigInt.parse('14029467366897019727');
  static final BigInt _p3 = BigInt.parse('1609587929392839161');
  static final BigInt _p4 = BigInt.parse('9650029242287828579');
  static final BigInt _p5 = BigInt.parse('2870177450012600261');
  static final BigInt _bMask = BigInt.parse('18446744073709551615');

  static BigInt _and(BigInt x) => x & _bMask;

  static BigInt _rotl(BigInt x, int r) => _and((x << r) | (x >> (64 - r)));

  static BigInt _round(BigInt acc, BigInt input) =>
      _and(_rotl(_and(acc + _and(input * _p2)), 31) * _p1);

  static BigInt _mergeRound(BigInt acc, BigInt val) {
    final v = _round(BigInt.zero, val);
    return _and(_and(acc ^ v) * _p1 + _p4);
  }

  static BigInt _u32le(List<int> data, int i) =>
      BigInt.from(data[i]) |
      (BigInt.from(data[i + 1]) << 8) |
      (BigInt.from(data[i + 2]) << 16) |
      (BigInt.from(data[i + 3]) << 24);

  static BigInt _u64le(List<int> data, int i) =>
      _and(_u32le(data, i) | (_u32le(data, i + 4) << 32));

  static BigInt _xxHash64(List<int> data, int seed) {
    final n = data.length;
    var i = 0;
    BigInt h;
    if (n >= 32) {
      var v1 = _and(BigInt.from(seed) + _p1 + _p2);
      var v2 = _and(BigInt.from(seed) + _p2);
      var v3 = _and(BigInt.from(seed));
      var v4 = _and(BigInt.from(seed) - _p1);
      while (i <= n - 32) {
        v1 = _round(v1, _u64le(data, i));
        v2 = _round(v2, _u64le(data, i + 8));
        v3 = _round(v3, _u64le(data, i + 16));
        v4 = _round(v4, _u64le(data, i + 24));
        i += 32;
      }
      h = _and(_rotl(v1, 1) + _rotl(v2, 7) + _rotl(v3, 12) + _rotl(v4, 18));
      for (final v in [v1, v2, v3, v4]) {
        h = _mergeRound(h, v);
      }
    } else {
      h = _and(BigInt.from(seed) + _p5);
    }
    h = _and(h + BigInt.from(n));
    while (i <= n - 8) {
      h ^= _round(BigInt.zero, _u64le(data, i));
      h = _and(_and(_rotl(h, 27) * _p1) + _p4);
      i += 8;
    }
    if (i <= n - 4) {
      h ^= _and(_u32le(data, i) * _p1);
      h = _and(_and(_rotl(h, 23) * _p2) + _p3);
      i += 4;
    }
    while (i < n) {
      h ^= _and(BigInt.from(data[i]) * _p5);
      h = _and(_rotl(h, 11) * _p1);
      i++;
    }
    h ^= h >> 33;
    h = _and(h * _p2);
    h ^= h >> 29;
    h = _and(h * _p3);
    h ^= h >> 32;
    return h;
  }
}
