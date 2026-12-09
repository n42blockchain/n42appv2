// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.
//
// NEAR JSON-RPC multi-endpoint provider.
//
// The single official endpoint (rpc.mainnet.near.org) is slow and occasionally
// unreachable from some regions. This provider fans a read out to several
// free, keyless public endpoints with a short-circuit circuit breaker, so a
// transfer screen does not fail just because one node is having a bad moment.
//
// Verified live (2026-12-08), all return the same account shape:
//   mainnet: https://rpc.mainnet.near.org
//            https://free.rpc.fastnear.com
//            https://near.drpc.org
//   testnet: https://rpc.testnet.near.org
//            https://near-testnet.drpc.org
//
// A JSON-RPC `error` is a *business* answer (it is returned verbatim so callers
// can tell UNKNOWN_ACCOUNT / an unactivated implicit account from a dead node).
// Only transport failures and HTTP errors advance to the next endpoint.

import 'dart:convert';

import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/core/network/base_http.dart';

typedef NearFetch = Future<HttpStatusResult> Function(
  String url, {
  required String method,
  dynamic data,
  Map<String, String>? header,
  Duration? timeout,
});

Future<HttpStatusResult> _defaultNearFetch(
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

/// Outcome of a JSON-RPC read across the endpoint pool.
class NearRpcResult {
  const NearRpcResult({
    this.response,
    this.transportFailed = false,
    this.endpointUsed,
  });

  /// Parsed JSON-RPC object (`{"result":...}` or `{"error":...}`), or null
  /// when every endpoint failed at the transport/HTTP layer.
  final Map<String, dynamic>? response;

  /// True only when no endpoint produced a usable JSON-RPC object.
  final bool transportFailed;

  final String? endpointUsed;

  bool get hasResult =>
      response != null && response!['result'] != null;

  Map<String, dynamic>? get error =>
      response?['error'] is Map
          ? Map<String, dynamic>.from(response!['error'] as Map)
          : null;
}

class NearRpcProvider {
  NearRpcProvider({
    NearFetch? fetch,
    DateTime Function()? now,
    bool? enableBreaker,
    List<String>? mainnetUrls,
    List<String>? testnetUrls,
  }) : _fetch = fetch ?? _defaultNearFetch,
       _now = now ?? DateTime.now,
       _useBreaker = enableBreaker ?? (fetch == null),
       _mainnetUrls = mainnetUrls ?? const [
         'https://rpc.mainnet.near.org',
         'https://free.rpc.fastnear.com',
         'https://near.drpc.org',
       ],
       _testnetUrls = testnetUrls ?? const [
         'https://rpc.testnet.near.org',
         'https://near-testnet.drpc.org',
       ];

  final NearFetch _fetch;
  final DateTime Function() _now;
  final bool _useBreaker;
  final List<String> _mainnetUrls;
  final List<String> _testnetUrls;

  static const _timeout = Duration(seconds: 20);
  static const _failureThreshold = 3;
  static const _cooldown = Duration(seconds: 60);
  static const _jsonHeader = {'content-type': 'application/json'};

  // Shared across the short-lived NearApi instances created per read.
  static final Map<String, int> _failures = {};
  static final Map<String, DateTime> _cooldownUntil = {};

  /// Clears the shared circuit-breaker state. Intended for test isolation.
  static void resetBreakerForTest() {
    _failures.clear();
    _cooldownUntil.clear();
  }

  List<String> _urls(bool isTest) => isTest ? _testnetUrls : _mainnetUrls;
  String _netKey(bool isTest) => isTest ? 'near-testnet' : 'near-mainnet';

  String _endpointKey(String url) => '${_netKey(false)}:$url';

  bool _coolingDown(String url) {
    if (!_useBreaker) return false;
    final until = _cooldownUntil[url];
    return until != null && _now().isBefore(until);
  }

  void _noteFailure(String url) {
    if (!_useBreaker) return;
    final count = (_failures[url] ?? 0) + 1;
    _failures[url] = count;
    if (count >= _failureThreshold) {
      _cooldownUntil[url] = _now().add(_cooldown);
    }
  }

  void _noteSuccess(String url) {
    if (!_useBreaker) return;
    _failures.remove(url);
    _cooldownUntil.remove(url);
  }

  Map<String, dynamic>? _parse(Object? body) {
    if (body is Map) return Map<String, dynamic>.from(body);
    if (body is String) {
      try {
        final decoded = jsonDecode(body);
        if (decoded is Map) return Map<String, dynamic>.from(decoded);
      } catch (_) {}
    }
    return null;
  }

  /// Executes one JSON-RPC request against the first healthy endpoint.
  ///
  /// A JSON-RPC error response is returned as-is ([transportFailed] stays
  /// false) — the caller decides how to interpret it. Transport/HTTP failures
  /// advance to the next endpoint; if none work, [transportFailed] is true.
  Future<NearRpcResult> call(
    Map<String, dynamic> body, {
    required bool isTest,
  }) async {
    final urls = _urls(isTest);
    NearRpcResult? last;
    for (final url in urls) {
      if (_coolingDown(_endpointKey(url))) continue;
      HttpStatusResult response;
      try {
        response = await _fetch(
          url,
          method: 'POST',
          data: body,
          header: _jsonHeader,
          timeout: _timeout,
        );
      } catch (_) {
        _noteFailure(_endpointKey(url));
        last = const NearRpcResult(transportFailed: true);
        continue;
      }
      final status = response.statusCode;
      if (status == null || status < 200 || status >= 300) {
        _noteFailure(_endpointKey(url));
        last = const NearRpcResult(transportFailed: true);
        continue;
      }
      final parsed = _parse(response.data);
      if (parsed == null ||
          (parsed['result'] == null && parsed['error'] == null)) {
        _noteFailure(_endpointKey(url));
        last = NearRpcResult(response: parsed, transportFailed: true);
        continue;
      }
      _noteSuccess(_endpointKey(url));
      return NearRpcResult(response: parsed, endpointUsed: url);
    }
    return last ?? const NearRpcResult(transportFailed: true);
  }
}
