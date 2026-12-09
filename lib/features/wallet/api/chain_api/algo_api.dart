import 'dart:typed_data';

import 'package:n42_wallet/features/wallet/api/chain_api/algo_node_provider.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

/// Algorand (ALGO) API.
///
/// Reads use keyless public nodes via [AlgoNodeProvider] (the
/// legacy algoexplorerapi.io endpoints are parked/retired). An injectable
/// [provider] keeps unit tests deterministic; existing subclasses that only
/// override these methods keep working because the public signatures are
/// unchanged.
class AlgoApi {
  static const _mainnetGenesis = 'wGHE2Pwdvd7S12BL5FaOP20EGYesN73ktiC1qzkkit8=';
  static const _testnetGenesis = 'SGO1GKSzyE7IEPItTxCByw9x8FmnrCDexi9/cOUJOiI=';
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
          final amount = holding is Map ? holding['amount'] : null;
          if (amount is int && amount >= 0) {
            return MessageModel()
              ..data = {'balance': BigInt.from(amount), 'code': status};
          }
          return MessageModel.error()..data = 'Invalid ASA holding response';
        }
        if (status == 404) {
          // Account holds no such asset — a definite zero, not an error.
          return MessageModel()
            ..data = {'balance': BigInt.zero, 'code': status};
        }
        return MessageModel.error()
          ..data = 'ASA balance request failed ($status)';
      } else {
        final response = await _provider.get(
          'v2/accounts/$address',
          isTest: isTest,
        );
        final body = response.jsonObject;
        final amount = body?['amount'];
        final reserve = body?['min-balance'];
        if (response.statusCode == 200 &&
            amount is int &&
            amount >= 0 &&
            reserve is int &&
            reserve >= 0) {
          return MessageModel()
            ..data = {
              'balance': BigInt.from(amount),
              'minBalance': BigInt.from(reserve),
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
      final expectedId = isTest ? 'testnet-v1.0' : 'mainnet-v1.0';
      final expectedHash = isTest ? _testnetGenesis : _mainnetGenesis;
      final fee = body?['min-fee'];
      if (response.statusCode != 200 ||
          body == null ||
          body['genesis-id'] != expectedId ||
          body['genesis-hash'] != expectedHash ||
          fee is! int ||
          fee <= 0) {
        return MessageModel.error()
          ..data = 'Invalid Algorand transaction parameters';
      }
      return MessageModel()..data = body;
    } catch (e) {
      return MessageModel.error()..data = e;
    }
  }

  /// 发送交易
  Future<MessageModel> sendTx(Uint8List txHash, {bool isTest = false}) async {
    try {
      final txData = Stream<List<int>>.value(txHash);
      final response = await _provider.post(
        'v2/transactions',
        isTest: isTest,
        data: txData,
        header: {
          'content-type': 'application/x-binary',
          'content-length': txHash.length.toString(),
        },
      );
      final body = response.jsonObject;
      final txId = body?['txId'];
      if (response.statusCode == 200 && txId is String && txId.isNotEmpty) {
        return MessageModel()..data = txId;
      }
      return MessageModel.error()
        ..data = 'Invalid transaction broadcast response';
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
      if (response.statusCode != 200 || body == null) {
        return MessageModel.error()..data = 'Invalid transaction info response';
      }
      return MessageModel()..data = body;
    } catch (e) {
      return MessageModel.error()..data = e;
    }
  }
}
