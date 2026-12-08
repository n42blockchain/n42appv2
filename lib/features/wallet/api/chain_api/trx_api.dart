import 'dart:convert';
import 'dart:typed_data';

import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/core/config/proxy_config.dart';
import 'package:n42_wallet/core/utils/message_model_bridge.dart';
import 'package:n42_wallet/core/utils/result.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/core/network/base_http.dart';
import 'package:n42_wallet/core/network/request_url.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';
import 'package:web3dart/web3dart.dart';
import 'package:fast_base58/fast_base58.dart';

const String _kTronProApiKey = String.fromEnvironment(
  'TRON_PRO_API_KEY',
  defaultValue: '',
);
const Duration _kProxyReadTimeout = Duration(seconds: 4);
const Duration _kProxyWriteTimeout = Duration(seconds: 6);

typedef TrxBroadcastRequest = Future<HttpStatusResult> Function(
  String url,
  Map<String, dynamic> body,
  Map<String, String> headers,
);

class TrxApi {
  final TrxBroadcastRequest? broadcastRequest;
  late String url;
  late Map<String, String> header;

  TrxApi({this.broadcastRequest}) {
    url = '';
    header = {
      'content-type': 'application/json',
      if (_kTronProApiKey.isNotEmpty) 'TRON-PRO-API-KEY': _kTronProApiKey,
    };
  }

  /// Helper: call baseRPCEth and convert hex result to BigInt
  Future<MessageModel> _rpcHexResult(
    String method,
    List<dynamic> params, {
    bool? isTest,
  }) async {
    final result = await baseRPCEth(method, params, isTest: isTest);
    final mm = resultToMessageModel(result);
    if (!mm.error) {
      final raw = mm.data;
      if (raw is! String || !RegExp(r'^0x[0-9a-fA-F]+$').hasMatch(raw)) {
        return MessageModel.error()..data = 'Invalid TRON hex quantity';
      }
      mm.data = BigInt.parse(raw.substring(2), radix: 16);
    }
    return mm;
  }

  //获取余额
  Future<MessageModel> getBalanceTrx(
    String address,
    String contract, {
    bool isTest = false,
  }) async {
    address = getAddressTron(address);
    if (contract == '') {
      return _rpcHexResult('eth_getBalance', [
        '0x$address',
        'latest',
      ], isTest: isTest);
    }
    contract = getAddressTron(contract);
    final addr = strip0x(address);
    return _rpcHexResult('eth_call', [
      {
        'from': '0x$address',
        'to': '0x$contract',
        'data': '0x70a08231000000000000000000000000$addr',
      },
      'latest',
    ], isTest: isTest);
  }

  Future<MessageModel> getGasPriceTrx({bool isTest = false}) async {
    return _rpcHexResult('eth_gasPrice', [], isTest: isTest);
  }

  Future<MessageModel> getTransactionReceipt(
    String txHash, {
    required bool isTest,
  }) async {
    final hash = _normalizedTxHash(txHash);
    if (hash == null) {
      return MessageModel.error()..data = 'Invalid TRON transaction hash';
    }
    final reply = resultToMessageModel(
      await baseRPCEth('eth_getTransactionReceipt', [
        '0x$hash',
      ], isTest: isTest),
    );
    final receipt = reply.data;
    if (!reply.error &&
        receipt != null &&
        (receipt is! Map ||
            _normalizedTxHash(receipt['transactionHash']) != hash)) {
      return MessageModel.error()..data = 'Unexpected TRON transaction receipt';
    }
    return reply;
  }

  static String? _normalizedTxHash(Object? value) {
    if (value is! String) return null;
    final hash = value.toLowerCase();
    final bare = hash.startsWith('0x') ? hash.substring(2) : hash;
    return RegExp(r'^[a-f0-9]{64}$').hasMatch(bare) ? bare : null;
  }

  Future<MessageModel> getGasEstimateTrx(
    String from,
    String to,
    BigInt gasPrice,
    BigInt value,
    BigInt gas, {
    String contract = '',
    bool isTest = false,
  }) async {
    from = getAddressTron(from);
    to = getAddressTron(to);

    final Map<String, dynamic> params;
    if (contract == '') {
      params = {
        'from': from,
        'to': to,
        'gasPrice': '0x${gasPrice.toRadixString(16)}',
        'gas': '0x${gas.toRadixString(16)}',
        'value': '0x${value.toRadixString(16)}',
      };
    } else {
      contract = getAddressTron(contract);
      final selector = bytesToHex(keccakAscii('transfer(address,uint256)'))
          .substring(0, 8)
          .toLowerCase();
      final valueHex = bytesToHex(padUint8ListTo32(unsignedIntToBytes(value)));
      params = {
        'from': '0x$from',
        'to': '0x$contract',
        'gasPrice': '0x${gasPrice.toRadixString(16)}',
        'gas': '0x${gas.toRadixString(16)}',
        'data': '0x${selector}0000000000000000000000$to$valueHex',
      };
    }
    return _rpcHexResult('eth_estimateGas', [params], isTest: isTest);
  }

