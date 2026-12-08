part of 'token_view_api.dart';

final UtxoProviderRegistry _sharedUtxoRegistry = UtxoProviderRegistry();

bool _usesIndependentUtxo(String coinType) => const {
  'BTC',
  'DOGE',
  'LTC',
  'DASH',
  'BCH',
}.contains(coinType.toUpperCase());

// ── Bitcoin (BTC) ──────────────────────────────────────────────────────────

extension TokenViewApiBtc on TokenViewApi {
  /// Current BTC fee estimate in satoshis per virtual byte.
  Future<MessageModel> getGasFeeBtc({bool isTest = false}) async {
    if (isTest) return BtcApi(test: true).getGasfee();
    final result = await _utxoFetch(
      '${EsploraProvider.bitcoinMainnetBaseUrl}/v1/fees/recommended',
      method: 'GET',
      timeout: const Duration(seconds: 10),
    );
    final rate = result.jsonObject?['halfHourFee'];
    if (result.statusCode == 200 && rate is int && rate > 0) {
      return MessageModel()..data = rate;
    }
    return MessageModel.error()..data = 'BTC fee estimate unavailable';
  }

  Future<MessageModel> _getIndependentUtxoConfirmations(
    String coinType,
    String txHash,
  ) async {
    final hash = txHash.toLowerCase();
    final coin = coinType.toUpperCase();
    final response = MessageModel.error()
      ..data = '$coin confirmations unavailable';
    if (!RegExp(r'^[0-9a-f]{64}$').hasMatch(hash)) return response;
    const timeout = Duration(seconds: 10);

    if (coin == 'BCH') {
      try {
        final count = await BchProvider(fetch: _utxoFetch)
            .getConfirmations(hash);
        return MessageModel()..data = count;
      } on UtxoProviderException catch (error) {
        return response..data = error.message;
      }
    }

    if (coin == 'DOGE' || coin == 'DASH') {
      final isDash = coin == 'DASH';
      final url = isDash
          ? '${DashInsightProvider.baseUrl}/tx/$hash'
          : '${DogeProvider.blockCypherBaseUrl}/txs/$hash?limit=1';
      final result = await _utxoFetch(url, method: 'GET', timeout: timeout);
      final tx = result.jsonObject;
      final confirmations = tx?['confirmations'];
      if (result.statusCode == 200 &&
          tx?[isDash ? 'txid' : 'hash'] == hash &&
          confirmations is int &&
          confirmations >= 0) {
        return MessageModel()..data = confirmations;
      }
      return response;
    }

    final base = coin == 'LTC'
        ? 'https://litecoinspace.org/api'
        : EsploraProvider.bitcoinMainnetBaseUrl;
    final result = await _utxoFetch(
      '$base/tx/$hash/status',
      method: 'GET',
      timeout: timeout,
    );
    if (result.statusCode != 200) return response;
    final status = result.jsonObject;
    if (status?['confirmed'] == false) return MessageModel()..data = 0;
    final height = status?['block_height'];
    if (status?['confirmed'] != true || height is! int || height <= 0) {
      return response;
    }
    final tipResult = await _utxoFetch(
      '$base/blocks/tip/height',
      method: 'GET',
      timeout: timeout,
    );
    final tip = int.tryParse(tipResult.data.toString().trim());
    if (tipResult.statusCode != 200 || tip == null || tip < height) {
      return response;
    }
    return MessageModel()..data = tip - height + 1;
  }

  /// Fee rate (sat/vB) for a Bitcoin-family coin.
  ///
  /// - BTC: the mempool fee estimate.
  /// - LTC: litecoinspace.org (mempool-based) `halfHourFee`; the static rate
  ///   is the fallback.
  /// - BCH / DOGE / DASH: static rates. Public estimators for these chains
  ///   (e.g. BlockCypher) overshoot by 2–40× while blocks are rarely full, and
  ///   the static values already clear each network's relay minimum.
  ///
  /// Never fails: on any error the static rate from [getCoinGas] is returned.
  Future<int> getUtxoFeeRate(String coinType, {bool isTest = false}) async {
    final fallback = getCoinGas(coinType);
    try {
      if (coinType == CoinType.BTC.name) {
        final mm = await getGasFeeBtc(isTest: isTest);
        final rate = mm.error ? null : mm.data;
        return rate is int && rate > 0 ? rate : fallback;
      }
      if (coinType == CoinType.LTC.name && !isTest) {
        final data = await BaseApi.requestEmptyH.get(
          'https://litecoinspace.org/api/v1/fees/recommended',
          params: {},
        );
        final rate = data is Map ? data['halfHourFee'] : null;
        // Clamp to a sane window so a bad response cannot strand or overpay.
        if (rate is int && rate >= 1 && rate <= 500) return rate;
      }
    } catch (_) {}
    return fallback;
  }

