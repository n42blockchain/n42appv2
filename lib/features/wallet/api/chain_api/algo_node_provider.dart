// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.
//
// AlgoNodeProvider — multi-source Algorand REST indexer with no API key.
//
// Background: the legacy endpoints `node.algoexplorerapi.io` /
// `node.testnet.algoexplorerapi.io` have been retired. They now answer HTTP
// 200 with a parked-domain HTML page (not JSON), which makes the old AlgoApi
// throw while decoding a balance and shows "Failed to get data" on the send
// page. This provider uses the currently live, free, keyless public nodes:
//   - mainnet: https://mainnet-api.algonode.cloud
//              https://mainnet-api.4160.nodely.dev
//   - testnet: https://testnet-api.algonode.cloud
//              https://testnet-api.4160.nodely.dev
//
// It keeps an injectable transport so unit tests stay deterministic, and a
// shared failure breaker so a dead node is skipped for a cooldown window.

import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/core/network/base_http.dart';

typedef AlgoFetch = Future<HttpStatusResult> Function(
  String url, {
  required String method,
  dynamic data,
  Map<String, String>? header,
  Duration? timeout,
});

Future<HttpStatusResult> _defaultAlgoFetch(
  String url, {
  required String method,
  dynamic data,
  Map<String, String>? header,
  Duration? timeout,
}) =>
    BaseApi.requestEmptyH.requestWithStatus(
      url,
      method: method,
      data: data,
      header: header,
      timeout: timeout,
    );

/// Thrown when every configured node failed at the transport level (no usable
/// HTTP response). Callers turn this into a MessageModel error.
class AlgoNodeException implements Exception {
  const AlgoNodeException(this.message);
  final String message;
  @override
  String toString() => 'AlgoNodeException: $message';
}

/// Reads address / transaction data from a list of keyless Algorand REST nodes,
/// falling over on transport failures only. A definite HTTP response (2xx or a
/// business code such as 404 for an unheld ASA) is returned to the caller —
/// it is an answer, not a node failure, so it must not trigger a fail-over.
class AlgoNodeProvider {
  AlgoNodeProvider({AlgoFetch? fetch, DateTime Function()? now})
    : _fetch = fetch ?? _defaultAlgoFetch,
      _now = now ?? DateTime.now;

  static const mainnetNodes = [
    'https://mainnet-api.algonode.cloud/',
    'https://mainnet-api.4160.nodely.dev/',
  ];
  static const testnetNodes = [
    'https://testnet-api.algonode.cloud/',
    'https://testnet-api.4160.nodely.dev/',
  ];

  static const _failureLimit = 3;
  static const _cooldown = Duration(seconds: 60);

  final AlgoFetch _fetch;
  final DateTime Function() _now;

  // Shared across the short-lived AlgoApi instances the app creates per read.
  static final Map<String, int> _failures = {};
  static final Map<String, DateTime> _cooldownUntil = {};

  /// Test-only helper to reset the shared breaker between cases.
  static void resetBreakerForTest() {
    _failures.clear();
    _cooldownUntil.clear();
  }

  bool _coolingDown(String node) {
    final until = _cooldownUntil[node];
    return until != null && _now().isBefore(until);
  }

  void _noteFailure(String node) {
    final count = (_failures[node] ?? 0) + 1;
    _failures[node] = count;
    if (count >= _failureLimit) {
      _cooldownUntil[node] = _now().add(_cooldown);
    }
  }

  void _noteSuccess(String node) {
    _failures.remove(node);
    _cooldownUntil.remove(node);
  }

  List<String> nodes(bool isTest) => isTest ? testnetNodes : mainnetNodes;

  /// GET [path] (e.g. `v2/accounts/{addr}`) from the first healthy node.
  /// Returns the first definite HTTP response; throws only when no node could
  /// be reached or every node is cooling down.
  Future<HttpStatusResult> get(
    String path, {
    required bool isTest,
    Map<String, String>? header,
  }) async {
    for (final base in nodes(isTest)) {
      if (_coolingDown(base)) continue;
      try {
        final result = await _fetch(
          '$base$path',
          method: 'GET',
          header: header,
          timeout: const Duration(seconds: 15),
        );
        final status = result.statusCode;
        if (status == null) {
          // Transport failure: this node is unreachable, try the next one.
          _noteFailure(base);
          continue;
        }
        // A 2xx whose body is not a JSON object is the exact failure mode of
        // the parked legacy domain (HTTP 200 + HTML). Treat it as a dead node
        // and fail over. Definite non-2xx codes (e.g. 404 for an unheld ASA)
        // are business answers and are returned untouched.
        if (status >= 200 && status < 300 && result.jsonObject == null) {
          _noteFailure(base);
          continue;
        }
        _noteSuccess(base);
        return result;
      } on Object catch (_) {
        _noteFailure(base);
        continue;
      }
    }
    throw const AlgoNodeException('No reachable Algorand node');
  }

  /// Broadcast a signed transaction to exactly ONE healthy node. Deliberately
  /// does not fail-over after bytes are pushed: a lost response may mean the
  /// transaction is already on chain, and re-sending would double-spend.
  /// A pre-push skip (all nodes cooling down) throws without broadcasting.
  Future<HttpStatusResult> post(
    String path, {
    required bool isTest,
    required dynamic data,
    Map<String, String>? header,
  }) async {
    for (final base in nodes(isTest)) {
      if (_coolingDown(base)) continue;
      // Use a single node; a transport error here has unknown outcome and must
      // not cause a retry on another node.
      return _fetch(
        '$base$path',
        method: 'POST',
        data: data,
        header: header,
        timeout: const Duration(seconds: 15),
      );
    }
    throw const AlgoNodeException('No Algorand node available for broadcast');
  }
}
