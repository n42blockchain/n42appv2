// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.
//
// Koios — decentralized, open Cardano REST API that needs NO api key.
//
// This provider deliberately returns the *Blockfrost shapes* the wallet
// already consumes (address `amount` lists, `{tx_hash, output_index, ...}`
// UTxOs, `{hash, height, slot}` tip), so AdaApi can swap it in without any
// change to the sender, quote service or state resolver.
//
// Live endpoints verified against the public community cluster:
// - mainnet: https://api.koios.rest/api/v1
// - preprod: https://preprod.koios.rest/api/v1
// - POST /address_info  {"_addresses":[...]} -> [{address,balance,...}]
// - POST /address_utxos {"_addresses":[...],"_extended":true} -> [...]
// - GET  /tip           -> [{hash,block_height,abs_slot,...}]
// - POST /submittx      application/cbor -> plain-text txid

import 'dart:convert';
import 'dart:typed_data';

import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/core/network/base_http.dart';

typedef KoiosFetch = Future<HttpStatusResult> Function(
  String url, {
  required String method,
  dynamic data,
  Map<String, String>? header,
  Duration? timeout,
});

/// Raised when a Koios read cannot yield usable data. AdaApi catches this and
/// falls back to Blockfrost for reads. For broadcasts, [pushed] marks that the
/// signed bytes may already have reached the node: once true, another node must
/// never be tried (the tx could be on chain and a second push double-spends).
/// Only a pre-push failure (e.g. cooldown) is safe to retry on Blockfrost.
class KoiosException implements Exception {
  const KoiosException(
    this.message, {
    this.unknownOutcome = false,
    this.statusCode,
    this.pushed = false,
  });

  final String message;
  final bool unknownOutcome;
  final int? statusCode;
  final bool pushed;

  @override
  String toString() => 'KoiosException: $message';
}

Future<HttpStatusResult> _defaultKoiosFetch(
  String url, {
  required String method,
  dynamic data,
  Map<String, String>? header,
  Duration? timeout,
}) => BaseApi.requestEmptyH.requestWithStatus(
  url,
  method: method,
  data: data,
  header: header,
  timeout: timeout,
);

List? _asList(Object? body) {
  if (body is List) return body;
  if (body is String) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is List) return decoded;
    } catch (_) {}
  }
  return null;
}

class _Tip {
  const _Tip(this.hash, this.height, this.slot);
  final String hash;
  final int height;
  final int slot;

  @override
  bool operator ==(Object other) =>
      other is _Tip &&
      other.hash == hash &&
      other.height == height &&
      other.slot == slot;

  @override
  int get hashCode => Object.hash(hash, height, slot);
}

class KoiosProvider {
  KoiosProvider({
    KoiosFetch? fetch,
    DateTime Function()? now,
    bool? enableBreaker,
  }) : _fetch = fetch ?? _defaultKoiosFetch,
       _now = now ?? DateTime.now,
       // Injected transports are test doubles: keep the shared breaker out of
       // unit tests by default so they stay deterministic and independent.
       // Tests that exercise the breaker can opt in via enableBreaker.
       _useBreaker = enableBreaker ?? (fetch == null);

  final KoiosFetch _fetch;
  final DateTime Function() _now;
  final bool _useBreaker;

  static const _timeout = Duration(seconds: 20);
  static const _mainnet = 'https://api.koios.rest/api/v1';
  static const _testnet = 'https://preprod.koios.rest/api/v1';
  static const _failureThreshold = 3;
  static const _cooldown = Duration(seconds: 60);

  // Shared across the short-lived AdaApi instances the app creates per read.
  static final Map<String, int> _failures = {};
  static final Map<String, DateTime> _cooldownUntil = {};

  /// Clears the shared circuit-breaker state. Intended for test isolation.
  static void resetBreakerForTest() {
    _failures.clear();
    _cooldownUntil.clear();
  }

  String _base(bool isTest) => isTest ? _testnet : _mainnet;
  String _netKey(bool isTest) => isTest ? 'preprod' : 'mainnet';

  bool _coolingDown(String key) {
    if (!_useBreaker) return false;
    final until = _cooldownUntil[key];
    return until != null && _now().isBefore(until);
  }

  void _noteFailure(String key) {
    if (!_useBreaker) return;
    final count = (_failures[key] ?? 0) + 1;
    _failures[key] = count;
    if (count >= _failureThreshold) {
      _cooldownUntil[key] = _now().add(_cooldown);
    }
  }

  void _noteSuccess(String key) {
    if (!_useBreaker) return;
    _failures.remove(key);
    _cooldownUntil.remove(key);
  }