  //获取最新块信息
  Future<MessageModel> getBlockNowTrx({bool isTest = false}) async {
    final proxyUrl = ProxyConfig.trxPath('wallet/getnowblock', isTest: isTest);
    try {
      final proxyData = await BaseApi.requestEmptyH.post(
        proxyUrl,
        params: {},
        header: ProxyConfig.mergeAuthHeaders(proxyUrl, header),
        timeout: _kProxyReadTimeout,
      );
      if (proxyData['block_header'] != null) {
        return MessageModel()..data = proxyData['block_header'];
      }
    } catch (e) {
      // Fall back to direct TronGrid when proxy is unavailable.
      AppLogger.w('TrxApi', 'getBlockNowTrx proxy error: $e');
    }

    try {
      final urlStr = RequestUrl().getUrl2(
        CoinType.TRX.name,
        'rpc',
        isTest: isTest,
      );
      final data = await BaseApi.requestEmptyH.post(
        '$urlStr/wallet/getnowblock',
        params: {},
        header: header,
      );
      if (data['block_header'] == null) {
        return MessageModel.error()..data = data['message'];
      }
      return MessageModel()..data = data['block_header'];
    } catch (e) {
      return MessageModel.error()..data = e;
    }
  }

  Future<MessageModel> createTransaction(
    String fromAddress,
    String toAddress,
    int amount, {
    bool isTest = false,
  }) async {
    final proxyUrl = ProxyConfig.trxPath(
      'wallet/createtransaction',
      isTest: isTest,
    );
    final requestBody = {
      'owner_address': fromAddress,
      'to_address': toAddress,
      'amount': amount,
      'visible': true,
    };

    try {
      final proxyData = await BaseApi.requestEmptyH.post(
        proxyUrl,
        params: {},
        data: requestBody,
        header: ProxyConfig.mergeAuthHeaders(proxyUrl, header),
        timeout: _kProxyWriteTimeout,
      );
      final txid = proxyData['txid']?.toString() ?? '';
      if (proxyData['result'] != false && txid.isNotEmpty) {
        return MessageModel()..data = txid;
      }
    } catch (e) {
      // Fall back to direct TronGrid when proxy is unavailable.
      AppLogger.w('TrxApi', 'createTransaction proxy error: $e');
    }

    try {
      final apiUrl = RequestUrl().getUrl2(
        CoinType.TRX.name,
        'api',
        isTest: isTest,
      );
      final rData = await BaseApi.requestEmptyH.post(
        '$apiUrl/wallet/createtransaction',
        params: {},
        data: requestBody,
      );
      if (rData['result'] == false) {
        return MessageModel()
          ..error = true
          ..data = rData['message'];
      }
      return MessageModel()..data = rData['txid'];
    } catch (e) {
      return MessageModel.error()..data = e.toString();
    }
  }

  /// Submit only once. An unreachable proxy or an unreadable response can
  /// follow a successful submission, so a different endpoint is unsafe.
  Future<MessageModel> sendTxTrx(String signStr, {bool isTest = false}) async {
    final Object? decoded;
    try {
      decoded = jsonDecode(signStr);
    } on FormatException {
      return MessageModel.error()..data = 'Invalid TRON transaction data';
    }
    if (decoded is! Map<String, dynamic>) {
      return MessageModel.error()..data = 'Invalid TRON transaction data';
    }

    final proxyUrl = ProxyConfig.trxPath(
      'wallet/broadcasttransaction',
      isTest: isTest,
    );
    final expectedHash = _normalizedTxHash(decoded['txID'] ?? decoded['txid']);
    final headers = ProxyConfig.mergeAuthHeaders(proxyUrl, header);
    final request = broadcastRequest;
    final response = request == null
        ? await BaseApi.requestEmptyH.requestWithStatus(
            proxyUrl,
            method: 'POST',
            data: decoded,
            header: headers,
            timeout: _kProxyWriteTimeout,
          )
        : await request(proxyUrl, decoded, headers);
    final body = response.jsonObject;
    if (response.statusCode != 200 || body == null) {
      return MessageModel.error()..data = 'TRON broadcast outcome is unknown';
    }

    final rejection = trxBroadcastError(body);
    if (rejection != null) return MessageModel.error()..data = rejection;
    final duplicate = _isDuplicateBroadcast(body['code']?.toString());
    final returnedHash = _normalizedTxHash(body['txid'] ?? body['txID']);
    final txid = returnedHash ?? (duplicate ? expectedHash : null);
    if ((body['result'] != true && !duplicate) ||
        txid == null ||
        (expectedHash != null && txid != expectedHash)) {
      return MessageModel.error()..data = 'TRON broadcast outcome is unknown';
    }
    return MessageModel()..data = txid;
  }

