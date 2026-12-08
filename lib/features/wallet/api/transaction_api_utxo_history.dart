part of 'transaction_api.dart';

extension _TransactionApiUtxoHistory on TransactionApi {
  Future<List<BtcTranDetail>> _esploraHistory(
    String base,
    String address,
    int start,
    int size,
  ) async {
    final root = base.replaceFirst(RegExp(r'/+$'), '');
    final endpoint = '$root/address/${Uri.encodeComponent(address)}/txs';
    final rows = <Map<String, dynamic>>[];
    final seen = <String>{};
    var path = endpoint;
    while (true) {
      final batch = asList(await _utxoHistoryGet(path));
      if (batch == null) throw const FormatException('Invalid BTC history');
      var confirmed = 0;
      String? cursor;
      for (final raw in batch) {
        final row = _txMapValue(raw);
        final id = row?['txid'];
        final status = row?['status'];
        if (row == null ||
            id is! String ||
            !_utxoHistoryHash.hasMatch(id) ||
            status is! Map ||
            status['confirmed'] is! bool ||
            !seen.add(id)) {
          throw const FormatException('Invalid BTC history transaction');
        }
        rows.add(row);
        if (status['confirmed'] == true) {
          confirmed++;
          cursor = id;
        }
      }
      if (rows.length >= start + size || confirmed < 25 || cursor == null) {
        break;
      }
      path = '$endpoint/chain/$cursor';
    }

    final page = rows.skip(start).take(size).toList();
    final hasConfirmed = page.any((row) => row['status']['confirmed'] == true);
    final tip = hasConfirmed
        ? int.tryParse(
            (await _utxoHistoryGet('$root/blocks/tip/height')).toString(),
          )
        : null;
    return [for (final row in page) _parseEsploraTransaction(row, tip)];
  }

  BtcTranDetail _parseEsploraTransaction(Map<String, dynamic> row, int? tip) {
    final status = row['status'] as Map;
    final confirmed = status['confirmed'] == true;
    final height = status['block_height'] as int?;
    final timestamp = status['block_time'] as int?;
    if (confirmed &&
        (height == null || timestamp == null || tip == null || tip < height)) {
      throw const FormatException('BTC history and tip heights disagree');
    }
    List<String> addresses(Map? entry) => [
      if (entry?['scriptpubkey_address'] case final String address) address,
    ];
    final outputs = [
      for (final output in row['vout'] as List)
        Output(
          output['value'] as int,
          output['scriptpubkey'] as String?,
          addresses(output as Map),
        ),
    ];
    return BtcTranDetail(
      status['block_hash'] as String?,
      height ?? -1,
      row['txid'] as String,
      null,
      outputs.fold(0, (total, output) => total + output.value),
      row['fee'] as int,
      timestamp == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(
              timestamp * 1000,
              isUtc: true,
            ).toIso8601String(),
      confirmed ? tip! - height! + 1 : 0,
      [
        for (final input in row['vin'] as List)
          Input(
            input['txid'] as String,
            input['vout'] as int,
            input['scriptsig'] as String?,
            (input['prevout'] as Map?)?['value'] as int? ?? 0,
            addresses(input['prevout'] as Map?),
          ),
      ],
      outputs,
    );
  }

