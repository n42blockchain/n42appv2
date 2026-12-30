// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.
//
// Author: Jiang Yiwei

import 'package:flutter/foundation.dart';

import 'package:n42_wallet/core/utils/app_logger.dart';

/// Application Configuration
///
/// Centralized configuration management for the N42 Wallet application.
/// Contains API endpoints, environment flags, and app-wide constants.
///
/// ## Environment Management
/// - [isOnline]: Controls production vs test environment
/// - Use environment variables or build flavors in production
class AppConfig {
  AppConfig._();

  // ============ Wallet Constants ============

  /// Maximum wallet name length
  static const int walletNameMaxLength = 12;

  /// Minimum wallet password length
  static const int walletPasswordLength = 8;

  // ============ IPFS Credentials ============
  // Loaded from environment variables at build time:
  //   --dart-define=IPFS_USERNAME=xxx --dart-define=IPFS_PASSWORD=xxx
  static const String ipfsUsername = String.fromEnvironment('IPFS_USERNAME');
  static const String ipfsPassword = String.fromEnvironment('IPFS_PASSWORD');

  // ============ Environment Flags ============

  /// Whether to enable app update checking
  static bool isOpenAppUpdate = true;

  /// Use test chain for NFT (true = testnet, false = mainnet)
  static bool nftIsTestChain = false;

  /// Use mainnet for mining
  static bool isMainChainMining = true;

  /// Whether swap entry points (Buy N42 / DEX Swap) are shown to the user.
  /// Apple App Store review (Guideline 3.1.5, cryptocurrency exchanges)
  /// scrutinizes in-app DEX/exchange features heavily, so iOS builds hide
  /// all swap entry points; Android keeps them.
  /// dart:io Platform 在 Web 上直接抛 Unsupported operation，必须先挡 kIsWeb。
  static bool get swapFeatureEnabled =>
      kIsWeb || defaultTargetPlatform != TargetPlatform.iOS;

  /// Whether Points (loyalty) and Airdrops entry points are shown.
  /// Removed from iOS builds after App Store review (Guideline 2.1);
  /// Android keeps them.
  static bool get pointsAirdropEnabled =>
      kIsWeb || defaultTargetPlatform != TargetPlatform.iOS;

  /// Only an explicit Matrix room can enable the Chat check-in pilot.
  static String? checkInRoom(String room) =>
      pointsAirdropEnabled &&
          room.length <= 255 &&
          RegExp(r'^![^\s/?#]+$').hasMatch(room)
      ? room
      : null;

  /// Production environment flag.
  /// Use `--dart-define=ENV=development` to switch to test endpoints.
  static const bool isOnline =
      String.fromEnvironment('ENV', defaultValue: 'production') !=
      'development';

  /// N42 ID Hub URL. Production builds use the deployed service by default.
  ///
  /// Device and development builds may override it, for example with
  /// `--dart-define=ID_HUB_URL=https://id-dev.n42.world`. Supplying an empty value
  /// explicitly disables the feature and preserves the graceful-degradation
  /// path for incident response.
  static const String idHubUrl = String.fromEnvironment(
    'ID_HUB_URL',
    defaultValue: 'https://id.n42.world',
  );

  static const String idHubMainnetChainCaip2 = 'eip155:94';
  static const String idHubTestnetChainCaip2 = 'eip155:1142';
  static String get idHubChainCaip2 =>
      isOnline ? idHubMainnetChainCaip2 : idHubTestnetChainCaip2;

  /// Optional additional exact host for device-test QR codes. This must only be
  /// supplied to development builds and must never replace the permanent hosts.
  static const String idHubAllowedHost = String.fromEnvironment(
    'ID_HUB_ALLOWED_HOST',
  );

  /// Hosts a scanned `n42id://` QR is allowed to point its `hub` param at. A
  /// hard allowlist so a phishing QR cannot make the wallet POST a signature to
  /// an attacker-controlled server. Compared by exact host.
  static const List<String> idHubAllowedHosts = [
    'id.n42.world',
    'id-dev.n42.world',
    if (idHubAllowedHost != '') idHubAllowedHost,
  ];

  // ============ API Endpoints ============

