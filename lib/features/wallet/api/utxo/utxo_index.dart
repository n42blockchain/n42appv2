// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:convert';

import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/core/network/base_http.dart';

import 'providers/bch_provider.dart';
import 'providers/dash_insight_provider.dart';
import 'providers/doge_provider.dart';
import 'providers/esplora_provider.dart';

/// HTTP primitive used by UTXO providers. Defaults to the app's shared HTTP
/// client; tests inject a fake so parsing can be verified without network.
typedef UtxoHttpFetch = Future<HttpStatusResult> Function(
  String url, {
  required String method,
  dynamic data,
  Map<String, String>? header,
  Duration? timeout,
});

/// Thrown by a provider when a request cannot yield usable data.
class UtxoProviderException implements Exception {
  const UtxoProviderException(
    this.message, {
    this.statusCode,
    this.unknownOutcome = false,
  });

  factory UtxoProviderException.fromHttp(
    String operation,
    HttpStatusResult result, {
    bool broadcast = false,
  }) {
    final status = result.statusCode;
    if (broadcast && (status == null || status == 408 || status >= 500)) {
      return UtxoProviderException(
        '$operation outcome is unknown (status=$status)',
        statusCode: status,
        unknownOutcome: true,
      );
    }
    return UtxoProviderException(
      '$operation failed (status=$status)',
      statusCode: status,
    );
  }

  final String message;
  final int? statusCode;

  /// A broadcast whose result is unknown (timeout / connection dropped) must
  /// never be retried against another provider — the tx may already be on
  /// chain, and a second push can double-spend the same UTXO set.
  final bool unknownOutcome;

  @override
  String toString() => 'UtxoProviderException: $message';
}

/// Contract every UTXO index provider implements.
///
/// All returned data must use the *mainnet vipapi* shape so that the send
/// pages and the native signer need no changes:
/// - balance: satoshi [BigInt]
/// - UTXO: `{txid, output_no, value(<coin decimal string>), hex}`
/// - tx list: list of `{txid, ...}`
/// - broadcast: txid [String]
abstract class UtxoIndexProvider {
  const UtxoIndexProvider();

  String get id;
  Set<String> get supportedCoins;

  Future<BigInt> getBalance(String coinType, String address);

  Future<List<Map<String, dynamic>>> getUtxos(
    String coinType,
    String address, {
    required int page,
    required int pageSize,
  });

  Future<List<dynamic>> getTxList(
    String coinType,
    String address, {
    required int page,
    required int pageSize,
  });

  Future<String> broadcast(String coinType, String rawHex);
}

