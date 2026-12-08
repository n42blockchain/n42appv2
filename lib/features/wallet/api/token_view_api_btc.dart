part of 'token_view_api.dart';

/// App-side UTXO index fallback. Backend vipapi remains the last resort so a
/// provider outage degrades to the previous behaviour instead of a hard fail.
final UtxoProviderRegistry _utxoRegistry = UtxoProviderRegistry();

// ── Bitcoin (BTC) ──────────────────────────────────────────────────────────

extension TokenViewApiBtc on TokenViewApi {
  /// 获取 BTC 类 gasifee 等级数据
  Future<MessageModel> getGasFeeBtc({bool isTest = false}) async {
    try {
      if (isTest) {
        return await BtcApi(test: isTest).getGasfee();
      }
      final a = await BaseApi.requestEmptyH.get(
        '${url}v1/blockchain/fee/byte',
        params: {},
        header: header,
      );
      final mm = MessageModel();
      if (a['code'] == 200) {
        mm.data = a['data'];
      } else {
        mm.error = true;
        mm.data = errorMessage(a['code']);
      }
      return mm;
    } catch (e) {
      return MessageModel.error()..data = e.toString();
    }
  }

  /// Fee rate (sat/vB) for a Bitcoin-family coin.
  ///
  /// - BTC: the existing fee endpoint.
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
    if (_utxoRegistry.supports(coinType)) {
      try {
        final sat = await _utxoRegistry.getBalance(coinType, address);
        return MessageModel()..data = returnDouble ? sat.toDouble() / 1e8 : sat;
      } on UtxoProviderException {
        // Fall through to the original backend path.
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
    if (!isTest && _utxoRegistry.supports(coinType)) {
      try {
        final utxos = await _utxoRegistry.getUtxos(
          coinType,
          address,
          page: pageNum,
          pageSize: pageSize,
        );
        return MessageModel()..data = utxos;
      } on UtxoProviderException {
        // Fall through to the original backend path.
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
    if (_utxoRegistry.supports(coinType)) {
      try {
        final txs = await _utxoRegistry.getTxList(
          coinType,
          address,
          page: pageNum,
          pageSize: pageSize,
        );
        return MessageModel()..data = txs;
      } on UtxoProviderException {
        // Fall through to the original backend path.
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
    if (!isTest && _utxoRegistry.supports(coinType)) {
      try {
        final txid = await _utxoRegistry.broadcast(coinType, signHash);
        return MessageModel()..data = txid;
      } on UtxoProviderException catch (e) {
        // A broadcast with an unknown outcome must never be retried against
        // another endpoint: the tx may already be on chain.
        if (e.unknownOutcome) return MessageModel.error()..data = e.message;
        // Definite rejection is safe to retry on the backend.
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