  /// Returns a human-readable error string when a TRON broadcast response
  /// signals rejection, or null on success. TRON's broadcasttransaction
  /// returns `{result:true, txid}` on success; on rejection it returns an
  /// error `code` (SIGERROR, BANDWIDTH_ERROR, TAPOS_ERROR,
  /// DUP_TRANSACTION_ERROR, CONTRACT_VALIDATE_ERROR, ...) and often still
  /// echoes a `txid`, so a bare txid check reports false success.
  static String? trxBroadcastError(dynamic data) {
    if (data is! Map) return 'Invalid TRX broadcast response';
    final code = data['code']?.toString();
    // A duplicate is not a failure: the transaction is already on chain, which
    // means an earlier broadcast of this exact signed payload succeeded. This
    // is reached whenever the first attempt times out after the node accepted
    // it and the retry re-submits. Reporting failure here pushes the user to
    // send a new transaction with a new txID - turning a harmless retry into
    // an actual double spend.
    if (_isDuplicateBroadcast(code)) return null;
    if (data['result'] == false || data['result'] == 'false') {
      return _trxErrorText(data) ?? 'TRX broadcast rejected';
    }
    if (code != null && code.isNotEmpty && code != 'SUCCESS') {
      return _trxErrorText(data) ?? code;
    }
    return null;
  }

  static bool _isDuplicateBroadcast(String? code) {
    if (code == null) return false;
    final normalized = code.trim().toUpperCase();
    return normalized == 'DUP_TRANSACTION_ERROR' ||
        normalized == 'DUPLICATE_TRANSACTION_ERROR';
  }

  static String? _trxErrorText(Map data) {
    final raw = (data['message'] ?? data['Error'] ?? data['code'])?.toString();
    if (raw == null || raw.isEmpty) return null;
    // TRON often hex-encodes the human message; decode when it looks like hex.
    final hex = raw.startsWith('0x') ? raw.substring(2) : raw;
    if (hex.isNotEmpty &&
        hex.length.isEven &&
        RegExp(r'^[0-9a-fA-F]+$').hasMatch(hex)) {
      try {
        final bytes = <int>[];
        for (var i = 0; i < hex.length; i += 2) {
          bytes.add(int.parse(hex.substring(i, i + 2), radix: 16));
        }
        final decoded = utf8.decode(bytes, allowMalformed: true);
        if (decoded.trim().isNotEmpty) return decoded;
      } catch (_) {
        // Fall back to the raw string below.
      }
    }
    return raw;
  }

  Future<Result<dynamic, AppError>> baseRPCEth(
    String method,
    dynamic value, {
    bool? isTest,
    bool enableRetry = true,
  }) async {
    final postData = {
      'jsonrpc': '2.0',
      'method': method,
      'params': value,
      'id': AppGlobals.nextId,
    };
    final proxyUrl = ProxyConfig.trxPath('jsonrpc', isTest: isTest ?? false);

    try {
      final data = await BaseApi.requestEmptyH.post(
        proxyUrl,
        params: {},
        data: postData,
        header: ProxyConfig.mergeAuthHeaders(proxyUrl, header),
        enableRetry: enableRetry,
        timeout: _kProxyReadTimeout,
      );
      if (data is Map &&
          data.containsKey('result') &&
          !data.containsKey('error')) {
        return Result.success(data['result']);
      }
    } catch (e) {
      // Fall back to direct TronGrid when proxy is unavailable.
      AppLogger.w('TrxApi', 'baseRPCEth proxy error: $e');
    }

    try {
      final urlStr =
          '${RequestUrl().getUrl2("TRX", "rpc", isTest: isTest)}/jsonrpc';
      final data = await BaseApi.requestEmptyH.post(
        urlStr,
        params: {},
        data: postData,
        header: header,
        enableRetry: enableRetry,
      );
      if (data is! Map) {
        return Result.failure(AppError.blockchain('Invalid TRON RPC response'));
      }
      if (data.containsKey('error')) {
        final errorMsg = data['error'] is Map
            ? (data['error']['message']?.toString() ?? 'RPC error')
            : data['error']?.toString() ?? 'RPC error';
        return Result.failure(
          AppError.blockchain(
            errorMsg,
            code: 'TRX_RPC_ERROR',
            originalError: data['error'],
          ),
        );
      }
      if (!data.containsKey('result')) {
        return Result.failure(AppError.blockchain('Missing TRON RPC result'));
      }
      return Result.success(data['result']);
    } catch (e, st) {
      return Result.failure(
        AppError.network(e.toString(), originalError: e, stackTrace: st),
      );
    }
  }

  String getAddressTron(String address) {
    final decodeStr = Base58Decode(address);
    final hexAddress = bytesToHex(Uint8List.fromList(decodeStr));
    return '41${hexAddress.substring(2, 42).toLowerCase()}';
  }
}
