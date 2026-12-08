// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/core/network/base_http.dart';

import 'providers/parity_rest_provider.dart';
import 'providers/rpc_storage_provider.dart';

/// HTTP primitive used by Substrate providers. Defaults to the shared HTTP
/// client; tests inject a fake so parsing can be verified without network.
typedef SubstrateHttpFetch = Future<HttpStatusResult> Function(
  String url, {
  required String method,
  dynamic data,
  Map<String, String>? header,
  Duration? timeout,
});

/// Thrown by a provider when it cannot return a usable balance.
class SubstrateProviderException implements Exception {
  const SubstrateProviderException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => 'SubstrateProviderException: $message';
}

/// A provider that reads the native-token balance of a Substrate chain in
/// the chain's smallest unit (planck), without any API key.
abstract class SubstrateBalanceProvider {
  const SubstrateBalanceProvider();

  String get id;
  Set<String> get supportedCoins;

  Future<BigInt> getBalance(String coinType, String address);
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

SubstrateHttpFetch get defaultSubstrateFetch => _defaultFetch;

class _CacheEntry {
  const _CacheEntry(this.value, this.at);
  final BigInt value;
  final DateTime at;
}

/// Picks providers per coin, skips the ones in cooldown, and caches reads.
///
/// Mirrors `UtxoProviderRegistry`: a provider is only trusted after a clean
/// response; consecutive failures put it in a short cooldown so a flaky
/// source does not add latency to every balance refresh.
class SubstrateBalanceRegistry {
  SubstrateBalanceRegistry({
    List<SubstrateBalanceProvider>? providers,
    DateTime Function()? now,
    SubstrateHttpFetch? fetch,
    this._enabled = true,
  }) : _providers =
           providers ??
           [
             ParityRestProvider(fetch: fetch ?? defaultSubstrateFetch),
             RpcStorageProvider(fetch: fetch ?? defaultSubstrateFetch),
           ],
       _now = now ?? DateTime.now;

  final List<SubstrateBalanceProvider> _providers;
  final DateTime Function() _now;
  final bool _enabled;

  final Map<String, _CacheEntry> _cache = {};
  final Map<String, int> _failures = {};
  final Map<String, DateTime> _cooldownUntil = {};

  static const _cacheTtl = Duration(seconds: 20);
  static const _failureThreshold = 3;
  static const _cooldown = Duration(seconds: 60);

  bool supports(String coinType) =>
      _enabled &&
      _providers.any((p) => p.supportedCoins.contains(coinType.toUpperCase()));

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

  Future<BigInt> getBalance(String coinType, String address) async {
    final coin = coinType.toUpperCase();
    final key = 'balance|$coin|$address';
    final cached = _cache[key];
    if (cached != null && _now().difference(cached.at) < _cacheTtl) {
      return cached.value;
    }

    final candidates = _providers
        .where((p) => p.supportedCoins.contains(coin))
        .toList();
    if (candidates.isEmpty) {
      throw SubstrateProviderException('No Substrate provider for $coin');
    }

    SubstrateProviderException? last;
    final now = _now();
    for (final provider in candidates) {
      if (_coolingDown(provider.id, now)) continue;
      try {
        final value = await provider.getBalance(coin, address);
        _failures.remove(provider.id);
        _cooldownUntil.remove(provider.id);
        _cache[key] = _CacheEntry(value, _now());
        return value;
      } on SubstrateProviderException catch (e) {
        last = e;
        _noteFailure(provider.id, _now());
      }
    }
    throw last ?? SubstrateProviderException('All Substrate providers failed');
  }
}
