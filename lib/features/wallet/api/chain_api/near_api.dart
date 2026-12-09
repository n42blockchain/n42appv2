import 'dart:convert';

import 'near_rpc_provider.dart';
import 'near_transaction_hash.dart';

import 'package:fast_base58/fast_base58.dart';
import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

/// NEAR Protocol API
class NearApi {
  // Conservative reserve, not the exact gas burned by a native transfer.
  static final transferGasReserve = BigInt.from(300000000000000);
  final bool isTest;

  /// Single-endpoint transport, kept for injection-based tests. When set, all
  /// RPC reads use it verbatim (the caller is emulating one specific node).
  final Future<dynamic> Function(String, Map<String, dynamic>)? request;

  /// Multi-endpoint provider used in production. Falls back between free
  /// public RPCs so one slow/dead node cannot break the transfer screen.
  final NearRpcProvider rpcProvider;
  late final String _baseUrl;

  NearApi({this.isTest = false, this.request, NearRpcProvider? provider})
    : rpcProvider = provider ?? NearRpcProvider() {
    _baseUrl = isTest
        ? 'https://rpc.testnet.near.org'
        : 'https://rpc.mainnet.near.org';
  }

  static const Map<String, String> _jsonHeader = {
    'Content-Type': 'application/json',
  };

  /// 构建 JSON-RPC 请求 body
  Map<String, dynamic> _rpcBody(String method, dynamic params) => {
    'jsonrpc': '2.0',
    'id': 'dontcare',
    'method': method,
    'params': params,
  };

  /// 发送 JSON-RPC 请求，返回原始响应 Map
  Future<dynamic> _rpcPost(Map<String, dynamic> body) async {
    if (request != null) return request!(_baseUrl, body);
    return BaseApi.requestEmptyH.post(
      _baseUrl,
      params: {},
      data: body,
      header: _jsonHeader,
    );
  }

  /// Executes a JSON-RPC body and returns the parsed response object.
  ///
  /// Injected [request] (tests) keeps the original single-node behaviour.
  /// Production uses the multi-endpoint provider with fallback + breaker.
  Future<Map<String, dynamic>?> _rpcResponse(
    String method,
    dynamic params,
  ) async {
    final body = _rpcBody(method, params);
    if (request == null) {
      final result = await rpcProvider.call(body, isTest: isTest);
      return result.response;
    }
    final response = await _rpcPost(body);
    if (response is Map<String, dynamic>) return response;
    if (response is Map) return Map<String, dynamic>.from(response);
    if (response is String) {
      try {
        final decoded = jsonDecode(response);
        if (decoded is Map) return Map<String, dynamic>.from(decoded);
      } catch (_) {}
    }
    return null;
  }

  /// True when a JSON-RPC error means "account is not on chain yet". NEAR
  /// implicit accounts do not exist until first funded; that is a zero
  /// balance, not a data-fetch failure (same class as Stellar 404).
  static bool _isUnknownAccount(Map<String, dynamic>? error) {
    if (error == null) return false;
    if (error['cause'] is Map) {
      final cause = error['cause'] as Map;
      if (cause['name'] == 'UNKNOWN_ACCOUNT') return true;
      final info = cause['info'];
      if (info is Map && info['name'] == 'UNKNOWN_ACCOUNT') return true;
    }
    final data = error['data']?.toString() ?? '';
    final message = error['message']?.toString() ?? '';
    return data.contains('does not exist while viewing') ||
        message.contains('does not exist while viewing');
  }

  /// Helper: execute RPC, extract result via [extractor], handle error responses
  Future<MessageModel> _rpcCall(
    String method,
    dynamic params,
    dynamic Function(dynamic result) extractor, {
    String errorMsg = 'RPC error',
    MessageModel? Function(Map<String, dynamic> error)? onError,
  }) async {
    try {
      final response = await _rpcResponse(method, params);
      if (response == null) {
        return MessageModel()
          ..error = true
          ..data = errorMsg;
      }
      if (response['result'] != null) {
        return MessageModel()..data = extractor(response['result']);
      }
      final error = response['error'];
      if (error is Map) {
        final errorMap = Map<String, dynamic>.from(error);
        if (onError != null) {
          final handled = onError(errorMap);
          if (handled != null) return handled;
        }
        return MessageModel()
          ..error = true
          ..data = (error['message'] ?? errorMsg);
      }
      return MessageModel()
        ..error = true
        ..data = errorMsg;
    } catch (e) {
      return MessageModel.error()..data = e.toString();
    }
  }

