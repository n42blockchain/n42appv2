// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/utxo/utxo_index.dart';

/// DOGE provider combining two free no-key services:
/// - dogechain.info: address balance + UTXOs (which include the script).
/// - BlockCypher: address txrefs (tx list) + `txs/push` broadcast.
///
/// Both were verified live. dogechain's `/address/txs` is gone (404), so the
/// tx list comes from BlockCypher's `txrefs`.
class DogeProvider implements UtxoIndexProvider {
  DogeProvider({UtxoHttpFetch? fetch}) : _fetch = fetch ?? defaultUtxoFetch;

  final UtxoHttpFetch _fetch;

  static const _dogeBase = 'https://dogechain.info/api/v1';
  static const _blockcypherBase = 'https://api.blockcypher.com/v1/doge/main';
  static const _timeout = Duration(seconds: 20);

  @override
  String get id => 'doge-dogechain';

  @override
  Set<String> get supportedCoins => const {'DOGE'};

  Future<HttpStatusResult> _get(String url) =>
      _fetch(url, method: 'GET', timeout: _timeout);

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
    final result = await _get(
      '$_dogeBase/address/balance/${Uri.encodeComponent(address)}',
    );
    if (result.statusCode != 200) throw _failure('DOGE balance', result);
    final json = result.jsonObject;
    final value = json?['confirmed'] ?? json?['balance'];
    // dogechain returns the coin amount as a decimal string. Convert via
    // Decimal to preserve the 8-decimal precision.
    if (value is num || value is String) {
      try {
        final dec = Decimal.parse(value.toString());
        return (dec * Decimal.fromInt(100000000)).toBigInt();
      } catch (_) {}
    }
    throw UtxoProviderException('DOGE balance missing/invalid value');
  }

  @override
  Future<List<Map<String, dynamic>>> getUtxos(
    String coinType,
    String address, {
    required int page,
    required int pageSize,
  }) async {
    final result = await _get(
      '$_dogeBase/address/unspent/${Uri.encodeComponent(address)}',
    );
    if (result.statusCode == 404) return const [];
    if (result.statusCode != 200) throw _failure('DOGE UTXO', result);
    final outputs = result.jsonObject?['unspent_outputs'];
    if (outputs is! List) {
      throw UtxoProviderException('DOGE UTXO missing unspent_outputs');
    }

    final all = <Map<String, dynamic>>[];
    for (final item in outputs) {
      if (item is! Map) continue;
      final txid = item['tx_hash'];
      final vout = item['tx_output_n'];
      final script = item['script'];
      final sat = item['value'];
      if (txid is! String || vout is! int || script is! String || sat is! num) {
        continue;
      }
      final value = (Decimal.fromInt(sat.toInt()) / Decimal.fromInt(100000000))
          .toDecimal()
          .toString();
      all.add({'txid': txid, 'output_no': vout, 'value': value, 'hex': script});
    }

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
    final result = await _get(
      '$_blockcypherBase/addrs/${Uri.encodeComponent(address)}',
    );
    if (result.statusCode == 404) return const [];
    if (result.statusCode != 200) throw _failure('DOGE tx list', result);
    final refs = result.jsonObject?['txrefs'];
    if (refs is! List) return const [];
    final start = (page - 1) * pageSize;
    if (start >= refs.length) return const [];
    final end = (start + pageSize).clamp(0, refs.length);
    return refs.sublist(start, end).map((e) {
      if (e is Map) return e['tx_hash'] ?? e;
      return e;
    }).toList();
  }

  @override
  Future<String> broadcast(String coinType, String rawHex) async {
    final result = await _fetch(
      '$_blockcypherBase/txs/push',
      method: 'POST',
      data: jsonEncode({'tx': rawHex}),
      header: {'content-type': 'application/json'},
      timeout: _timeout,
    );
    final status = result.statusCode;
    final json = result.jsonObject;
    if (status != null && status >= 200 && status < 300) {
      final txid = json?['tx']?['hash'];
      if (txid is String && txid.isNotEmpty) return txid;
      throw UtxoProviderException('DOGE broadcast returned no txid');
    }
    throw _failure('DOGE broadcast', result);
  }
}