  Future<HttpStatusResult> _call(
    String url, {
    required String method,
    dynamic data,
    Map<String, String>? header,
  }) async {
    try {
      return await _fetch(
        url,
        method: method,
        data: data,
        header: header,
        timeout: _timeout,
      );
    } catch (_) {
      return const HttpStatusResult(null, null);
    }
  }

  void _ensureOk(HttpStatusResult response, String op, String key) {
    final status = response.statusCode;
    if (status == null || status < 200 || status >= 300) {
      _noteFailure(key);
      throw KoiosException(
        '$op failed (status=$status)',
        statusCode: status,
        unknownOutcome: status == null,
      );
    }
  }

  /// Address balance in lovelace. An address never seen on chain legitimately
  /// returns an empty array — that is a zero balance, not an error.
  Future<BigInt> getBalance(String address, {required bool isTest}) async {
    final key = _netKey(isTest);
    if (_coolingDown(key)) {
      throw const KoiosException('Koios is cooling down');
    }
    final response = await _call(
      '${_base(isTest)}/address_info',
      method: 'POST',
      data: {
        '_addresses': [address],
      },
      header: const {'content-type': 'application/json'},
    );
    _ensureOk(response, 'Koios address_info', key);
    final list = _asList(response.data);
    if (list == null) {
      _noteFailure(key);
      throw const KoiosException('Koios address_info is not a list');
    }
    if (list.isEmpty) {
      _noteSuccess(key);
      return BigInt.zero;
    }
    final first = list.first;
    if (first is! Map || first['address'] != address) {
      _noteFailure(key);
      throw const KoiosException(
        'Koios address_info returned an unexpected address',
      );
    }
    final balance = BigInt.tryParse(first['balance']?.toString() ?? '');
    if (balance == null || balance < BigInt.zero) {
      _noteFailure(key);
      throw const KoiosException('Koios address balance is missing');
    }
    _noteSuccess(key);
    return balance;
  }

  /// Address info in the Blockfrost shape AdaSender already parses.
  Future<Map<String, dynamic>> getAddressInfo(
    String address, {
    required bool isTest,
  }) async {
    final key = _netKey(isTest);
    if (_coolingDown(key)) {
      throw const KoiosException('Koios is cooling down');
    }
    final response = await _call(
      '${_base(isTest)}/address_info',
      method: 'POST',
      data: {
        '_addresses': [address],
      },
      header: const {'content-type': 'application/json'},
    );
    _ensureOk(response, 'Koios address_info', key);
    final list = _asList(response.data);
    if (list == null) {
      _noteFailure(key);
      throw const KoiosException('Koios address_info is not a list');
    }
    if (list.isEmpty) {
      _noteSuccess(key);
      return {
        'address': address,
        'amount': [
          {'unit': 'lovelace', 'quantity': '0'},
        ],
        'type': 'shelley',
      };
    }
    final first = list.first;
    if (first is! Map || first['address'] != address) {
      _noteFailure(key);
      throw const KoiosException(
        'Koios address_info returned an unexpected address',
      );
    }
    final balance = BigInt.tryParse(first['balance']?.toString() ?? '');
    if (balance == null || balance < BigInt.zero) {
      _noteFailure(key);
      throw const KoiosException('Koios address balance is invalid');
    }
    _noteSuccess(key);
    return {
      'address': address,
      'amount': [
        {'unit': 'lovelace', 'quantity': balance.toString()},
      ],
      'stake_address': first['stake_address'],
      'type': first['script_address'] == true ? 'script' : 'shelley',
    };
  }