  static const Map<String, dynamic> apiUrl = {
    'walletName': 'N42Wallet',
    'n42Browser': 'https://www.n42.world',
    // Onramper proxy. Upstream currently returns 502; tracked server-side.
    'walletBuyHostV2': 'https://api.n42.world/otc/r/onramper/url',

    // Market API
    'marketHost': {
      'main': 'https://api.n42.world/market/v1',
      'test': 'https://5.78.28.90:9398/v1', // TODO(production): Replace with domain name
    },

    // NFT API
    'nftHost': {
      'main': 'https://api.n42.world/nft-market',
      'test': 'https://5.78.28.90:9397', // TODO(production): Replace with domain name
    },

    // Activity API
    'activiteHost': {
      'main': 'https://api.n42.world/activity/v1',
      'test': 'https://5.78.28.90:9390/v1', // TODO(production): Replace with domain name
    },

    // Mining API
    'groupMiningHost': {
      'main': 'https://api.n42.world/activity',
      'test': 'https://5.78.28.90:9390', // TODO(production): Replace with domain name
    },

    // User Center API
    'userInfoHost': {
      'main': 'https://api.n42.world/user',
      'test': 'https://5.78.28.90:9393', // TODO(production): Replace with domain name
    },

    // Unified-identity N42 ID Hub. A build-time override can point device
    // testing at id-dev or explicitly disable the integration.
    'idHubHost': {'main': idHubUrl, 'test': idHubUrl},

    // IPFS — uploads go through the n42 cluster, reads through the public
    // gateway (writable cluster doesn't expose a permissioned read path).
    'ipfsHost': 'https://api.n42.world',
    'ipfsAddress': 'https://ipfs.io/ipfs/',

    // Wallet/Token API
    'walletDataUri': {
      'main': 'https://api.n42.world/wallet/',
      'test': 'https://5.78.28.90:9492/', // TODO(production): Replace with domain name
    },

    // Exchange/Swap API
    'exchangeHost': {
      'main': 'https://api.n42.world/swap',
      'test': 'https://5.78.28.90:9391', // TODO(production): Replace with domain name
    },

    // News API endpoint key was removed; NewsApi now reads public RSS
    // feeds directly (see lib/features/news/api/news_api.dart).

    // TRON API
    'tronUri': 'https://api.trongrid.io',

    // 1inch Swap
    'swap1inch': 'https://api.1inch.dev/',

    // Block Explorer API
    'blockBrowserHost': {
      'main': 'https://mainnet.n42.world',
      'test': 'https://testnet.n42.world',
    },

    // Face API
    'face': 'https://api.n42.world/face',

    // CoinGecko API (for stablecoin prices)
    'coinGeckoApi': 'https://api.coingecko.com/api/v3',
  };

  // ============ Mining Network ============

  /// Mining node WebSocket URL
  /// Override via --dart-define=MINING_WS_URL=wss://yournode:port/
  static const String miningWebSocketUrl = String.fromEnvironment(
    'MINING_WS_URL',
    defaultValue: 'wss://testws2.n42.world',
  );

  /// Mining node RPC URL
  /// Override via --dart-define=MINING_RPC_URL=https://yournode:port
  static const String miningRpcUrl = String.fromEnvironment(
    'MINING_RPC_URL',
    defaultValue: 'https://testrpc2.n42.world',
  );

  // ============ Helper Methods ============

  /// Get API URL based on online/offline environment
  static String getApiUrlOnline(String key) {
    final endpoint = apiUrl[key];
    if (endpoint is Map) {
      return isOnline ? endpoint['main'] : endpoint['test'];
    }
    return endpoint?.toString() ?? '';
  }

  /// Get current environment name
  static String get environmentName => isOnline ? 'Production' : 'Development';

  // ============ Security Validation ============

  /// 在 Debug 模式下检查明文 WebSocket 和裸 IP 配置
  ///
  /// ws:// URLs 需升级为 wss://，裸 IP 需替换为带合法 TLS 证书的域名。
  /// 这些问题需在服务端完成 TLS 配置后修改对应 URL。
  static void validateUrlsInDebug() {
    if (!kDebugMode) return;

    final warnings = <String>[];

    // 检查 Mining WebSocket
    if (miningWebSocketUrl.startsWith('ws://')) {
      warnings.add(
        'miningWebSocketUrl uses unencrypted ws:// ($miningWebSocketUrl)'
        ' — override via --dart-define=MINING_WS_URL=wss://...',
      );
    }

    // 检查 Mining RPC
    if (miningRpcUrl.startsWith('http://')) {
      warnings.add(
        'miningRpcUrl uses unencrypted http:// ($miningRpcUrl)'
        ' — override via --dart-define=MINING_RPC_URL=https://...',
      );
    }

    if (warnings.isNotEmpty) {
      AppLogger.w(
        'AppConfig',
        'network security warnings: ${warnings.join("; ")}',
      );
    }
  }
}

/// 应用配置初始化
///
/// 在应用启动时调用以验证 URL 安全性配置
void initAppConfig() {
  AppConfig.validateUrlsInDebug();
}
