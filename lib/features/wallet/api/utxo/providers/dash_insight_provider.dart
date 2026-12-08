// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/utxo/utxo_index.dart';

/// Dash Insight REST API — the only free no-key indexer that returns DASH
/// UTXOs with their locking script, which the native signer requires.
class DashInsightProvider implements UtxoIndexProvider {
  DashInsightProvider({UtxoHttpFetch? fetch})
    : _fetch = fetch ?? defaultUtxoFetch;

  final UtxoHttpFetch _fetch;

  static const baseUrl = 'https://insight.dash.org/insight-api';
  static const _timeout = Duration(seconds: 20);

  @override
  String get id => 'dash-insight';

  @override
  Set<String> get supportedCoins => const {'DASH'};

  Future<HttpStatusResult> _get(String path) =>
      _fetch('$baseUrl/$path', method: 'GET', timeout: _timeout);

  static UtxoProviderException _failure(String op, HttpStatusResult result) {
    final status = result.statusCode;
    final body = result.data?.toString() ?? '';
    return UtxoProviderException(
      '$op failed (status=$status): ${body.length > 160 ? body.substring(0, 160) : body}',
      statusCode: status,
      unknownOutcome: status == null,
    );
  }

  @override
  Future<BigInt> getBalance(String coinType, String address) async {
    final result = await _get('addr/${Uri.encodeComponent(address)}');
    if (result.statusCode != 200) throw _failure('DASH balance', result);
    final json = result.jsonObject;
    // balanceSat is an int on Insight. Fall back to totalReceived - totalSent
    // only if the field is missing, never use the double `balance`.
    final sat = json?['balanceSat'] ?? json?['balance_sat'];
    if (sat is int) return BigInt.from(sat);
    if (sat is String) return BigInt.tryParse(sat) ?? BigInt.zero;
    throw UtxoProviderException('DASH balance missing balanceSat in response');
  }

  @override
  Future<List<Map<String, dynamic>>> getUtxos(
    String coinType,
    String address, {
    required int page,
    required int pageSize,
  }) async {
    final result = await _get('addr/${Uri.encodeComponent(address)}/utxo');
    if (result.statusCode == 404) return const [];
    if (result.statusCode != 200) throw _failure('DASH UTXO', result);

    final data = asList(result.data);
    if (data == null) {
      throw UtxoProviderException('DASH UTXO response is not a list');
    }

    final all = <Map<String, dynamic>>[];
    for (final item in data) {
      if (item is! Map) continue;
      final u = Map<String, dynamic>.from(item);
      final txid = u['txid'];
      final vout = u['vout'];
      final script = u['scriptPubKey'] ?? u['script'];
      if (txid is! String || vout is! int || script is! String) continue;

      // Insight returns `satoshis` as an int and `amount` as a double. Always
      // derive the decimal string from satoshis to avoid float precision loss
      // in `ethToWeiString` downstream.
      final sats = u['satoshis'];
      String value;
      if (sats is int) {
        value = (Decimal.fromInt(sats) / Decimal.fromInt(100000000))
            .toDecimal()
            .toString();
      } else if (sats is String && int.tryParse(sats) != null) {
        final parsed = int.parse(sats);
        value = (Decimal.fromInt(parsed) / Decimal.fromInt(100000000))
            .toDecimal()
            .toString();
      } else {
        final amount = u['amount'];
        if (amount is! num) continue;
        value = amount.toString();
      }
      all.add({'txid': txid, 'output_no': vout, 'value': value, 'hex': script});
    }

    // Insight returns the full UTXO set at once; emulate the legacy vipapi
    // pagination so the send page's incremental loading still works.
    final start = (page - 1) * pageSize;
    if (start >= all.length) return const [];
    final end = (start + pageSize).clamp(0, all.length);
    return all.sublist(start, end);
  }

  @override
  Future<List<dynamic>> getTxList(
    String coinType,
    String address, {
    required int page,
    required int pageSize,
  }) async {
    final result = await _get('addr/${Uri.encodeComponent(address)}');
    if (result.statusCode == 404) return const [];
    if (result.statusCode != 200) throw _failure('DASH tx list', result);
    final txs = result.jsonObject?['transactions'];
    if (txs is! List) return const [];
    final start = (page - 1) * pageSize;
    if (start >= txs.length) return const [];
    final end = (start + pageSize).clamp(0, txs.length);
    return txs.sublist(start, end);
  }

  @override
  Future<String> broadcast(String coinType, String rawHex) async {
    final result = await _fetch(
      '$baseUrl/tx/send',
      method: 'POST',
      data: {'rawtx': rawHex},
      header: {'content-type': 'application/x-www-form-urlencoded'},
      timeout: _timeout,
    );
    final status = result.statusCode;
    if (status != null && status >= 200 && status < 300) {
      final body = result.data;
      final json = body is Map<String, dynamic>
          ? body
          : body is String
          ? jsonDecode(body) as Map<String, dynamic>
          : null;
      final txid = json?['txid'];
      if (txid is String && txid.isNotEmpty) return txid;
      throw UtxoProviderException('DASH broadcast returned no txid');
    }
    throw _failure('DASH broadcast', result);
  }
}