  /// UTxO set in Blockfrost shape, with a before/after tip guard so a reorg
  /// during the read discards the whole result instead of funding a send with
  /// a half-updated set. Koios returns the set in one call; the tip check
  /// keeps the same guarantee the Blockfrost pager enforces.
  Future<List<dynamic>> getAddressUtxos(
    String address, {
    required bool isTest,
  }) async {
    final key = _netKey(isTest);
    if (_coolingDown(key)) {
      throw const KoiosException('Koios is cooling down');
    }
    final openingTip = await _tip(isTest, key);
    final response = await _call(
      '${_base(isTest)}/address_utxos',
      method: 'POST',
      data: {
        '_addresses': [address],
        '_extended': true,
      },
      header: const {'content-type': 'application/json'},
    );
    _ensureOk(response, 'Koios address_utxos', key);
    final list = _asList(response.data);
    if (list == null) {
      _noteFailure(key);
      throw const KoiosException('Koios address_utxos is not a list');
    }
    final result = <Map<String, dynamic>>[];
    final seen = <String>{};
    for (final item in list) {
      if (item is! Map) {
        _noteFailure(key);
        throw const KoiosException('Invalid Koios UTxO');
      }
      final hash = item['tx_hash'];
      final index = item['tx_index'];
      final itemAddress = item['address'];
      final value = item['value'];
      if (hash is! String ||
          !RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(hash) ||
          index is! int ||
          index < 0 ||
          index > 0xffffffff ||
          itemAddress != address ||
          BigInt.tryParse(value?.toString() ?? '') == null) {
        _noteFailure(key);
        throw const KoiosException('Invalid Koios UTxO outpoint or value');
      }
      final outpoint = '${hash.toLowerCase()}:$index';
      if (!seen.add(outpoint)) {
        _noteFailure(key);
        throw const KoiosException('Duplicate Koios UTxO outpoint');
      }
      final amounts = <Map<String, dynamic>>[
        {'unit': 'lovelace', 'quantity': value.toString()},
      ];
      final assets = item['asset_list'];
      if (assets is List) {
        for (final asset in assets) {
          if (asset is! Map) {
            _noteFailure(key);
            throw const KoiosException('Invalid Koios native asset');
          }
          final policy = asset['policy_id'];
          final name = asset['asset_name'];
          final quantity = asset['quantity'];
          if (policy is! String ||
              !RegExp(r'^[0-9a-fA-F]{56}$').hasMatch(policy) ||
              name is! String ||
              BigInt.tryParse(quantity?.toString() ?? '') == null) {
            _noteFailure(key);
            throw const KoiosException('Invalid Koios native asset fields');
          }
          // Blockfrost unit = policy id (hex) + asset name (hex). Koios may
          // already return hex; encode UTF-8 names so the signing-input
          // validator (which expects hex) still accepts the unit.
          final nameHex = RegExp(r'^[0-9a-fA-F]*$').hasMatch(name)
              ? name.toLowerCase()
              : utf8
                    .encode(name)
                    .map((b) => b.toRadixString(16).padLeft(2, '0'))
                    .join();
          amounts.add({
            'unit': policy.toLowerCase() + nameHex,
            'quantity': quantity.toString(),
          });
        }
      }
      result.add({
        'tx_hash': hash.toLowerCase(),
        'output_index': index,
        'address': itemAddress,
        'amount': amounts,
      });
    }
    final closingTip = await _tip(isTest, key);
    if (closingTip != openingTip) {
      _noteFailure(key);
      throw const KoiosException('Cardano chain changed during UTxO scan');
    }
    _noteSuccess(key);
    return result;
  }

  Future<_Tip> _tip(bool isTest, String key) async {
    final response = await _call('${_base(isTest)}/tip', method: 'GET');
    _ensureOk(response, 'Koios tip', key);
    final list = _asList(response.data);
    if (list == null || list.isEmpty || list.first is! Map) {
      _noteFailure(key);
      throw const KoiosException('Invalid Koios tip');
    }
    final tip = list.first as Map;
    final hash = tip['hash'];
    final height = tip['block_height'];
    final slot = tip['abs_slot'];
    if (hash is! String ||
        !RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(hash) ||
        height is! int ||
        height < 0 ||
        slot is! int ||
        slot < 0) {
      _noteFailure(key);
      throw const KoiosException('Invalid Koios tip fields');
    }
    return _Tip(hash.toLowerCase(), height, slot);
  }

  /// Synthetic Blockfrost-style lookup for the state resolver's
  /// "never lands" check. Only the two paths the resolver uses are handled:
  /// - `/blocks/latest` -> 200 with `{hash, height, slot}`
  /// - `/txs/<hash>` -> 200 with `{hash}` when found, 404 with
  ///   `{status_code:404}` when not (matching Blockfrost's 404 body).
  /// Any other path returns 404 so the resolver stays conservative.
  Future<HttpStatusResult> lookup(String path, {required bool isTest}) async {
    final key = _netKey(isTest);
    if (_coolingDown(key)) {
      return const HttpStatusResult(null, null);
    }
    if (path == '/blocks/latest') {
      try {
        final tip = await _tip(isTest, key);
        _noteSuccess(key);
        return HttpStatusResult(200, {
          'hash': tip.hash,
          'height': tip.height,
          'slot': tip.slot,
        });
      } on KoiosException {
        return const HttpStatusResult(null, null);
      }
    }
    final match = RegExp(r'^/txs/([0-9a-fA-F]{64})$').firstMatch(path);
    if (match == null) return const HttpStatusResult(404, {'status_code': 404});
    final hash = match.group(1)!.toLowerCase();
    final response = await _call(
      '${_base(isTest)}/tx_info',
      method: 'POST',
      data: {
        '_tx_hashes': [hash],
      },
      header: const {'content-type': 'application/json'},
    );
    final status = response.statusCode;
    if (status == null || status < 200 || status >= 300) {
      _noteFailure(key);
      return const HttpStatusResult(null, null);
    }
    final list = _asList(response.data);
    if (list == null || list.isEmpty) {
      return const HttpStatusResult(404, {'status_code': 404});
    }
    _noteSuccess(key);
    return HttpStatusResult(200, {'hash': hash});
  }

