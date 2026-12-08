import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

/// Read-only lookup on the same fixed network origins used by EgldSender.
class EgldApi {
  final Future<dynamic> Function(String url) _get;
  final Future<HttpStatusResult> Function(String url)? _lookup;
  EgldApi({
    Future<dynamic> Function(String url)? get,
    Future<HttpStatusResult> Function(String url)? lookup,
  }) : _get = get ?? _request,
       _lookup = lookup;

  static const _header = {'Content-Type': 'application/json'};

  static Future<dynamic> _request(String url) => BaseApi.requestEmptyH.get(
    url,
    params: {},
    defaultReturn: false,
    header: _header,
  );

  static String _origin(bool isTest) => isTest
      ? 'https://testnet-api.multiversx.com'
      : 'https://api.multiversx.com';

  /// MultiversX native balance. The API returns `balance` as a planck string
  /// (EGLD has 18 decimals), matching the BigInt convention used elsewhere.
  /// Returns an error MessageModel on a malformed or failed response so the
  /// caller never mistakes a failed read for a zero balance.
  Future<MessageModel> getBalance(
    String address, {
    required bool isTest,
  }) async {
    try {
      final data = await _get('${_origin(isTest)}/accounts/$address');
      if (data is! Map || data['balance'] == null) {
        return MessageModel.error()..data = 'Invalid account response';
      }
      final balance = BigInt.tryParse(data['balance'].toString());
      if (balance == null) {
        return MessageModel.error()..data = 'Invalid balance value';
      }
      return MessageModel()..data = balance;
    } catch (e) {
      return MessageModel.error()..data = e.toString();
    }
  }

  Future<dynamic> getTransaction(String hash, {required bool isTest}) {
    if (hash.length != 64 || !RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(hash)) {
      throw const FormatException('Invalid MultiversX transaction hash');
    }
    return _get('${_origin(isTest)}/transactions/${hash.toLowerCase()}');
  }

  /// Single GET that exposes the HTTP status (no retry, no error mapping) so
  /// a definite 404 can be told apart from a transport failure.
  Future<HttpStatusResult> lookup(String path, {required bool isTest}) {
    final url = '${_origin(isTest)}$path';
    if (_lookup != null) return _lookup(url);
    return BaseApi.requestEmptyH.requestWithStatus(
      url,
      method: 'GET',
      header: _header,
      timeout: const Duration(seconds: 15),
    );
  }
}
