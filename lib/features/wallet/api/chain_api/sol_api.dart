import 'package:fast_base58/fast_base58.dart';
import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/core/utils/message_model_bridge.dart';
import 'package:n42_wallet/core/utils/result.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/core/network/request_url.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

import '../sol_balance_response.dart';

typedef SolRpcRequest = Future<dynamic> Function(
  String url,
  Map<String, dynamic> body, {
  required bool enableRetry,
});

class SolApi {
  final SolRpcRequest? request;
  SolApi({this.request});

  /// Explicit routing for the Solana chains advertised by this wallet.
  /// Devnet is distinct from the ordinary wallet's Testnet mode.
  static String walletConnectRpcUrl(String chainId) => switch (chainId) {
    'solana:4sGjMW1sUnHzSxGspuhpqLDx6wiyjNtZ' => RequestUrl().getUrl2(
      CoinType.SOL.name,
      'rpc',
      isTest: false,
    ),
    'solana:8E9rvCKLFQia2Y35HXjjpWzj8weVo44K' =>
      'https://api.devnet.solana.com',
    _ => throw ArgumentError.value(
      chainId,
      'chainId',
      'Unsupported Solana chain',
    ),
  };

  /// 获取账号信息
  Future<MessageModel> getAccountInfo(
    String address, {
    bool isTest = false,
  }) async {
    final result = await baseRPCSol('getAccountInfo', [
      address,
      {'encoding': 'base64'},
    ], isTest: isTest);
    final mm = resultToMessageModel(result);
    if (mm.error == false) mm.data = mm.data['value']?['data'];
    return mm;
  }

  /// 获取最新区块 hash
  Future<MessageModel> getLatestBlockhash({bool isTest = false}) async {
    final result = await baseRPCSol('getLatestBlockhash', [], isTest: isTest);
    final mm = resultToMessageModel(result);
    if (mm.error == false) mm.data = mm.data['value']['blockhash'];
    return mm;
  }

  /// 获取余额（native 或 SPL Token）
  Future<MessageModel> getBalance(
    String address,
    String contract, {
    bool isTest = false,
  }) async {
    if (contract == '') {
      final result = await baseRPCSol('getBalance', [address], isTest: isTest);
      final mm = resultToMessageModel(result);
      if (mm.error == false) {
        final value = switch (mm.data) {
          {'value': final raw} => parseSolanaBaseUnits(raw),
          _ => null,
        };
        if (value == null) {
          return MessageModel.error()
            ..data = 'Invalid or unavailable Solana RPC value';
        }
        mm.data = value;
      }
      return mm;
    } else {
      final result = await baseRPCSol('getTokenAccountsByOwner', [
        address,
        {'mint': contract},
        {'encoding': 'jsonParsed'},
      ], isTest: isTest);
      final mm = resultToMessageModel(result);
      if (mm.error == false) {
        if (mm.data case {'value': List accounts}) {
          var total = BigInt.zero;
          for (final account in accounts) {
            final amount = switch (account) {
              {
                'account': {
                  'data': {
                    'parsed': {'info': {'tokenAmount': {'amount': final raw}}},
                  },
                },
              } =>
                parseSolanaBaseUnits(raw),
              _ => null,
            };
            if (amount == null) {
              return MessageModel.error()..data = 'Invalid Solana token amount';
            }
            total += amount;
          }
          mm.data = total;
        } else {
          return MessageModel.error()..data = 'Missing Solana token accounts';
        }
      }
      return mm;
    }
  }

  /// Balance of the exact associated account that Wallet Core will spend.
  Future<MessageModel> getTokenAccountBalance(
    String address, {
    bool isTest = false,
  }) async {
    final mm = resultToMessageModel(
      await baseRPCSol('getTokenAccountBalance', [address], isTest: isTest),
    );
    if (!mm.error) {
      final value = BigInt.tryParse(
        mm.data['value']?['amount']?.toString() ?? '',
      );
      if (value == null || value < BigInt.zero) {
        return MessageModel.error()..data = 'Invalid Solana token balance';
      }
      mm.data = value;
    }
    return mm;
  }

