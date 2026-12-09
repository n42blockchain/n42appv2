import 'dart:typed_data';

import 'package:n42_wallet/features/wallet/api/chain_api/algo_node_provider.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

/// Algorand (ALGO) API.
///
/// Reads broadcast across keyless public nodes via [AlgoNodeProvider] (the
/// legacy algoexplorerapi.io endpoints are parked/retired). An injectable
/// [provider] keeps unit tests deterministic; existing subclasses that only
/// override these methods keep working because the public signatures are
/// unchanged.
class AlgoApi {
  final AlgoNodeProvider _provider;

  AlgoApi({AlgoNodeProvider? provider})
    : _provider = provider ?? AlgoNodeProvider();

  /// 获取余额（native 或 ASA）
  Future<MessageModel> getBalance(
    String address, {
    String assetId = '',
    bool isTest = false,
  }) async {
    try {
      if (assetId != '') {
        final response = await _provider.get(
          'v2/accounts/$address/assets/$assetId',
          isTest: isTest,
        );
        final status = response.statusCode;
        if (status == 200 || status == 201) {
          final body = response.jsonObject;
          final holding = body?['asset-holding'];
          if (holding is Map) {
            return MessageModel()
              ..data = {
                'balance': BigInt.from(holding['amount'] as num),
                'code': status,
              };
          }
          return MessageModel.error()..data = 'Invalid ASA holding response';
        }
        if (status == 404) {
          // Account holds no such asset — a definite zero, not an error.
          return MessageModel()
            ..data = {'balance': BigInt.zero, 'code': status};
        }
        return MessageModel.error()..data = 'ASA balance request failed ($status)';
      } else {
        final response = await _provider.get(
          'v2/accounts/$address',
          isTest: isTest,
        );
        final body = response.jsonObject;
        if (body != null && body['amount'] != null) {
          return MessageModel()
            ..data = {
              'balance': BigInt.from(body['amount'] as num),
              'minBalance': BigInt.from((body['min-balance'] ?? 0) as num),
            };
        }
        return MessageModel.error()..data = 'Invalid account balance response';
      }
    } catch (e) {
      return MessageModel.error()..data = e;
    }
  }

  /// 获取签名用的链上参数
  Future<MessageModel> getTransactionsParams({bool isTest = false}) async {
    try {
      final response = await _provider.get(
        'v2/transactions/params',
        isTest: isTest,
      );
      final body = response.jsonObject;
      if (body == null) {
        return MessageModel.error()..data = 'Invalid transaction params response';
      }
      return MessageModel()..data = body;
    } catch (e) {
      return MessageModel.error()..data = e;
    }
  }

  /// 发送交易
  Future<MessageModel> sendTx(Uint8List txHash, {bool isTest = false}) async {
    try {
      final txData = Stream.fromIterable(txHash.map((i) => [i]));
      final response = await _provider.post(
        'v2/transactions',
        isTest: isTest,
        data: txData,
        header: {'Content-Type': 'application/x-binary'},
      );
      final body = response.jsonObject;
      final txId = body?['txId'];
      if (txId is String && txId.isNotEmpty) {
        return MessageModel()..data = txId;
      }
      return MessageModel.error()..data = 'Invalid transaction broadcast response';
    } catch (e) {
      return MessageModel.error()..data = e;
    }
  }

  /// 根据 txid 获取交易信息
  Future<MessageModel> getTransactionsInfo(
    String txId, {
    bool isTest = false,
  }) async {
    try {
      final response = await _provider.get(
        'v2/transactions/pending/$txId',
        isTest: isTest,
      );
      final body = response.jsonObject;
      if (body == null) {
        return MessageModel.error()..data = 'Invalid transaction info response';
      }
      return MessageModel()..data = body;
    } catch (e) {
      return MessageModel.error()..data = e;
    }
  }
}
