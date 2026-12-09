// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.
//
// TonRpcProvider — keyless TON JSON-RPC with a REST balance fallback.
//
// Background: `ProxyConfig.tonRpc`, the server-side proxy formerly used for
// getAddressBalance / runGetMethod / sendBoc, now answers HTTP 401
// unauthorized. Every TON send page therefore failed with
// "Failed to get data". This provider talks directly to the live, keyless
// public TonCenter v2 JSON-RPC endpoints; no API key is stored in the app.
//
// Verified live (2026-12-08), all answer the same v2 JSON-RPC shape:
//   mainnet: https://toncenter.com/api/v2/jsonRPC
//   testnet: https://testnet.toncenter.com/api/v2/jsonRPC
//   balance fallback (REST): https://tonapi.io/v2/accounts/{address}
//                            https://testnet.tonapi.io/v2/accounts/{address}
//
// The transport is injectable so tests stay deterministic, and a shared
// failure breaker skips a dead endpoint for a cooldown window. Broadcasting
// deliberately uses exactly ONE endpoint: a lost response may mean the BOC is
// already on chain, so re-sending it through another node could double-spend.

import 'dart:convert';

import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/toncenter_queue.dart';
import 'package:n42_wallet/features/wallet/utils/chain/ton_address.dart';

typedef TonFetch = Future<HttpStatusResult> Function(
  String url, {
  required String method,
  dynamic data,
  Map<String, String>? header,
  Duration? timeout,
});

