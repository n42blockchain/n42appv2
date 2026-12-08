// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:convert/convert.dart';
import 'package:crypto/crypto.dart';
import 'package:decimal/decimal.dart';
import 'package:n42_wallet/features/wallet/api/utxo/utxo_index.dart';
import 'package:n42_wallet/features/wallet/models/transaction/btc_tran_detail.dart';

/// Bitcoin Cash mainnet reads and signed transaction submission via Haskoin.
class BchProvider implements UtxoIndexProvider {
  BchProvider({UtxoHttpFetch? fetch}) : _fetch = fetch ?? defaultUtxoFetch;

  static const baseUrl = 'https://api.blockchain.info/haskoin-store/bch';
  static const _timeout = Duration(seconds: 15);
  static final _hash = RegExp(r'^[a-fA-F0-9]{64}$');
  static final _plainOutputScript = RegExp(
    r'^(?:76a914[a-fA-F0-9]{40}88ac|a914[a-fA-F0-9]{40}87|aa20[a-fA-F0-9]{64}87)$',
  );

  final UtxoHttpFetch _fetch;
  @override
  String get id => 'bch-haskoin';
  @override
  Set<String> get supportedCoins => const {'BCH'};

  Future<Object?> _get(String path) async {
    final response = await _fetch(
      '$baseUrl/$path',
      method: 'GET',
      timeout: _timeout,
    );
    if (response.statusCode != 200) {
      throw UtxoProviderException.fromHttp('BCH lookup', response);
    }
    return decodeBody(response.data);
  }

  String _addressPath(String address) =>
      'address/${Uri.encodeComponent(address)}';

  Future<Map> _balance(String address) async {
    final result = await _get('${_addressPath(address)}/balance');
    if (result is! Map ||
        result['address'] is! String ||
        result['confirmed'] is! int ||
        result['unconfirmed'] is! int) {
      throw const UtxoProviderException('Invalid BCH address balance');
    }
    return result;
  }

  @override
  Future<BigInt> getBalance(String coinType, String address) async {
    final data = await _balance(address);
    final balance = (data['confirmed'] as int) + (data['unconfirmed'] as int);
    if (balance < 0) throw const UtxoProviderException('Invalid BCH balance');
    return BigInt.from(balance);
  }

  @override
  Future<List<Map<String, dynamic>>> getUtxos(
    String coinType,
    String address, {
    required int page,
    required int pageSize,
  }) async {
    final data = await _get(
      '${_addressPath(address)}/unspent?limit=$pageSize&offset=${(page - 1) * pageSize}',
    );
    if (data is! List) {
      throw const UtxoProviderException('Invalid BCH UTXO list');
    }
    final result = <Map<String, dynamic>>[];
    for (final item in data) {
      final script = item is Map ? item['pkscript'] : null;
      final id = item is Map ? item['txid'] : null;
      final index = item is Map ? item['index'] : null;
      final value = item is Map ? item['value'] : null;
      if (item is! Map ||
          script is! String ||
          id is! String ||
          !_hash.hasMatch(id) ||
          index is! int ||
          index < 0 ||
          value is! int ||
          value <= 0) {
        throw const UtxoProviderException('Invalid BCH UTXO');
      }
      // Native BCH sends only spend plain output scripts. Leave CashTokens
      // and unfamiliar scripts out of the input set.
      if (item['token'] != null ||
          item['tokenData'] != null ||
          !_plainOutputScript.hasMatch(script)) {
        continue;
      }
      result.add({
        'txid': id,
        'output_no': index,
        'value': (Decimal.fromInt(value) / Decimal.fromInt(100000000))
            .toDecimal()
            .toString(),
        'hex': script,
      });
    }
    return result;
  }

  @override
  Future<List<dynamic>> getTxList(
    String coinType,
    String address, {
    required int page,
    required int pageSize,
  }) async {
    final data = await _get(
      '${_addressPath(address)}/transactions?limit=$pageSize&offset=${(page - 1) * pageSize}',
    );
    if (data is! List) throw const UtxoProviderException('Invalid BCH history');
    return data.map((row) => _txId(row is Map ? row['txid'] : null)).toList();
  }