  Future<MessageModel> getTokenAccountRent({bool isTest = false}) async {
    // Wallet Core's tokenCreate path creates a legacy SPL token account (165 bytes).
    final mm = resultToMessageModel(
      await baseRPCSol('getMinimumBalanceForRentExemption', [
        165,
      ], isTest: isTest),
    );
    if (!mm.error) {
      final value = BigInt.tryParse(mm.data?.toString() ?? '');
      if (value == null || value < BigInt.zero) {
        return MessageModel.error()..data = 'Invalid Solana account rent';
      }
      mm.data = value;
    }
    return mm;
  }

  /// 计算 gas 费
  Future<MessageModel> getFeeForMessage(
    String signMessage, {
    bool isTest = false,
  }) async {
    final result = await baseRPCSol('getFeeForMessage', [
      signMessage,
    ], isTest: isTest);
    final mm = resultToMessageModel(result);
    if (mm.error == false) {
      final value = BigInt.tryParse(mm.data['value']?.toString() ?? '');
      if (value == null || value < BigInt.zero) {
        return MessageModel.error()
          ..data = 'Invalid or unavailable Solana RPC value';
      }
      mm.data = value;
    }
    return mm;
  }

  /// 虚拟交易
  Future<MessageModel> simulateTransaction(
    String signMessage, {
    bool isTest = false,
  }) async {
    final result = await baseRPCSol('simulateTransaction', [
      signMessage,
      {'sigVerify': true},
    ], isTest: isTest);
    final mm = resultToMessageModel(result);
    if (mm.error == false) mm.data = mm.data['value'];
    return mm;
  }

  /// 发起交易（明确禁用重试，防止双发）
  Future<MessageModel> sendTransaction(
    String signMessage, {
    bool isTest = false,
    String encoding = 'base58',
    String? walletConnectChainId,
  }) async {
    if (encoding != 'base58' && encoding != 'base64') {
      return MessageModel()
        ..error = true
        ..data = 'Unsupported Solana transaction encoding';
    }
    return resultToMessageModel(
      await baseRPCSol(
        'sendTransaction',
        [
          signMessage,
          {'encoding': encoding},
        ],
        isTest: isTest,
        enableRetry: false,
        walletConnectChainId: walletConnectChainId,
      ),
    );
  }

  /// Returns 1 for a confirmed success, 2 for a confirmed failure, 0 for
  /// pending, and -1 when the RPC response cannot establish a state.
  Future<int> getTransactionState(
    String signature, {
    required bool isTest,
  }) async {
    try {
      final decoded = Base58Decode(signature);
      if (decoded.length != 64 || Base58Encode(decoded) != signature) {
        return -1;
      }
    } catch (_) {
      return -1;
    }
    final result = await baseRPCSol('getSignatureStatuses', [
      [signature],
      {'searchTransactionHistory': true},
    ], isTest: isTest);
    return result.when(
      success: (reply) => switch (reply) {
        {'value': [null]} => 0,
        {'value': [{'confirmationStatus': 'processed', 'err': _}]} => 0,
        {
          'value': [
            {
              'confirmationStatus': 'confirmed' || 'finalized',
              'err': final error,
            },
          ],
        } =>
          error == null ? 1 : 2,
        _ => -1,
      },
      failure: (_) => -1,
    );
  }

  Future<Result<dynamic, AppError>> baseRPCSol(
    String method,
    dynamic value, {
    bool? isTest,
    bool enableRetry = true,
    String? walletConnectChainId,
  }) async {
    try {
      final postData = {
        'jsonrpc': '2.0',
        'method': method,
        'params': value,
        'id': AppGlobals.nextId,
      };
      final url = walletConnectChainId != null
          ? walletConnectRpcUrl(walletConnectChainId)
          : RequestUrl().getUrl2(CoinType.SOL.name, 'rpc', isTest: isTest);
      final rpcRequest = request;
      final data = rpcRequest != null
          ? await rpcRequest(url, postData, enableRetry: enableRetry)
          : await BaseApi.requestEmptyH.post(
              url,
              params: {},
              data: postData,
              enableRetry: enableRetry,
            );
      if (data.containsKey('error')) {
        return Result.failure(
          AppError.blockchain(
            (data['error'] is Map
                    ? data['error']['message']?.toString()
                    : null) ??
                'RPC error',
            code: 'SOL_RPC_ERROR',
            originalError: data['error'],
          ),
        );
      }
      return Result.success(data['result']);
    } catch (e, st) {
      // BaseHttp converts DioException to a localized String upstream.
      return Result.failure(
        AppError.network(e.toString(), originalError: e, stackTrace: st),
      );
    }
  }
}
