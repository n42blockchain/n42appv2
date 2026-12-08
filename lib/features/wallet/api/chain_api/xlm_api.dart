import 'dart:convert';

import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/core/network/request_url.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

import '../../utils/stellar/spendable_balance.dart';

/// Stellar (XLM) — Horizon REST API
class XlmApi {
  final Future<dynamic> Function(
    String url,
    Map<String, String> body, {
    required Map<String, dynamic> header,
    required bool enableRetry,
  })?
  _submit;

  final Future<HttpStatusResult> Function(
    String url,
    Map<String, String> header,
  )?
  _lookup;

  XlmApi({
    Future<HttpStatusResult> Function(String url, Map<String, String> header)?
    lookup,
    Future<dynamic> Function(
      String url,
      Map<String, String> body, {
      required Map<String, dynamic> header,
      required bool enableRetry,
    })?
    submit,
  }) : _submit = submit,
       _lookup = lookup;

  static const _coinType = CoinType.XLM;
  static const _header = {'Content-Type': 'application/json'};

  String _base(bool isTest) =>
      RequestUrl().getUrl2(_coinType.name, 'rpc', isTest: isTest);

  static MessageModel _err(dynamic e) => MessageModel.error()..data = e;

  /// 获取账户信息（余额 + sequence number）。
  ///
  /// Horizon answers 404 for an unfunded account. Return a synthetic empty
  /// account then, so the send page can show a zero balance instead of
  /// treating a normal unfunded state as a load failure. Real transport
  /// errors still return an error.
  Future<MessageModel> getAccount(String address, {bool isTest = false}) async {
    try {
      final response = await lookup('/accounts/$address', isTest: isTest);
      final status = response.statusCode;
      if (status == 404) {
        return MessageModel()
          ..data = <String, dynamic>{
            'account_id': address,
            'sequence': '0',
            'subentry_count': 0,
            'num_sponsoring': 0,
            'num_sponsored': 0,
            'balances': <dynamic>[
              <String, dynamic>{
                'asset_type': 'native',
                'balance': '0.0000000',
                'selling_liabilities': '0.0000000',
              },
            ],
          };
      }
      if (status == null || status < 200 || status >= 300) {
        return _err('Stellar account lookup failed');
      }
      final data = response.jsonObject;
      if (data == null) return _err('Invalid Stellar account response');
      return MessageModel()..data = data;
    } catch (e) {
      return _err(e);
    }
  }

  /// Native XLM balance in stroops (1 XLM = 10^7 stroops).
  ///
  /// Horizon answers 404 for an unfunded account; that is a valid zero
  /// balance, not a failed read. Any other unsuccessful or malformed response
  /// returns an error so the caller never mistakes it for a zero balance.
  Future<MessageModel> getBalance(String address, {bool isTest = false}) async {
    try {
      final response = await lookup('/accounts/$address', isTest: isTest);
      final status = response.statusCode;
      if (status == 404) return MessageModel()..data = BigInt.zero;
      if (status == null || status < 200 || status >= 300) {
        return _err('Stellar account lookup failed');
      }
      final body = response.jsonObject;
      final balances = body?['balances'];
      if (balances is! List) {
        return _err('Invalid Stellar account response');
      }
      final native = balances
          .where((entry) => entry is Map && entry['asset_type'] == 'native')
          .toList();
      if (native.length != 1) {
        return _err('Missing or duplicate native Stellar balance');
      }
      final raw = native.single['balance'];
      final text = raw is String ? raw : raw?.toString();
      return MessageModel()..data = StellarSpendableBalance.stroops(text);
    } on FormatException catch (error) {
      return _err(error.message);
    } catch (error) {
      return _err(error);
    }
  }