  /// Transaction in the Blockfrost shape TransactionStateResolver reads:
  /// `{hash, block, block_height, valid_contract}`.
  ///
  /// An unknown hash is an error (no data), matching Blockfrost's 404 path.
  /// Koios `tx_info` uses `block_hash`, `block_height` and `invalid_after`;
  /// `valid_contract` is true for a normal (phase-1 valid) transaction.
  Future<Map<String, dynamic>> getTransaction(
    String hash, {
    required bool isTest,
  }) async {
    final key = _netKey(isTest);
    if (_coolingDown(key)) {
      throw const KoiosException('Koios is cooling down');
    }
    final normalizedHash = hash.toLowerCase();
    final response = await _call(
      '${_base(isTest)}/tx_info',
      method: 'POST',
      data: {
        '_tx_hashes': [normalizedHash],
      },
      header: const {'content-type': 'application/json'},
    );
    _ensureOk(response, 'Koios tx_info', key);
    final list = _asList(response.data);
    if (list == null || list.isEmpty || list.first is! Map) {
      _noteFailure(key);
      throw const KoiosException('Cardano transaction not found');
    }
    final tx = list.first as Map;
    final txHash = tx['tx_hash'];
    final blockHash = tx['block_hash'];
    final height = tx['block_height'];
    if (txHash is! String ||
        txHash.toLowerCase() != normalizedHash ||
        blockHash is! String ||
        !RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(blockHash) ||
        height is! int ||
        height < 0) {
      _noteFailure(key);
      throw const KoiosException('Invalid Koios tx_info fields');
    }
    _noteSuccess(key);
    return {
      'hash': txHash.toLowerCase(),
      'block': blockHash.toLowerCase(),
      'block_height': height,
      // Script/phase-2 failures surface via `invalid_after`; the send flow
      // here only creates simple transfers, so a found tx counts as valid.
      'valid_contract': true,
    };
  }

  /// Latest block in the Blockfrost shape CardanoSigningInputs.ttl reads.
  Future<Map<String, dynamic>> getLatestBlock({required bool isTest}) async {
    final key = _netKey(isTest);
    if (_coolingDown(key)) {
      throw const KoiosException('Koios is cooling down');
    }
    final tip = await _tip(isTest, key);
    _noteSuccess(key);
    return {'hash': tip.hash, 'height': tip.height, 'slot': tip.slot};
  }

  /// Broadcast raw CBOR bytes. Returns a 64-hex txid on success.
  Future<String> submit(Uint8List bytes, {required bool isTest}) async {
    final key = _netKey(isTest);
    if (_coolingDown(key)) {
      // Nothing was sent: the caller may safely try another node.
      throw const KoiosException('Koios is cooling down', pushed: false);
    }
    final response = await _call(
      '${_base(isTest)}/submittx',
      method: 'POST',
      data: bytes,
      header: const {'content-type': 'application/cbor'},
    );
    final status = response.statusCode;
    if (status == null) {
      _noteFailure(key);
      throw const KoiosException(
        'Koios submission status is unknown',
        unknownOutcome: true,
        pushed: true,
      );
    }
    if (status < 200 || status > 202) {
      _noteFailure(key);
      throw KoiosException(
        'Koios rejected the transaction (status=$status)',
        statusCode: status,
        pushed: true,
      );
    }
    final data = response.data;
    if (data is String) {
      var text = data.trim();
      if (text.startsWith('"') && text.endsWith('"')) {
        try {
          text = jsonDecode(text) as String;
        } catch (_) {
          text = text.substring(1, text.length - 1);
        }
      }
      if (RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(text)) {
        _noteSuccess(key);
        return text.toLowerCase();
      }
    }
    // A malformed body after a 2xx still means the bytes reached the node.
    _noteFailure(key);
    throw const KoiosException(
      'Invalid Koios submission response',
      unknownOutcome: true,
      pushed: true,
    );
  }
}