  Future<List<BtcTranDetail>> _blockCypherHistory(
    String base,
    String address,
    int start,
    int size,
  ) async {
    final endpoint = '$base/addrs/${Uri.encodeComponent(address)}/full';
    final rows = <BtcTranDetail>[];
    final seen = <String>{};
    int? before;
    while (true) {
      final limit = (start + size - rows.length).clamp(1, 50);
      final raw = await _utxoHistoryGet(
        '$endpoint?limit=$limit${before == null ? '' : '&before=$before'}',
      );
      final payload = _txMapValue(raw);
      if (payload?['address'] != address) {
        throw const FormatException('BlockCypher history address mismatch');
      }
      final txs = payload!['txs'];
      if (txs is! List) {
        if (payload['n_tx'] == 0 && payload['unconfirmed_n_tx'] == 0) break;
        throw const FormatException('BlockCypher history missing transactions');
      }
      int? lastHeight;
      for (final item in txs) {
        final tx = _txMapValue(item)!;
        final hash = tx['hash'] as String;
        final height = tx['block_height'] as int;
        final confirmations = tx['confirmations'] as int;
        if (!_utxoHistoryHash.hasMatch(hash) ||
            confirmations < 0 ||
            (height >= 0 && before != null && height >= before)) {
          throw const FormatException(
            'Invalid BlockCypher history transaction',
          );
        }
        if (height >= 0) lastHeight = height;
        if (!seen.add(hash)) continue;
        rows.add(
          BtcTranDetail.fromJson({
            ...tx,
            'block_index': tx['block_index'] ?? -1,
            'inputs': [
              for (final input in tx['inputs'] as List)
                <String, dynamic>{
                  ...input as Map,
                  if (input['prev_hash'] == null && input['output_index'] == -1)
                    'prev_hash': '',
                  'addresses': input['addresses'] ?? const <String>[],
                  if (input['output_value'] == null &&
                      input['output_index'] == -1)
                    'output_value': 0,
                },
            ],
          }),
        );
      }
      if (rows.length >= start + size || payload['hasMore'] != true) break;
      if (lastHeight == null || lastHeight == 0) {
        throw const FormatException('Missing BlockCypher history cursor');
      }
      before = lastHeight;
    }
    return rows.skip(start).take(size).toList();
  }

  Future<List<BtcTranDetail>> _dashInsightHistory(
    String address,
    int start,
    int size,
  ) async {
    final body = await _utxoHistoryGet(
      '${DashInsightProvider.baseUrl}/addrs/${Uri.encodeComponent(address)}'
      '/txs?from=$start&to=${start + size}',
    );
    final items = _txMapValue(body)?['items'];
    if (items is! List) throw const FormatException('Invalid DASH history');
    return items.map((item) {
      final row = _txMapValue(item)!;
      final hash = row['txid'] as String;
      final confirmations = row['confirmations'] as int;
      if (!_utxoHistoryHash.hasMatch(hash) || confirmations < 0) {
        throw const FormatException('Invalid DASH history transaction');
      }
      final outputs = [
        for (final output in row['vout'] as List)
          Output(
            _dashAtomic(output['value']),
            output['scriptPubKey']['hex'] as String?,
            (output['scriptPubKey']['addresses'] as List?)?.cast<String>(),
          ),
      ];
      final at = (row['blocktime'] ?? row['time']) as int?;
      return BtcTranDetail(
        row['blockhash'] as String?,
        row['blockheight'] as int? ?? -1,
        hash,
        null,
        outputs.fold(0, (total, output) => total + output.value),
        _dashAtomic(row['fees'] ?? 0),
        at == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(
                at * 1000,
                isUtc: true,
              ).toIso8601String(),
        confirmations,
        [
          for (final input in row['vin'] as List)
            Input(
              input['txid'] as String? ?? '',
              input['vout'] as int? ?? -1,
              input['scriptSig']?['hex'] as String?,
              (input['valueSat'] as int?) ?? _dashAtomic(input['value'] ?? 0),
              [if (input['addr'] case final String address) address],
            ),
        ],
        outputs,
      );
    }).toList();
  }

  int _dashAtomic(Object? value) {
    final sats = Decimal.parse(value.toString()) * Decimal.fromInt(100000000);
    final integer = sats.toBigInt();
    if (sats < Decimal.zero || Decimal.fromBigInt(integer) != sats) {
      throw const FormatException('Invalid DASH amount');
    }
    return integer.toInt();
  }

  Future<dynamic> _utxoHistoryGet(String url) async {
    final response = await _utxoFetch(
      url,
      method: 'GET',
      timeout: _kProxyExplorerTimeout,
    );
    if (response.statusCode != 200) {
      throw UtxoProviderException.fromHttp('UTXO history', response);
    }
    return decodeBody(response.data);
  }
}

final _utxoHistoryHash = RegExp(r'^[0-9a-f]{64}$');