Future<HttpStatusResult> _defaultFetch(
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

UtxoHttpFetch get defaultUtxoFetch => _defaultFetch;

/// Normalizes a response body that may be an already-decoded List/Map or a
/// raw JSON string (Dio's decode behaviour varies by content-type).
Object? decodeBody(Object? body) {
  if (body is! String) return body;
  try {
    return jsonDecode(body);
  } catch (_) {
    return null;
  }
}

/// A successful HTTP response must acknowledge the signed transaction with a
/// transaction ID. An unreadable reply may follow a successful submission.
String requireUtxoBroadcastTxId(String coin, Object? result) {
  final id = result is String ? result.trim() : '';
  if (RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(id)) return id.toLowerCase();
  throw UtxoProviderException(
    '$coin broadcast outcome is unknown: missing transaction ID',
    unknownOutcome: true,
  );
}

/// A list-valued response body, decoded from a JSON string when needed.
List? asList(Object? body) {
  final decoded = decodeBody(body);
  return decoded is List ? decoded : null;
}

class _CacheEntry {
  const _CacheEntry(this.value, this.at);
  final dynamic value;
  final DateTime at;
}

/// Picks providers per coin, skips the ones in cooldown, caches read results
/// and keeps writes (broadcast) free of automatic retries.
class UtxoProviderRegistry {
  UtxoProviderRegistry({
    List<UtxoIndexProvider>? providers,
    DateTime Function()? now,
    UtxoHttpFetch? fetch,
    this._enabled = true,
  }) : _providers =
           providers ??
           [
             DashInsightProvider(fetch: fetch ?? defaultUtxoFetch),
             EsploraProvider(
               baseUrl: EsploraProvider.bitcoinMainnetBaseUrl,
               supportedCoins: const {'BTC'},
               fetch: fetch ?? defaultUtxoFetch,
             ),
             EsploraProvider(
               baseUrl: 'https://litecoinspace.org/api',
               supportedCoins: const {'LTC'},
               fetch: fetch ?? defaultUtxoFetch,
             ),
             DogeProvider(fetch: fetch ?? defaultUtxoFetch),
             BchProvider(fetch: fetch ?? defaultUtxoFetch),
           ],
       _now = now ?? DateTime.now;

  final List<UtxoIndexProvider> _providers;
  final DateTime Function() _now;
  final bool _enabled;

  final Map<String, _CacheEntry> _cache = {};
  final Map<String, int> _failures = {};
  final Map<String, DateTime> _cooldownUntil = {};

  static const _cacheTtl = Duration(seconds: 20);
  static const _failureThreshold = 3;
  static const _cooldown = Duration(seconds: 60);

  bool supports(String coinType) =>
      _enabled && _providers.any((p) => p.supportedCoins.contains(coinType));

  bool _coolingDown(String id, DateTime now) {
    final until = _cooldownUntil[id];
    return until != null && now.isBefore(until);
  }

  void _noteFailure(String id, DateTime now) {
    final count = (_failures[id] ?? 0) + 1;
    _failures[id] = count;
    if (count >= _failureThreshold) {
      _cooldownUntil[id] = now.add(_cooldown);
    }
  }

  Future<T> _call<T>(
    String coinType,
    Future<T> Function(UtxoIndexProvider provider) action,
  ) async {
    final candidates = _providers
        .where((p) => p.supportedCoins.contains(coinType))
        .toList();
    if (candidates.isEmpty) {
      throw UtxoProviderException('No UTXO provider for $coinType');
    }

    UtxoProviderException? last;
    final now = _now();
    for (final provider in candidates) {
      if (_coolingDown(provider.id, now)) continue;
      try {
        final value = await action(provider);
        _failures.remove(provider.id);
        _cooldownUntil.remove(provider.id);
        return value;
      } on UtxoProviderException catch (e) {
        last = e;
        _noteFailure(provider.id, _now());
        // Unknown broadcast outcome: stop. Never push the same raw tx again.
        if (e.unknownOutcome) rethrow;
      }
    }
    throw last ?? UtxoProviderException('All UTXO providers unavailable');
  }

  Future<T> _read<T>(
    String op,
    String coinType,
    String address,
    String suffix,
    Future<T> Function(UtxoIndexProvider provider) action,
  ) async {
    final key = '$op|$coinType|$address|$suffix';
    final cached = _cache[key];
    if (cached != null && _now().difference(cached.at) < _cacheTtl) {
      return cached.value as T;
    }
    final value = await _call(coinType, action);
    _cache[key] = _CacheEntry(value, _now());
    return value;
  }

  Future<BigInt> getBalance(String coinType, String address) => _read(
    'balance',
    coinType,
    address,
    '',
    (p) => p.getBalance(coinType, address),
  );

  Future<List<Map<String, dynamic>>> getUtxos(
    String coinType,
    String address, {
    required int page,
    required int pageSize,
  }) => _read(
    'utxo',
    coinType,
    address,
    '$page|$pageSize',
    (p) => p.getUtxos(coinType, address, page: page, pageSize: pageSize),
  );

  Future<List<dynamic>> getTxList(
    String coinType,
    String address, {
    required int page,
    required int pageSize,
  }) => _read(
    'txlist',
    coinType,
    address,
    '$page|$pageSize',
    (p) => p.getTxList(coinType, address, page: page, pageSize: pageSize),
  );

  /// No cache, no retry. Failures are surfaced to the caller with enough
  /// detail to decide whether a manual chain check is required.
  Future<String> broadcast(String coinType, String rawHex) =>
      _call(coinType, (p) => p.broadcast(coinType, rawHex));
}