  /// 获取 BTC 类余额
  Future<MessageModel> getBalanceBtc(
    String coinType,
    String address, {
    bool returnDouble = false,
  }) async {
    // App-side index first for chains whose backend vipapi is unavailable.
    if (_usesIndependentUtxo(coinType) || _utxoRegistry.supports(coinType)) {
      try {
        final sat = await _utxoRegistry.getBalance(
          coinType.toUpperCase(),
          address,
        );
        return MessageModel()..data = returnDouble ? sat.toDouble() / 1e8 : sat;
      } on UtxoProviderException catch (error) {
        if (_usesIndependentUtxo(coinType)) {
          return MessageModel.error()..data = error.message;
        }
      }
    }
    try {
      final a = await BaseApi.requestEmptyH.get(
        '${url}v1/vipapi/account/balance?coin=${coinType.toLowerCase()}&addr=$address',
        params: {},
        header: header,
      );
      final mm = MessageModel();
      if (a['code'] == 200) {
        mm.data = returnDouble
            ? double.parse(a['data'].toString())
            : ethToWeiString(a['data'].toString(), 8);
      } else {
        mm.error = true;
        mm.data = errorMessage(a['code']);
      }
      return mm;
    } catch (e) {
      return MessageModel.error()..data = e.toString();
    }
  }

  /// 获取 BTC 类 UTXO 列表
  Future<MessageModel> getUTXOBtc(
    String coinType,
    String address, {
    int pageSize = 100,
    int pageNum = 1,
    bool isTest = false,
  }) async {
    if (!isTest &&
        (_usesIndependentUtxo(coinType) || _utxoRegistry.supports(coinType))) {
      try {
        final utxos = await _utxoRegistry.getUtxos(
          coinType.toUpperCase(),
          address,
          page: pageNum,
          pageSize: pageSize,
        );
        return MessageModel()..data = utxos;
      } on UtxoProviderException catch (error) {
        if (_usesIndependentUtxo(coinType)) {
          return MessageModel.error()..data = error.message;
        }
      }
    }
    try {
      if (isTest) {
        return await BtcApi(test: isTest).getUtxos(address);
      }
      final a = await BaseApi.requestEmptyH.get(
        '${url}v1/vipapi/utxo/tx/list?coin=${coinType.toLowerCase()}&addr=$address&page=$pageNum&page_size=$pageSize',
        params: {},
        header: header,
      );
      final mm = MessageModel.error();
      if (a['code'] == 200) {
        mm.error = false;
        mm.data = a['data'];
      } else if (a['code'] == 404) {
        mm.error = false;
        mm.data = [];
      } else {
        mm.data = errorMessage(a['code']);
      }
      return mm;
    } catch (e) {
      return MessageModel.error()..data = e.toString();
    }
  }

  /// 获取 BTC 类交易记录
  Future<MessageModel> getTxListBtc(
    String coinType,
    String address, {
    int pageSize = 20,
    int pageNum = 1,
  }) async {
    if (_usesIndependentUtxo(coinType) || _utxoRegistry.supports(coinType)) {
      try {
        final txs = await _utxoRegistry.getTxList(
          coinType.toUpperCase(),
          address,
          page: pageNum,
          pageSize: pageSize,
        );
        return MessageModel()..data = txs;
      } on UtxoProviderException catch (error) {
        if (_usesIndependentUtxo(coinType)) {
          return MessageModel.error()..data = error.message;
        }
      }
    }
    try {
      final a = await BaseApi.requestEmptyH.get(
        '${url}v1/vipapi/address/tx/list?coin=${coinType.toLowerCase()}&addr=$address&page=$pageNum&page_size=$pageSize',
        params: {},
        header: header,
      );
      final mm = MessageModel.error();
      if (a['code'] == 200) {
        mm.error = false;
        mm.data = a['data'];
      } else if (a['code'] == 404) {
        mm.error = false;
        mm.data = [];
      } else {
        mm.data = errorMessage(a['code']);
      }
      return mm;
    } catch (e) {
      return MessageModel.error()..data = e.toString();
    }
  }

  /// 广播交易（BTC 类）
  Future<MessageModel> sendTxBtc(
    String coinType,
    String signHash, {
    bool isTest = false,
  }) async {
    if (!isTest &&
        (_usesIndependentUtxo(coinType) || _utxoRegistry.supports(coinType))) {
      try {
        final txid = await _utxoRegistry.broadcast(
          coinType.toUpperCase(),
          signHash,
        );
        return MessageModel()..data = txid;
      } on UtxoProviderException catch (e) {
        // A broadcast with an unknown outcome must never be retried against
        // another endpoint: the tx may already be on chain.
        if (e.unknownOutcome || _usesIndependentUtxo(coinType)) {
          return MessageModel.error()..data = e.message;
        }
      }
    }
    try {
      if (isTest) {
        return await BtcApi(test: isTest).sendTxHttp(signHash);
      }
      final params = {'coin': coinType.toLowerCase(), 'tx_hash': signHash};
      final a = await BaseApi.requestEmptyH.post(
        '${url}v1/vipapi/onchainwallet/rawtransaction',
        params: params,
        data: params,
        header: header,
      );
      final mm = MessageModel.error();
      if (a['code'] == 200) {
        mm.error = false;
        mm.data = a['data'];
      } else {
        mm.data = errorMessage(a['code']);
      }
      return mm;
    } catch (e) {
      return MessageModel.error()..data = e.toString();
    }
  }
}
