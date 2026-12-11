// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/core/security/rpc_endpoint_policy.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/eth_api.dart';
import 'package:n42_wallet/features/wallet/utils/chain/chain_url_registry.dart';

/// Why a custom RPC was refused.
enum CustomRpcFailure { unreachable, chainIdMismatch, genesisUnverified }

/// Outcome of [CustomEvmChain.verifyRpc].
class CustomRpcCheck {
  const CustomRpcCheck.ok(this.genesisHash)
    : failure = null,
      reportedChainId = null;
  const CustomRpcCheck.failed(this.failure, {this.reportedChainId})
    : genesisHash = null;

  final CustomRpcFailure? failure;
  final String? genesisHash;

  /// Chain ID the RPC reported, set for [CustomRpcFailure.chainIdMismatch].
  final int? reportedChainId;

  bool get isOk => failure == null;
}

/// Shared rules for user- or DApp-added EVM networks, so the "add network"
/// page and `wallet_addEthereumChain` apply identical checks.
class CustomEvmChain {
  CustomEvmChain._();

  /// Any built-in or already-added EVM chain using [chainId]? A parallel
  /// custom chain with a reused chain ID mixes nonces and enables replay.
  ///
  /// [customChains] should be the current wallet's custom networks (see
  /// [customNetworks]); unlike built-ins they are not in [allChainUrlMap],
  /// so checking the registry alone lets two custom chains share an ID.
  static bool chainIdExists(
    int chainId, {
    Iterable<Map<String, dynamic>> customChains = const [],
  }) {
    if (builtInKeyFor(chainId) != null) return true;
    return customChains.any((chain) => _chainIdOf(chain) == chainId);
  }

  /// Custom EVM networks already stored in a wallet's `walletMap`.
  static Iterable<Map<String, dynamic>> customNetworks(
    Map<String, dynamic> walletMap,
  ) => walletMap.values.whereType<Map<String, dynamic>>().where((chain) {
    final base = chain['baseInfo'];
    return base is Map && base['custom'] == true;
  });

  static int? _chainIdOf(Map<String, dynamic> chain) {
    Object? cid = chain['mainnetChainID'];
    final base = chain['baseInfo'];
    if (base is Map && base['chainId'] != null) cid = base['chainId'];
    if (cid is int) return cid;
    if (cid is String) return int.tryParse(cid);
    return null;
  }

  /// Registry key of the EVM chain whose mainnet uses [chainId], if any.
  static String? builtInKeyFor(int chainId) {
    for (final entry in allChainUrlMap.entries) {
      final value = entry.value;
      if (value is! Map) continue;
      final base = value['baseInfo'];
      if (base is! Map) continue;
      if (base['blockchainType'] != BlockchainType.Ethereum.name) continue;
      final cid = base['chainId'];
      if (cid == chainId || (cid is String && int.tryParse(cid) == chainId)) {
        return entry.key;
      }
    }
    return null;
  }

  /// Whether a convenience `eth_chainId` probe may be sent to [rpc] before
  /// the user explicitly confirms the endpoint. IDN hostnames must wait for
  /// the confirmation dialog, and malformed/insecure URLs are never probed.
  static bool canProbeRpc(String rpc) {
    if (!RpcEndpointPolicy.isValid(rpc)) return false;
    return !RpcEndpointPolicy.needsHostnameWarning(
      RpcEndpointPolicy.parse(rpc),
    );
  }

  /// Probes [rpc]: it must answer, report [chainId] from `eth_chainId`
  /// (otherwise a malicious RPC could be bound to a mainnet chain ID and
  /// replay signed transactions there), and expose a genesis block whose
  /// hash is pinned as a continuity fingerprint.
  static Future<CustomRpcCheck> verifyRpc(String rpc, int chainId) async {
    final api = EthAPI.init(null, rpc, null);
    final gas = await api.getGasPrice();
    if (gas.error)
      return const CustomRpcCheck.failed(CustomRpcFailure.unreachable);

    final cidRes = await api.baseRPCEth('eth_chainId', [], enableRetry: false);
    final reportedHex = cidRes.valueOrNull?.toString() ?? '';
    final reported = reportedHex.startsWith('0x')
        ? int.tryParse(reportedHex.substring(2), radix: 16)
        : int.tryParse(reportedHex);
    if (cidRes.isFailure || reported == null) {
      return const CustomRpcCheck.failed(CustomRpcFailure.unreachable);
    }
    if (reported != chainId) {
      return CustomRpcCheck.failed(
        CustomRpcFailure.chainIdMismatch,
        reportedChainId: reported,
      );
    }
    try {
      final block = await api.baseRPCEth('eth_getBlockByNumber', [
        '0x0',
        false,
      ], enableRetry: false);
      return CustomRpcCheck.ok(
        RpcEndpointPolicy.genesisHash(block.valueOrNull),
      );
    } catch (_) {
      return const CustomRpcCheck.failed(CustomRpcFailure.genesisUnverified);
    }
  }

  /// Wallet chain entry for a verified custom network. Custom networks have
  /// no testnet: the former template advertised one with chain ID 3 (the
  /// shut-down Ropsten) and an empty RPC.
  static Map<String, dynamic> buildConfig({
    required String symbol,
    required String name,
    required int decimals,
    required int chainId,
    required String rpc,
    required String genesisHash,
    String browser = '',
  }) {
    final explorer = browser.isEmpty
        ? ''
        : (browser.endsWith('/') ? browser : '$browser/');
    return {
      "showList": true,
      "isTest": false,
      "supportTest": false,
      "addrType": "legacy",
      "pathIndex": 0,
      "pathList": [0],
      "baseInfo": {
        "mKey": symbol,
        "custom": true,
        "genesisHash": genesisHash,
        "blockchainType": BlockchainType.Ethereum.name,
        "coinType": symbol,
        "icon": "",
        "name": name,
        "miniName": symbol,
        "unit": symbol,
        "decimals": decimals,
        "balance": "0",
        "balance_test": "0",
        "coinPrice": 0.0,
        "percentage": 0.0,
        "isContract": false,
        "path": {"legacy": "m/44'/60'/0'/0/0"},
        "service": rpc,
        "service_test": "",
        "chainId": chainId,
        "chainId_test": 0,
        "contract": "",
        "contract_test": "",
        "canEdit": true,
        "rules": "ERC20",
        "browser": explorer,
      },
      "mainnetChainID": chainId,
      "testnetChainID": 0,
      "testnetIndex": 0,
      "testnets": [
        {
          "testnetWS": "",
          "testnetRPC": "",
          "testnetChainID": 0,
          "testnetContract": <String, dynamic>{},
        },
      ],
      "mainnets": <String, dynamic>{},
    };
  }
}
