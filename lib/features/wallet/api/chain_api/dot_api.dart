import 'package:flutter/foundation.dart';

import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/core/utils/message_model_bridge.dart';
import 'package:n42_wallet/core/utils/result.dart';
import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/core/network/request_url.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';
import 'package:n42_wallet/features/wallet/api/substrate/substrate_index.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/dot_fee_check.dart';

class DotApi {
  final String coinType;
  final SubstrateBalanceRegistry? balanceRegistry;

  DotApi({this.coinType = 'DOT', this.balanceRegistry});

  /// 获取余额
  ///
  /// Subscan now requires an API key for unauthenticated access, so the
  /// default path reads from free key-less sources (Parity REST, then the
  /// official relay-chain RPC) and only falls back to Subscan when a
  /// deterministic failure occurs there.
  Future<MessageModel> getTokens(
    String address,
    String coinType, {
    bool isTest = false,
  }) async {
    if (!isTest) {
      final registry = balanceRegistry ?? _defaultBalanceRegistry;
      final coin = coinType.toUpperCase();
      if (registry.supports(coin)) {
        try {
          final balance = await registry.getBalance(coin, address);
          return MessageModel()..data = balance;
        } on SubstrateProviderException catch (e) {
          debugPrint('DotApi: Substrate provider failed for $coin: $e');
        }
      }
    }
    return _getTokensSubscan(address, coinType, isTest: isTest);
  }

  static final SubstrateBalanceRegistry _defaultBalanceRegistry =
      SubstrateBalanceRegistry();

  Future<MessageModel> _getTokensSubscan(
    String address,
    String coinType, {
    bool isTest = false,
  }) async {
    try {
      final mm = MessageModel();
      final url =
          '${RequestUrl().getUrl2(coinType, "api", isTest: isTest)}api/scan/account/tokens';
      final data = await BaseApi.requestEmptyH.post(
        url,
        params: {},
        data: {'address': address},
        header: {},
      );
      if (data['code'] != 0) {
        mm.error = true;
        mm.data = 'error';
      } else if (data['data']['native'] == null) {
        mm.data = BigInt.zero;
      } else {
        bool find = false;
        for (final Map c in data['data']['native']) {
          mm.data = BigInt.parse(c['balance']);
          find = true;
        }
        if (!find) mm.data = BigInt.zero;
      }
      return mm;
    } catch (e) {
      return MessageModel.error()..data = e.toString();
    }
  }

  /// GenesisHash=0 和 BlockHash=null
  Future<MessageModel> getGenesisHash({int? index, bool isTest = false}) async {
    return resultToMessageModel(
      await baseRPC(
        'chain_getBlockHash',
        index == null ? [] : [index],
        isTest: isTest,
      ),
    );
  }

  Future<MessageModel> getNonce(String address, {bool isTest = false}) async {
    return resultToMessageModel(
      await baseRPC('system_accountNextIndex', [address], isTest: isTest),
    );
  }

  Future<MessageModel> getChainHeader({bool isTest = false}) async {
    return resultToMessageModel(
      await baseRPC('chain_getHeader', [], isTest: isTest),
    );
  }

  /// 获取 specVersion、transactionVersion
  Future<MessageModel> getRuntimeVersion({bool isTest = false}) async {
    return resultToMessageModel(
      await baseRPC('state_getRuntimeVersion', [], isTest: isTest),
    );
  }

  /// 发送交易（明确禁用重试，防止双发）
  Future<MessageModel> submitTxHash(String hash, {bool isTest = false}) async {
    return resultToMessageModel(
      await baseRPC(
        'author_submitExtrinsic',
        [hash],
        isTest: isTest,
        enableRetry: false,
      ),
    );
  }

  /// 估算 gas 费
  ///
  /// 注意：`payment_queryInfo` 实际需要一段完整签名的 extrinsic（而非交易哈希），
  /// 返回其中的 `partialFee`。保留 MessageModel 形式供现有调用方使用。
  Future<MessageModel> getGasPrice(
    String signedExtrinsic, {
    bool isTest = false,
  }) async {
    return resultToMessageModel(
      await baseRPC('payment_queryInfo', [signedExtrinsic], isTest: isTest),
    );
  }

  /// 查询已签名交易的真实手续费（planck）。
  ///
  /// 只能用于签名后、广播前：Substrate 的 fee 依赖最终 extrinsic 的编码长度。
  /// 查询或解析失败返回 null，调用方应回退到固定估值，不能因此中断发送。
  Future<BigInt?> queryRealFee(
    String signedExtrinsic, {
    bool isTest = false,
  }) async {
    final result = await baseRPC('payment_queryInfo', [
      signedExtrinsic,
    ], isTest: isTest);
    return result.when(success: parsePartialFee, failure: (_) => null);
  }

  Future<Result<dynamic, AppError>> baseRPC(
    String method,
    dynamic value, {
    bool? isTest = false,
    bool enableRetry = true,
  }) async {
    try {
      final postData = {
        'jsonrpc': '2.0',
        'method': method,
        'params': value,
        'id': AppGlobals.nextId,
      };
      final data = await BaseApi.requestEmptyH.post(
        RequestUrl().getUrl2(coinType, 'rpc', isTest: isTest),
        params: {},
        data: postData,
        enableRetry: enableRetry,
      );
      if (data.containsKey('error')) {
        final errorMsg = data['error'] is Map
            ? (data['error']['message']?.toString() ?? 'RPC error')
            : data['error']?.toString() ?? 'RPC error';
        return Result.failure(
          AppError.blockchain(
            errorMsg,
            code: 'DOT_RPC_ERROR',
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
