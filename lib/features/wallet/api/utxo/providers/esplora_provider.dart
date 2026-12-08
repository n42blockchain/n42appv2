// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:decimal/decimal.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/utxo/utxo_index.dart';

/// Esplora REST provider for BTC (mempool.space) and LTC (litecoinspace.org).
///
/// Both expose the same API surface:
/// - `GET /address/{addr}`           -> chain_stats / mempool_stats
/// - `GET /address/{addr}/utxo`      -> [{txid, vout, value(sat)}] (no script)
/// - `GET /address/{addr}/txs`       -> [tx objects]
/// - `GET /tx/{txid}`                -> tx object with vout[].scriptpubkey
/// - `POST /tx`                      -> raw hex, returns txid
///
/// Esplora omits the locking script from UTXOs, so [getUtxos] resolves it via
/// one transaction lookup per distinct txid (cached for the call).
class EsploraProvider implements UtxoIndexProvider {
  EsploraProvider({
    required this.baseUrl,
    required this.supportedCoins,
    UtxoHttpFetch? fetch,
  }) : _fetch = fetch ?? defaultUtxoFetch;

  final String baseUrl;
  @override
  final Set<String> supportedCoins;
  final UtxoHttpFetch _fetch;

  static const _timeout = Duration(seconds: 20);

  @override
  String get id => 'esplora-${baseUrl.contains('mempool') ? 'btc' : 'ltc'}';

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
    final result = await _get('address/${Uri.encodeComponent(address)}');
    if (result.statusCode != 200) throw _failure('$coinType balance', result);
    final json = result.jsonObject;
    final chain = json?['chain_stats'];
    final mempool = json?['mempool_stats'];
    if (chain is! Map) {
      throw UtxoProviderException('$coinType balance missing chain_stats');
    }
    int asInt(dynamic v) => v is int ? v : int.tryParse('$v') ?? 0;
    final funded = asInt(chain['funded_txo_sum']);
    final spent = asInt(chain['spent_txo_sum']);
    final memFunded = mempool is Map ? asInt(mempool['funded_txo_sum']) : 0;
    final memSpent = mempool is Map ? asInt(mempool['spent_txo_sum']) : 0;
    return BigInt.from(funded + memFunded - spent - memSpent);
  }

  @override
  Future<List<Map<String, dynamic>>> getUtxos(
    String coinType,
    String address, {
    required int page,
    required int pageSize,
  }) async {
    final result = await _get('address/${Uri.encodeComponent(address)}/utxo');
    if (result.statusCode == 404) return const [];
    if (result.statusCode != 200) throw _failure('$coinType UTXO', result);
    final data = asList(result.data);
    if (data == null) {
      throw UtxoProviderException('$coinType UTXO response is not a list');
    }

    // Only resolve scripts for the requested page — an address can hold
    // hundreds of UTXOs and each script lookup is a network round trip.
    final start = (page - 1) * pageSize;
    if (start >= data.length) return const [];
    final end = (start + pageSize).clamp(0, data.length);
    final pageItems = data.sublist(start, end);

    final candidates = <({String txid, int vout, int sat})>[];
    for (final item in pageItems) {
      if (item is! Map) continue;
      final txid = item['txid'];
      final vout = item['vout'];
      final sat = item['value'];
      if (txid is String && vout is int && sat is int) {
        candidates.add((txid: txid, vout: vout, sat: sat));
      }
    }
    if (candidates.isEmpty) return const [];

    // One tx lookup per distinct txid, bounded concurrency to avoid a burst
    // of dozens of simultaneous requests on the free endpoint.
    final txids = candidates.map((e) => e.txid).toSet().toList();
    final scripts = <String, Map<int, String>>{};
    for (var i = 0; i < txids.length; i += _scriptConcurrency) {
      final batch = txids.skip(i).take(_scriptConcurrency);
      final results = await Future.wait(batch.map((id) => _fetchTxScripts(id)));
      for (var j = 0; j < batch.length; j++) {
        scripts[batch.elementAt(j)] = results[j];
      }
    }

    final all = <Map<String, dynamic>>[];
    for (final c in candidates) {
      final script = scripts[c.txid]?[c.vout];
      if (script == null) continue;
      final value = (Decimal.fromInt(c.sat) / Decimal.fromInt(100000000))
          .toDecimal()
          .toString();
      all.add({
        'txid': c.txid,
        'output_no': c.vout,
        'value': value,
        'hex': script,
      });
    }
    return all;
  }

  static const _scriptConcurrency = 6;

  Future<Map<int, String>> _fetchTxScripts(String txid) async {
    final result = await _get('tx/${Uri.encodeComponent(txid)}');
    final out = <int, String>{};
    if (result.statusCode != 200) return out;
    final vouts = result.jsonObject?['vout'];
    if (vouts is! List) return out;
    for (var i = 0; i < vouts.length; i++) {
      final output = vouts[i];
      final hex = output is Map ? output['scriptpubkey'] : null;
      if (hex is String && RegExp(r'^(?:[a-fA-F0-9]{2})+$').hasMatch(hex)) {
        out[i] = hex;
      }
    }
    return out;
  }

  @override
  Future<List<dynamic>> getTxList(
    String coinType,
    String address, {
    required int page,
    required int pageSize,
  }) async {
    final result = await _get('address/${Uri.encodeComponent(address)}/txs');
    if (result.statusCode == 404) return const [];
    if (result.statusCode != 200) throw _failure('$coinType tx list', result);
    final txs = asList(result.data);
    if (txs == null) return const [];
    final start = (page - 1) * pageSize;
    if (start >= txs.length) return const [];
    final end = (start + pageSize).clamp(0, txs.length);
    return txs.sublist(start, end);
  }

  @override
  Future<String> broadcast(String coinType, String rawHex) async {
    final result = await _fetch(
      '$baseUrl/tx',
      method: 'POST',
      data: rawHex,
      header: {'content-type': 'text/plain'},
      timeout: _timeout,
    );
    final status = result.statusCode;
    if (status != null && status >= 200 && status < 300) {
      final txid = result.data is String
          ? result.data as String
          : result.data?.toString();
      if (txid != null) {
        final cleaned = txid.trim().replaceAll('"', '');
        if (cleaned.isNotEmpty) return cleaned;
      }
      throw UtxoProviderException('$coinType broadcast returned no txid');
    }
    throw _failure('$coinType broadcast', result);
  }
}