Future<HttpStatusResult> _defaultTonFetch(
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

/// Raised only when no configured endpoint could answer a request.
class TonRpcException implements Exception {
  const TonRpcException(this.message);
  final String message;
  @override
  String toString() => 'TonRpcException: $message';
}

class TonRpcProvider {
  TonRpcProvider({
    TonFetch? fetch,
    DateTime Function()? now,
    List<String>? mainnetUrls,
    List<String>? testnetUrls,
    bool? enableBreaker,
  }) : _fetch = fetch ?? _defaultTonFetch,
       _queue = fetch == null ? TonCenterQueue.shared : null,
       _now = now ?? DateTime.now,
       _useBreaker = enableBreaker ?? (fetch == null),
       _mainnetUrls =
           mainnetUrls ?? const ['https://toncenter.com/api/v2/jsonRPC'],
       _testnetUrls =
           testnetUrls ??
           const ['https://testnet.toncenter.com/api/v2/jsonRPC'];

  static const String tonapiMainnet = 'https://tonapi.io/v2/accounts/';
  static const String tonapiTestnet = 'https://testnet.tonapi.io/v2/accounts/';

  static const Map<String, String> _jsonHeader = {
    'content-type': 'application/json',
  };
  static const Duration _timeout = Duration(seconds: 20);
  static const int _failureThreshold = 3;
  static const Duration _cooldown = Duration(seconds: 60);

  final TonFetch _fetch;
  final TonCenterQueue? _queue;
  final DateTime Function() _now;
  final bool _useBreaker;
  final List<String> _mainnetUrls;
  final List<String> _testnetUrls;

  // Shared across the short-lived TonApi instances created per read.
  static final Map<String, int> _failures = {};
  static final Map<String, DateTime> _cooldownUntil = {};

  /// Clears the shared circuit-breaker state. Intended for test isolation.
  static void resetBreakerForTest() {
    _failures.clear();
    _cooldownUntil.clear();
  }

  List<String> _urls(bool isTest) => isTest ? _testnetUrls : _mainnetUrls;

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

  static Map<String, dynamic>? _parse(Object? body) {
    if (body is Map) return Map<String, dynamic>.from(body);
    if (body is String) {
      try {
        final decoded = jsonDecode(body);
        if (decoded is Map) return Map<String, dynamic>.from(decoded);
      } catch (_) {}
    }
    return null;
  }

  static bool _isJsonRpc(Map<String, dynamic> body) =>
      body.containsKey('ok') ||
      body.containsKey('result') ||
      body.containsKey('error');

  /// Runs a read JSON-RPC call on the first healthy endpoint.
  ///
  /// Transport failures, throttling, server errors and malformed replies
  /// advance to the next endpoint. A definite JSON-RPC answer (including `ok: false`) is returned
  /// verbatim so callers can distinguish a business error from a dead node.
  Future<Map<String, dynamic>> call(
    String method,
    Map<String, dynamic> params, {
    required bool isTest,
  }) async {
    final body = <String, dynamic>{
      'jsonrpc': '2.0',
      'method': method,
      'params': params,
      'id': 1,
    };
    for (final url in _urls(isTest)) {
      if (_coolingDown(url)) continue;
      HttpStatusResult response;
      try {
        Future<HttpStatusResult> fetch() => _fetch(
          url,
          method: 'POST',
          data: body,
          header: _jsonHeader,
          timeout: _timeout,
        );
        response = await (_queue?.run(fetch) ?? fetch());
      } catch (_) {
        _noteFailure(url);
        continue;
      }
      final status = response.statusCode;
      if (status == null ||
          status < 200 ||
          (status >= 300 && status < 400) ||
          status == 408 ||
          status == 429 ||
          status >= 500) {
        _noteFailure(url);
        continue;
      }
      final parsed = _parse(response.data);
      if (parsed == null || !_isJsonRpc(parsed)) {
        _noteFailure(url);
        continue;
      }
      _noteSuccess(url);
      return parsed;
    }
    throw TonRpcException('No reachable TON RPC endpoint for $method');
  }

  /// Broadcast a signed BOC to exactly ONE healthy endpoint. Deliberately no
  /// fail-over and no retry: the send result may be lost even though the BOC
  /// was accepted, and re-sending would double-spend.
  /// A pre-push skip (all endpoints cooling down) throws without broadcasting.
  Future<Map<String, dynamic>> postBoc(
    String boc, {
    required bool isTest,
  }) async {
    for (final url in _urls(isTest)) {
      if (_coolingDown(url)) continue;
      Future<HttpStatusResult> fetch() => _fetch(
        url,
        method: 'POST',
        data: <String, dynamic>{
          'jsonrpc': '2.0',
          'method': 'sendBoc',
          'params': <String, dynamic>{'boc': boc},
          'id': 1,
        },
        header: _jsonHeader,
        timeout: _timeout,
      );
      final response =
          await (_queue?.run(fetch, retryThrottled: false) ?? fetch());
      final parsed = _parse(response.data);
      if (response.statusCode != 200 ||
          parsed == null ||
          parsed['ok'] != true ||
          parsed['result'] == null) {
        throw const TonRpcException(
          'TON broadcast was not acknowledged; check its status',
        );
      }
      return parsed;
    }
    throw const TonRpcException('No TON RPC endpoint available for broadcast');
  }

  /// REST balance from tonapi.io, used when JSON-RPC is unreachable.
  /// Returns null (never a fake zero) when the fallback is unavailable or
  /// the response does not describe [address].
  Future<BigInt?> fetchBalanceRest(
    String address, {
    required bool isTest,
  }) async {
    final url = '${isTest ? tonapiTestnet : tonapiMainnet}$address';
    try {
      final response = await _fetch(url, method: 'GET', timeout: _timeout);
      final status = response.statusCode;
      if (status == null || status < 200 || status >= 300) return null;
      final body = _parse(response.data);
      if (body == null ||
          !TonAddress.same('${body['address'] ?? ''}', address)) {
        return null;
      }
      final value = body['balance'];
      final balance = value is String
          ? BigInt.tryParse(value)
          : (value is int ? BigInt.from(value) : null);
      return balance != null && !balance.isNegative ? balance : null;
    } catch (_) {
      return null;
    }
  }
}
