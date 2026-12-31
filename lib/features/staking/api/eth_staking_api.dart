// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/core/network/base_api.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';
import 'package:n42_wallet/features/staking/models/staking_models.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';

/// ETH Staking API (Lido Protocol)
///
/// Lido 是以太坊上最大的流动性质押协议
/// 用户质押 ETH 后获得 stETH，可以随时在 DEX 交易
class EthStakingApi {
  /// Lido stETH 合约地址（同时用于质押和余额查询）
  static const String _lidoContractAddress =
      '0xae7ab96520DE3A18E5e111B5EaAb095312D7fE84';

  // Lido API 端点
  static const String _lidoStatsApi = 'https://eth-api.lido.fi';

  // 零地址推荐人（64 字符零填充）
  static const String _zeroReferral =
      '0000000000000000000000000000000000000000000000000000000000000000';

  static const Map<String, String> _headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  /// 获取 ETH RPC 地址，为空时返回 null
  String? _getRpc() {
    final rpc = chainUrlMap['ETH']?['baseInfo']?['service'] ?? '';
    return rpc.isEmpty ? null : rpc;
  }

  /// 通用 eth_call 调用
  Future<Map<dynamic, dynamic>> _ethCall(String rpc, String data) async {
    final params = {
      'jsonrpc': '2.0',
      'method': 'eth_call',
      'params': [
        {'to': _lidoContractAddress, 'data': data},
        'latest',
      ],
      'id': 1,
    };
    return await BaseApi.requestEmptyH.post(
      rpc,
      params: params,
      data: params,
      header: _headers,
    );
  }

  /// 获取当前 Lido APY
  Future<MessageModel> getLidoApy() async {
    try {
      final response = await BaseApi.requestEmptyH.get(
        '$_lidoStatsApi/v1/protocol/steth/apr/sma',
        params: {},
        header: _headers,
      );

      // Percentage. Without a figure this is an error: a made-up default would
      // be shown to users as the live rate.
      final apr = response is Map ? (response['data']?['smaApr']) : null;
      if (apr is! num) return MessageModel.error();
      return MessageModel()..data = apr.toDouble();
    } catch (e) {
      return MessageModel.error()..data = e.toString();
    }
  }

  /// 获取用户的 stETH 余额
  Future<MessageModel> getStEthBalance(String address) async {
    try {
      // 调用 stETH 合约的 balanceOf 方法
      final rpc = _getRpc();
      if (rpc == null) {
        return MessageModel.error()..data = 'RPC not configured';
      }

      // ERC20 balanceOf 函数签名
      const balanceOfSelector = '0x70a08231';
      final paddedAddress = address
          .toLowerCase()
          .replaceFirst('0x', '')
          .padLeft(64, '0');

      final response = await _ethCall(rpc, '$balanceOfSelector$paddedAddress');

      if (response['result'] != null) {
        return MessageModel()
          ..error = false
          ..data = _hexToBigInt(response['result'].toString());
      }

      return MessageModel()
        ..error = true
        ..data = response['error']?['message'] ?? 'Failed to get balance';
    } catch (e) {
      return MessageModel.error()..data = e.toString();
    }
  }

  /// 获取用户的质押仓位信息
  Future<MessageModel> getStakingPosition(String address) async {
    try {
      // 获取 stETH 余额
      final balanceResult = await getStEthBalance(address);
      if (balanceResult.error) return balanceResult;

      final stEthBalance = balanceResult.data as BigInt;

      // 构建质押仓位
      if (stEthBalance > BigInt.zero) {
        final position = StakingPosition(
          id: 'eth_lido_${address.substring(0, 10)}',
          protocol: StakingProtocols.ethLido,
          stakedAmount: stEthBalance,
          rewardsEarned: BigInt.zero, // stETH 是 rebase 代币，奖励直接反映在余额增长中
          pendingRewards: BigInt.zero,
          stakedAt: DateTime.now().subtract(Duration(days: 30)), // 无法准确知道质押时间
          status: StakingPositionStatus.active,
        );

        return MessageModel()
          ..error = false
          ..data = position;
      }

      return MessageModel()
        ..error = false
        ..data = null;
    } catch (e) {
      return MessageModel.error()..data = e.toString();
    }
  }

  /// 构建质押交易数据
  ///
  /// 用户调用 Lido 合约的 submit 方法质押 ETH
  Future<MessageModel> buildStakeTransaction({
    required String fromAddress,
    required BigInt amount,
  }) async {
    try {
      // submit(address _referral) 函数签名
      // 我们使用零地址作为推荐人
      const submitSelector = '0xa1903eab';
      final data = '$submitSelector$_zeroReferral';

      // 获取 gas 估算
      final rpc = _getRpc();
      if (rpc == null) {
        return MessageModel.error()..data = 'RPC not configured';
      }

      final gasParams = {
        'jsonrpc': '2.0',
        'method': 'eth_estimateGas',
        'params': [
          {
            'from': fromAddress,
            'to': _lidoContractAddress,
            'value': '0x${amount.toRadixString(16)}',
            'data': data,
          },
        ],
        'id': 1,
      };

      final gasResponse = await BaseApi.requestEmptyH.post(
        rpc,
        params: gasParams,
        data: gasParams,
        header: _headers,
      );

      BigInt gasLimit = BigInt.from(100000); // 默认 gas limit
      if (gasResponse['result'] != null) {
        gasLimit = _hexToBigInt(gasResponse['result'].toString());
        // 增加 20% 安全边际
        gasLimit = gasLimit * BigInt.from(120) ~/ BigInt.from(100);
      }

      final txData = {
        'to': _lidoContractAddress,
        'value': '0x${amount.toRadixString(16)}',
        'data': data,
        'gasLimit': '0x${gasLimit.toRadixString(16)}',
      };

      return MessageModel()
        ..error = false
        ..data = StakingTransactionResponse.success(txHash: '', txData: txData);
    } catch (e) {
      return MessageModel.error()..data = e.toString();
    }
  }

  static BigInt _hexToBigInt(String hexStr) {
    final cleaned = hexStr.startsWith('0x') || hexStr.startsWith('0X')
        ? hexStr.substring(2)
        : hexStr;
    if (cleaned.isEmpty) return BigInt.zero;
    return BigInt.parse(cleaned, radix: 16);
  }
}
