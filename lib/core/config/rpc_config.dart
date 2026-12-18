// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/foundation.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';

/// RPC 端点配置
///
/// 集中管理区块链 RPC 端点配置
///
/// SECURITY WARNING:
/// 部分 RPC 端点使用 HTTP 而非 HTTPS，这存在中间人攻击风险。
/// 建议在生产环境中使用 HTTPS 端点或通过 VPN/代理访问。
class RpcConfig {
  RpcConfig._();

  // ==================== 测试网 RPC ====================

  /// BTC Testnet RPC
  /// TODO(production): Verify HTTPS support on BTC RPC server; revert to HTTP if not available
  static const String btcTestnetRpc = String.fromEnvironment(
    'BTC_TESTNET_RPC',
    defaultValue: 'https://198.200.30.38:18001',
  );

  // ==================== 主网 RPC ====================

  /// BTC Mainnet RPC
  /// TODO(production): Verify HTTPS support on BTC RPC server; revert to HTTP if not available
  static const String btcMainnetRpc = String.fromEnvironment(
    'BTC_MAINNET_RPC',
    defaultValue: 'https://198.200.30.34:18002',
  );

  // ==================== EVM 链 RPC ====================

  /// Ethereum Mainnet RPC
  static const String ethMainnetRpc = String.fromEnvironment(
    'ETH_RPC_URL',
    defaultValue: 'https://ethereum-rpc.publicnode.com',
  );

  /// Ethereum Sepolia Testnet RPC
  ///
  /// 原 `eth-sepolia.public.blastapi.io` 已停服(返回 403/-32000)，导致 Sepolia
  /// 测试网整体不可用。改用 PublicNode，与上面的主网端点同一提供方；已实测
  /// eth_chainId/blockNumber/gasPrice/getBalance/getTransactionCount/
  /// estimateGas/maxPriorityFeePerGas 均可用。
  static const String ethSepoliaRpc =
      'https://ethereum-sepolia-rpc.publicnode.com';

  /// BSC Mainnet RPC
  static const String bscMainnetRpc = 'https://bsc-dataseed1.binance.org/';

  /// toncenter API v3 (jetton wallets, transfers, traces). The app's proxy
  /// only forwards v2; v3 is public and rate limited without a key.
  static const String tonCenterV3Mainnet = String.fromEnvironment(
    'TON_V3_MAINNET',
    defaultValue: 'https://toncenter.com/api/v3/',
  );
  static const String tonCenterV3Testnet = String.fromEnvironment(
    'TON_V3_TESTNET',
    defaultValue: 'https://testnet.toncenter.com/api/v3/',
  );

  /// Polygon Mainnet RPC
  static const String polygonMainnetRpc =
      'https://polygon-bor-rpc.publicnode.com';

  /// Arbitrum Mainnet RPC
  static const String arbitrumMainnetRpc = 'https://arb1.arbitrum.io/rpc';

  /// Optimism Mainnet RPC
  static const String optimismMainnetRpc = 'https://mainnet.optimism.io';

  /// Avalanche C-Chain RPC
  static const String avalancheMainnetRpc =
      'https://api.avax.network/ext/bc/C/rpc';

  /// Base Mainnet RPC
  static const String baseMainnetRpc = 'https://mainnet.base.org';

  // ==================== 非 EVM 链 RPC ====================

  /// Solana Mainnet RPC
  static const String solanaMainnetRpc = 'https://api.mainnet-beta.solana.com';

  /// Tron Mainnet RPC
  static const String tronMainnetRpc = 'https://api.trongrid.io';

  // ==================== 安全检查 ====================

  /// 检查是否使用了不安全的 HTTP 连接
  static void validateSecurityInDebug() {
    if (!kDebugMode) return;

    // 所有需要检查的可配置端点（static const 支持运行时覆盖，需纳入检查）
    final checkTargets = <String, String>{
      'BTC_TESTNET_RPC': btcTestnetRpc,
      'BTC_MAINNET_RPC': btcMainnetRpc,
    };

    final insecureEntries = checkTargets.entries
        .where((e) => e.value.startsWith('http://'))
        .map((e) => '${e.key}: ${e.value}')
        .toList();

    if (insecureEntries.isNotEmpty) {
      AppLogger.w(
        'RpcConfig',
        'insecure HTTP connections detected: ${insecureEntries.join(", ")} '
            '— consider upgrading to HTTPS or using VPN/proxy',
      );
    }
  }
}

/// 初始化 RPC 配置
///
/// 注意：ETH RPC 覆盖同步已移至 wallet 侧
/// `syncRpcOverridesToChainUrlMap()`（wallet_chain_registry），由
/// composition root（main.dart）在本函数之后调用——core 不依赖 features。
void initRpcConfig() {
  RpcConfig.validateSecurityInDebug();
}