  /// Get account balance.
  ///
  /// A NEAR implicit account does not exist on chain until it is first
  /// funded; `view_account` then answers UNKNOWN_ACCOUNT. Treat that as a
  /// zero balance instead of a data-fetch error so the transfer page can
  /// still load (input validation will block an oversized amount).
  Future<MessageModel> getBalance(String accountId) async {
    return _rpcCall(
      'query',
      {
        'request_type': 'view_account',
        'finality': 'final',
        'account_id': accountId,
      },
      (r) {
        final amount = r is Map ? r['amount'] : null;
        if (amount is! String || !RegExp(r'^\d+$').hasMatch(amount)) {
          throw const FormatException('Invalid NEAR account amount');
        }
        return BigInt.parse(amount);
      },
      errorMsg: 'Failed to get NEAR account balance',
      onError: (error) {
        if (_isUnknownAccount(error)) {
          return MessageModel()..data = BigInt.zero;
        }
        return null;
      },
    );
  }

  /// Account amount and liquid storage reserve at the same finalized block.
  /// Keep getBalance's existing display contract unchanged.
  Future<MessageModel> getTransferBalance(String accountId) async {
    try {
      BigInt integer(dynamic value) {
        final text = value is String || value is int ? value.toString() : '';
        if (!RegExp(r'^[0-9]+$').hasMatch(text)) {
          throw const FormatException('Invalid NEAR balance field');
        }
        return BigInt.parse(text);
      }

      final response = await _rpcResponse('query', {
        'request_type': 'view_account',
        'finality': 'final',
        'account_id': accountId,
      });
      if (response == null) {
        throw const FormatException('Missing NEAR account');
      }
      // Unactivated implicit account: nothing to transfer, zero spendable.
      // Never fail the whole screen for an account that simply has no funds.
      if (_isUnknownAccount(
        response['error'] is Map
            ? Map<String, dynamic>.from(response['error'] as Map)
            : null,
      )) {
        return MessageModel()
          ..data = {'balance': BigInt.zero, 'storageReserve': BigInt.zero};
      }
      if (response['result'] is! Map) {
        throw const FormatException('Missing NEAR account');
      }
      final account = response['result'] as Map;
      final amount = integer(account['amount']);
      final locked = integer(account['locked']);
      final storage = integer(account['storage_usage']);
      final block = account['block_hash'];
      if (block is! String || block.isEmpty) {
        throw const FormatException('Missing finalized block');
      }
      final configResponse = await _rpcResponse(
        'EXPERIMENTAL_protocol_config',
        {'block_id': block},
      );
      if (configResponse == null || configResponse['result'] is! Map) {
        throw const FormatException('Missing NEAR protocol configuration');
      }
      final config = configResponse['result']['runtime_config'];
      if (config is! Map) {
        throw const FormatException('Missing NEAR runtime configuration');
      }
      final price = integer(config['storage_amount_per_byte']);
      if (price <= BigInt.zero) {
        throw const FormatException('Invalid NEAR storage price');
      }
      // NEP-448 exempts accounts using at most 770 bytes. Above that limit,
      // all storage is billable; locked staking balance also covers storage.
      final required = storage <= BigInt.from(770)
          ? BigInt.zero
          : storage * price;
      final reserve = required > locked ? required - locked : BigInt.zero;
      if (amount >= (BigInt.one << 128) ||
          locked >= (BigInt.one << 128) ||
          required >= (BigInt.one << 128) ||
          storage >= (BigInt.one << 64)) {
        throw const FormatException('NEAR balance field overflow');
      }
      return MessageModel()
        ..data = {'balance': amount, 'storageReserve': reserve};
    } catch (_) {
      return MessageModel.error()
        ..data = 'Unable to determine NEAR spendable balance';
    }
  }