  /// 广播已签名交易（XDR 格式，form-data tx= 字段）
  Future<MessageModel> sendTransaction(
    String txXdr, {
    bool isTest = false,
  }) async {
    try {
      // Preserve the exact signed envelope. Reject altered/noncanonical base64
      // before transport; full XDR/signature validation belongs to the signer.
      if (txXdr.isEmpty || base64Encode(base64Decode(txXdr)) != txXdr) {
        return _err('Invalid signed Stellar transaction encoding');
      }
      final url = '${_base(isTest)}/transactions';
      final body = {'tx': txXdr};
      final header = <String, dynamic>{
        'content-type': 'application/x-www-form-urlencoded',
      };
      final dynamic raw = _submit != null
          ? await _submit(url, body, header: header, enableRetry: false)
          : await BaseApi.requestEmptyH.requestWithStatus(
              url,
              method: 'POST',
              data: body,
              header: header,
            );
      final response = raw is HttpStatusResult
          ? raw
          : HttpStatusResult(200, raw);
      final status = response.statusCode;
      if (status == 400) {
        // Horizon answers 400 only after stellar-core refused the envelope
        // (or it failed in a ledger): it was not and will not be applied.
        final problem = response.jsonObject;
        final type = problem?['type'];
        if (problem != null &&
            problem['status'] == 400 &&
            type is String &&
            (type.endsWith('/transaction_failed') ||
                type.endsWith('/transaction_malformed'))) {
          return _err(BroadcastRejected(_rejectionReason(problem)));
        }
      }
      if (status == null || status < 200 || status > 202) {
        return _err('Stellar submission status is unknown');
      }
      final data = response.jsonObject;
      if (data == null ||
          data['successful'] != true ||
          data['hash'] is! String ||
          !RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(data['hash'] as String)) {
        return _err('Invalid Stellar submission response; status is unknown');
      }
      return MessageModel()..data = data;
    } catch (e) {
      return _err(e);
    }
  }

  static String _rejectionReason(Map<String, dynamic> problem) {
    final extras = problem['extras'];
    final codes = extras is Map ? extras['result_codes'] : null;
    if (codes is Map) {
      final tx = codes['transaction'];
      final ops = codes['operations'];
      final parts = [
        if (tx is String) tx,
        if (ops is List) ...ops.whereType<String>(),
      ];
      if (parts.isNotEmpty)
        return 'Stellar rejected the transaction: ${parts.join(', ')}';
    }
    return 'Stellar rejected the transaction';
  }

  /// Single GET that exposes the HTTP status (no retry, no error mapping) so
  /// a definite 404 can be told apart from a transport failure.
  Future<HttpStatusResult> lookup(String path, {required bool isTest}) {
    final url = '${_base(isTest)}$path';
    if (_lookup != null) return _lookup(url, _header);
    return BaseApi.requestEmptyH.requestWithStatus(
      url,
      method: 'GET',
      header: _header,
      timeout: const Duration(seconds: 15),
    );
  }

  /// 查询交易状态
  Future<MessageModel> getTransaction(
    String txHash, {
    bool isTest = false,
  }) async {
    try {
      final data = await BaseApi.requestEmptyH.get(
        '${_base(isTest)}/transactions/$txHash',
        params: {},
        defaultReturn: false,
        header: _header,
      );
      return MessageModel()..data = data;
    } catch (e) {
      return _err(e);
    }
  }

  /// 获取账户近期交易记录
  Future<MessageModel> getAccountTransactions(
    String address, {
    int limit = 10,
    bool isTest = false,
  }) async {
    try {
      final data = await BaseApi.requestEmptyH.get(
        '${_base(isTest)}/accounts/$address/transactions',
        params: {'limit': limit, 'order': 'desc'},
        defaultReturn: false,
        header: _header,
      );
      return MessageModel()..data = data;
    } catch (e) {
      return _err(e);
    }
  }

  /// 获取最新账本（用于费率估算）
  Future<MessageModel> getLatestLedger({bool isTest = false}) async {
    try {
      final data = await BaseApi.requestEmptyH.get(
        '${_base(isTest)}/ledgers',
        params: {'order': 'desc', 'limit': 1},
        defaultReturn: false,
        header: _header,
      );
      return MessageModel()..data = data;
    } catch (e) {
      return _err(e);
    }
  }

  /// 获取费率统计（base_fee_in_stroops）
  Future<MessageModel> getFeeStats({bool isTest = false}) async {
    try {
      final data = await BaseApi.requestEmptyH.get(
        '${_base(isTest)}/fee_stats',
        params: {},
        defaultReturn: false,
        header: _header,
      );
      return MessageModel()..data = data;
    } catch (e) {
      return _err(e);
    }
  }
}
