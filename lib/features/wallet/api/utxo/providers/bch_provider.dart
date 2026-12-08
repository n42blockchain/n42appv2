// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/utxo/utxo_index.dart';

/// BCH provider using Blockchair for indexing and Tatum RPC for broadcast.
///
/// Blockchair's `dashboards/address?state=utxo` returns:
/// - `address.balance`    -> satoshi int
/// - `address.script_hex` -> the locking script for this address (P2PKH etc.)
/// - `utxo[]`             -> {transaction_hash, index, value} (no script)
/// - `transactions[]`     -> txid strings
///
/// Since all returned UTXOs belong to the queried address, `address.script_hex`
/// is the correct locking script for every one of them — no per-tx lookup and
/// no base58 derivation needed.
///
/// Blockchair free tier can return HTTP 430 under load; the registry's
/// circuit-breaker + backend fallback cover that.
class BchProvider implements UtxoIndexProvider {
  BchProvider({UtxoHttpFetch? fetch}) : _fetch = fetch ?? defaultUtxoFetch;

  final UtxoHttpFetch _fetch;

  static const _blockchairBase = 'https://api.blockchair.com/bitcoin-cash';
  static const _tatumRpc = 'https://bitcoin-cash-mainnet.gateway.tatum.io';
  static const _timeout = Duration(seconds: 20);

  @override
  String get id => 'bch-blockchair';

  @override
  Set<String> get supportedCoins => const {'BCH'};

  Future<HttpStatusResult> _dashboard(
    String address, {
    bool withUtxo = false,
  }) => _fetch(
    '$_blockchairBase/dashboards/address/${Uri.encodeComponent(address)}'
    '${withUtxo ? '?state=utxo' : ''}',
    method: 'GET',
    timeout: _timeout,
  );

  static UtxoProviderException _failure(String op, HttpStatusResult result) {
    final status = result.statusCode;
    final body = result.data?.toString() ?? '';
    return UtxoProviderException(
      '$op failed (status=$status): ${body.length > 160 ? body.substring(0, 160) : body}',
      statusCode: status,
      unknownOutcome: status == null,
    );
  }

  Map<String, dynamic> _node(HttpStatusResult result, String address) {
    if (result.statusCode != 200) throw _failure('BCH address', result);
    final data = result.jsonObject?['data'];
    final node = data is Map ? data[address] : null;
    if (node is! Map) {
      throw UtxoProviderException('BCH address missing in response');
    }
    return Map<String, dynamic>.from(node);
  }

  @override
  Future<BigInt> getBalance(String coinType, String address) async {
    final node = _node(await _dashboard(address, withUtxo: false), address);
    final balance = node['address'] is Map
        ? (node['address'] as Map)['balance']
        : null;
    if (balance is int) return BigInt.from(balance);
    if (balance is String) return BigInt.tryParse(balance) ?? BigInt.zero;
    throw UtxoProviderException('BCH balance missing/invalid');
  }

  @override
  Future<List<Map<String, dynamic>>> getUtxos(
    String coinType,
    String address, {
    required int page,
    required int pageSize,
  }) async {
    final node = _node(await _dashboard(address, withUtxo: true), address);
    final addrInfo = node['address'] is Map
        ? Map<String, dynamic>.from(node['address'] as Map)
        : <String, dynamic>{};
    final script = addrInfo['script_hex'];
    if (script is! String ||
        !RegExp(r'^(?:[a-fA-F0-9]{2})+$').hasMatch(script)) {
      throw UtxoProviderException('BCH UTXO missing address script_hex');
    }
    final utxos = node['utxo'];
    if (utxos is! List) return const [];

    final all = <Map<String, dynamic>>[];
    for (final item in utxos) {
      if (item is! Map) continue;
      final txid = item['transaction_hash'];
      final vout = item['index'];
      final sat = item['value'];
      if (txid is! String || vout is! int || sat is! int) continue;
      final value = (Decimal.fromInt(sat) / Decimal.fromInt(100000000))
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
    final node = _node(await _dashboard(address, withUtxo: false), address);
    final txs = node['transactions'];
    if (txs is! List) return const [];
    final start = (page - 1) * pageSize;
    if (start >= txs.length) return const [];
    final end = (start + pageSize).clamp(0, txs.length);
    return txs.sublist(start, end);
  }

  @override
  Future<String> broadcast(String coinType, String rawHex) async {
    final body = jsonEncode({
      'jsonrpc': '2.0',
      'id': 1,
      'method': 'sendrawtransaction',
      'params': [rawHex],
    });
    final result = await _fetch(
      _tatumRpc,
      method: 'POST',
      data: body,
      header: {'content-type': 'application/json'},
      timeout: _timeout,
    );
    final status = result.statusCode;
    final json = result.jsonObject;
    if (status != null && status >= 200 && status < 300) {
      final error = json?['error'];
      if (error != null) {
        final msg = error is Map ? error['message'] : error.toString();
        throw UtxoProviderException('BCH broadcast rejected: $msg');
      }
      final txid = json?['result'];
      if (txid is String && txid.isNotEmpty) return txid;
      throw UtxoProviderException('BCH broadcast returned no txid');
    }
    throw _failure('BCH broadcast', result);
  }
}