  int? _blockHeight(Map tx) {
    final block = tx['block'];
    if (tx['deleted'] != false || block is! Map) {
      throw const UtxoProviderException('Unknown BCH transaction state');
    }
    final height = block['height'];
    if (height is int && height >= 0) return height;
    if (block['mempool'] is int) return null;
    throw const UtxoProviderException('Unknown BCH transaction state');
  }

  Future<int> _tipHeight() async {
    final tip = await _get('block/best?notx=true');
    final height = tip is Map ? tip['height'] : null;
    if (tip is! Map ||
        tip['mainchain'] != true ||
        height is! int ||
        height < 0) {
      throw const UtxoProviderException('BCH best block unavailable');
    }
    return height;
  }

  Future<int> getConfirmations(String txId) async {
    final hash = _txId(txId);
    final tx = await _get('transaction/$hash');
    if (tx is! Map || tx['txid'] != hash) {
      throw const UtxoProviderException('BCH transaction ID mismatch');
    }
    final height = _blockHeight(tx);
    if (height == null) return 0;
    return _confirmations(height, await _tipHeight());
  }

  Future<List<BtcTranDetail>> getHistory(
    String address, {
    required int start,
    required int size,
  }) async {
    final data = await _get(
      '${_addressPath(address)}/transactions/full?limit=$size&offset=$start',
    );
    if (data is! List) throw const UtxoProviderException('Invalid BCH history');
    if (data.isEmpty) return const [];
    final owner = address.toLowerCase().startsWith('bitcoincash:')
        ? address.toLowerCase()
        : (await _balance(address))['address'] as String;
    List<String> addresses(dynamic wireAddress) => [
      if (wireAddress is String) wireAddress == owner ? address : wireAddress,
    ];
    int? tip;
    final result = <BtcTranDetail>[];
    for (final tx in data.cast<Map>()) {
      if (tx['deleted'] == true) continue;
      final height = _blockHeight(tx);
      if (height != null) tip ??= await _tipHeight();
      final outputs = [
        for (final output in (tx['outputs'] as List).cast<Map>())
          Output(
            output['value'] as int,
            output['pkscript'] as String?,
            addresses(output['address']),
          ),
      ];
      result.add(
        BtcTranDetail(
          null,
          height ?? -1,
          _txId(tx['txid']),
          null,
          outputs.fold(0, (total, output) => total + output.value),
          tx['fee'] as int,
          DateTime.fromMillisecondsSinceEpoch(
            (tx['time'] as int) * 1000,
            isUtc: true,
          ).toIso8601String(),
          height == null ? 0 : _confirmations(height, tip!),
          [
            for (final input in (tx['inputs'] as List).cast<Map>())
              Input(
                input['txid'] as String,
                input['output'] as int,
                input['sigscript'] as String?,
                input['value'] as int? ?? 0,
                addresses(input['address']),
              ),
          ],
          outputs,
        ),
      );
    }
    return result;
  }

  int _confirmations(int height, int tip) {
    if (height > tip) {
      throw const UtxoProviderException('BCH tip behind transaction');
    }
    return tip - height + 1;
  }

  String _txId(Object? value) {
    if (value is! String || !_hash.hasMatch(value)) {
      throw const UtxoProviderException('Invalid BCH transaction ID');
    }
    return value.toLowerCase();
  }

  @override
  Future<String> broadcast(String coinType, String rawHex) async {
    final List<int> bytes;
    try {
      bytes = hex.decode(rawHex);
    } on FormatException {
      throw const UtxoProviderException('Invalid signed BCH transaction');
    }
    if (bytes.isEmpty) {
      throw const UtxoProviderException('Empty signed BCH transaction');
    }
    final expected = hex.encode(
      sha256.convert(sha256.convert(bytes).bytes).bytes.reversed.toList(),
    );
    final response = await _fetch(
      '$baseUrl/transactions',
      method: 'POST',
      data: rawHex,
      header: {'content-type': 'text/plain'},
      timeout: _timeout,
    );
    final status = response.statusCode;
    if (status == null || status < 200 || status >= 300) {
      throw UtxoProviderException.fromHttp(
        'BCH broadcast',
        response,
        broadcast: true,
      );
    }
    final body = response.jsonObject;
    final id = requireUtxoBroadcastTxId('BCH', body?['txid']);
    if (id != expected || body?['sent'] == false) {
      throw const UtxoProviderException(
        'BCH broadcast outcome is unknown: unverified reply',
        unknownOutcome: true,
      );
    }
    return id;
  }
}