  /// Get access key (for nonce)
  Future<MessageModel> getAccessKey(String accountId, String publicKey) async {
    return _rpcCall(
      'query',
      {
        'request_type': 'view_access_key',
        'finality': 'final',
        'account_id': accountId,
        'public_key': publicKey,
      },
      (r) => {
        'nonce': r['nonce'],
        'block_hash': r['block_hash'],
        'permission': r['permission'],
      },
    );
  }

  /// Get latest block hash
  Future<MessageModel> getLatestBlockHash() async {
    return _rpcCall(
      'block',
      {'finality': 'final'},
      (r) => {'hash': r['header']['hash'], 'height': r['header']['height']},
      errorMsg: 'Failed to get block hash',
    );
  }

  /// Submit once. An absent/nonterminal receipt is an unknown outcome, not
  /// evidence that the signed transaction was rejected or is safe to resend.
  Future<MessageModel> sendTransaction(String signedTxBase64) async {
    MessageModel unknown() =>
        MessageModel.error()
          ..data = 'NEAR transaction outcome is unknown; check its status';
    late final String expectedHash;
    try {
      expectedHash = nearSignedTransactionHash(signedTxBase64);
      if (signedTxBase64.isEmpty ||
          base64Encode(base64Decode(signedTxBase64)) != signedTxBase64) {
        return MessageModel.error()..data = 'Invalid signed NEAR encoding';
      }
    } catch (_) {
      return MessageModel.error()..data = 'Invalid signed NEAR encoding';
    }
    try {
      final response = await _rpcPost(
        _rpcBody('broadcast_tx_commit', [signedTxBase64]),
      );
      if (response is Map && response['result'] == null) {
        // INVALID_TRANSACTION is the node refusing this exact transaction
        // during validation (bad nonce, expired block hash, insufficient
        // balance, bad signature...): it never entered the chain or a pool.
        final error = response['error'];
        final cause = error is Map ? error['cause'] : null;
        if (cause is Map && cause['name'] == 'INVALID_TRANSACTION') {
          return MessageModel.error()
            ..data = const BroadcastRejected('NEAR rejected the transaction');
        }
      }
      if (response is! Map || response['result'] is! Map) return unknown();
      final result = response['result'] as Map;
      final status = result['status'];
      // SuccessReceiptId only points to subsequent execution; it is not the
      // terminal SuccessValue returned after that receipt completes.
      if (status is! Map || status.length != 1) return unknown();
      if (status.containsKey('Failure')) {
        final transaction = result['transaction'];
        if (transaction is Map && transaction['hash'] == expectedHash) {
          // Executed and failed on chain: terminal, it cannot succeed later.
          return MessageModel.error()
            ..data = const BroadcastRejected(
              'NEAR transaction execution failed',
            );
        }
        return MessageModel.error()..data = 'NEAR transaction execution failed';
      }
      final value = status['SuccessValue'];
      if (value is! String || base64Encode(base64Decode(value)) != value) {
        return unknown();
      }
      final transaction = result['transaction'];
      if (transaction is! Map || transaction['hash'] is! String) {
        return unknown();
      }
      final hash = transaction['hash'] as String;
      final bytes = Base58Decode(hash);
      if (bytes.length != 32 ||
          Base58Encode(bytes) != hash ||
          hash != expectedHash) {
        return unknown();
      }
      return MessageModel()..data = hash;
    } catch (_) {
      return unknown();
    }
  }

  /// Raw JSON-RPC response (both result and error objects preserved), or
  /// null when the transport failed or the body is not a JSON object.
  Future<Map<String, dynamic>?> rpcRaw(String method, dynamic params) async {
    try {
      return await _rpcResponse(method, params);
    } catch (_) {
      return null;
    }
  }

  /// Get transaction status
  Future<MessageModel> getTransactionStatus(
    String txHash,
    String senderId,
  ) async {
    return _rpcCall(
      'tx',
      {'tx_hash': txHash, 'sender_account_id': senderId, 'wait_until': 'FINAL'},
      (r) => r,
      errorMsg: 'Transaction not found',
    );
  }

  /// Get gas price
  Future<MessageModel> getGasPrice() async {
    return _rpcCall(
      'gas_price',
      [null],
      (r) => BigInt.parse(r['gas_price'] ?? '0'),
      errorMsg: 'Failed to get gas price',
    );
  }
}
