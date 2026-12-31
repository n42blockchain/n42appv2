import 'dart:convert';
import 'dart:math';

import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:n42_wallet/core/utils/abi_string.dart';

export 'package:n42_wallet/core/utils/abi_string.dart'
    show decodeAbiStringOrBytes32;

import 'dart:typed_data';

import 'package:http/http.dart';
import 'package:n42_wallet/core/config/proxy_config.dart';
import 'package:n42_wallet/core/providers/service_providers.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/provider/wallet_action_provider.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart'
    show selectedWalletIndexProvider, wapBridgeProvider;
import 'package:n42_wallet/core/di/provider_container.dart' show globalProviderContainer;
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:eip712/eip712.dart';
import 'package:web3dart/json_rpc.dart' show RPCError;
import 'package:web3dart/web3dart.dart' as web3;
import 'package:web3dart/web3dart.dart' show bytesToHex;
import 'package:wallet/wallet.dart' as wallet_types;
import 'package:n42_wallet/core/security/rpc_endpoint_policy.dart';
import 'package:n42_wallet/core/security/siwe_message.dart';
import 'package:n42_wallet/features/wallet/utils/chain/chain_url_registry.dart';
import 'package:n42_wallet/features/wallet/utils/chain/custom_evm_chain.dart';

/// Callback to show a signing confirmation dialog.
/// Returns `true` if the user approved, `false` if rejected.
typedef DAppSigningCallback = Future<bool> Function({
  required String origin,
  required String method,
  required Map<String, dynamic> details,
});

class DAppRequestHandler {
  final List<CoinModel> ethCoinModels;
  int _selectedChainIndex;
  int _chainRevision = 0;
  bool _isDisposed = false;
  final Trustdart _trustdart = Trustdart();

  web3.Web3Client? _web3client;

  /// Fallback origin when [handleRequest] is called without one.
  /// 多标签浏览器必须改用 handleRequest 的 origin 参数——该字段是共享可变
  /// 状态，等待用户确认期间会被另一标签的请求覆盖。
  String dappOrigin = 'DApp';

  DAppRequestHandler({required this.ethCoinModels, int initialChainIndex = 0})
    : _selectedChainIndex = initialChainIndex;

  /// Currently selected chain's hex chain ID (e.g. "0x1")
  String get chainIdHex {
    if (ethCoinModels.isEmpty) return '0x1';
    final cm = ethCoinModels[_selectedChainIndex];
    final id = cm.isTest ? cm.coin['chainId_test'] : cm.coin['chainId'];
    return '0x${id.toRadixString(16)}';
  }

  /// Currently selected chain's integer chain ID
  int get chainIdInt {
    if (ethCoinModels.isEmpty) return 1;
    final cm = ethCoinModels[_selectedChainIndex];
    return cm.isTest ? cm.coin['chainId_test'] : cm.coin['chainId'];
  }

  /// Current wallet address
  String get address {
    if (ethCoinModels.isEmpty) return '';
    return ethCoinModels[_selectedChainIndex].address.toString();
  }

  /// Current selected chain index
  int get selectedChainIndex => _selectedChainIndex;

  /// Get the RPC URL for the current chain
  String get _rpcUrl {
    final cm = ethCoinModels[_selectedChainIndex];
    return cm.isTest ? cm.coin['service_test'] : cm.coin['service'];
  }

  /// Callback for signing requests — set by BrowserPage
  DAppSigningCallback? onSigningRequest;

  /// Handle a DApp JSON-RPC request and return the result.
  /// Throws on error (caller converts to JSON-RPC error).
  ///
  /// [origin] 是发起请求页面的 origin；多标签场景每个请求都必须显式传入，
  /// 否则回落到共享的 [dappOrigin]（可能被并发请求覆盖）。
  Future<dynamic> handleRequest(
    String method,
    List<dynamic> params, {
    String? origin,
    bool Function()? isRequestActive,
  }) async {
    final requestOrigin = origin ?? dappOrigin;
    final requestRevision = _chainRevision;
    final requestAddress = address.toLowerCase();
    final requestChain = chainIdInt;
    void validateRequest() {
      if (_isDisposed ||
          _chainRevision != requestRevision ||
          address.toLowerCase() != requestAddress ||
          chainIdInt != requestChain ||
          !(isRequestActive?.call() ?? true)) {
        throw {
          'code': 4001,
          'message': 'Request context changed; retry the request',
        };
      }
    }

    validateRequest();
    switch (method) {
      case 'eth_requestAccounts':
      case 'eth_accounts':
        return [address];

      case 'eth_chainId':
        return chainIdHex;

      case 'net_version':
        return chainIdInt.toString();

      case 'eth_coinbase':
        return address;

      case 'wallet_switchEthereumChain':
        return _handleSwitchChain(params);

      case 'wallet_addEthereumChain':
        return _handleAddChain(params, requestOrigin, validateRequest);

      case 'wallet_watchAsset':
        return _handleWatchAsset(params, requestOrigin, validateRequest);

      case 'personal_sign':
        return LocalAnalytics.instance.measure(
          ProductMetric.dappSign,
          () => _handlePersonalSign(params, requestOrigin, validateRequest),
        );

      case 'eth_sign':
        // eth_sign is dangerous (signs arbitrary data) — reject by default
        throw Exception(
          'eth_sign is disabled for security reasons. Use personal_sign instead.',
        );

      case 'eth_signTypedData':
      case 'eth_signTypedData_v3':
      case 'eth_signTypedData_v4':
        return LocalAnalytics.instance.measure(
          ProductMetric.dappSign,
          () => _handleSignTypedData(
            method,
            params,
            requestOrigin,
            validateRequest,
          ),
        );

      case 'eth_sendTransaction':
        return _handleSendTransaction(params, requestOrigin, validateRequest);

      case 'wallet_getCapabilities':
        return _handleGetCapabilities(params);

      case 'wallet_sendCalls':
        return _handleSendCalls(params, requestOrigin, validateRequest);

      case 'wallet_getCallsStatus':
        return _handleGetCallsStatus(params, requestOrigin);

      case 'eth_signTransaction':
        return LocalAnalytics.instance.measure(
          ProductMetric.dappSign,
          () => _handleSignTransaction(params, requestOrigin, validateRequest),
        );

      // RPC pass-through methods
      case 'eth_call':
      case 'eth_getBalance':
      case 'eth_getTransactionCount':
      case 'eth_getTransactionReceipt':
      case 'eth_getTransactionByHash':
      case 'eth_blockNumber':
      case 'eth_getBlockByNumber':
      case 'eth_getBlockByHash':
      case 'eth_gasPrice':
      case 'eth_estimateGas':
      case 'eth_getCode':
      case 'eth_getLogs':
      case 'eth_getStorageAt':
      case 'eth_maxPriorityFeePerGas':
      case 'eth_feeHistory':
        return _forwardToRpc(method, params);

      default:
        // Reject unknown methods instead of blindly forwarding
        throw {'code': -32601, 'message': 'Method not supported: $method'};
    }
  }

  // ── Chain switching ────────────────────────────────────────────────────────

  /// Parses the `chainId` hex quantity from switch/add chain params.
  static int _parseChainIdParam(List<dynamic> params) {
    if (params.isEmpty) {
      throw {'code': -32602, 'message': 'Missing params'};
    }
    final chainParam = params[0];
    if (chainParam is! Map) {
      throw {'code': -32602, 'message': 'Invalid chain params'};
    }
    final chainIdRaw = chainParam['chainId'];
    if (chainIdRaw is! String) {
      throw {'code': -32602, 'message': 'Invalid chainId'};
    }
    // EIP-1193 hex quantity 的 "0x" 前缀大小写均合法，剥前缀需大小写不敏感
    // （十六进制数字本身 int.tryParse(radix:16) 已天然兼容大小写）
    final chainIdStripped =
        chainIdRaw.startsWith('0x') || chainIdRaw.startsWith('0X')
        ? chainIdRaw.substring(2)
        : chainIdRaw;
    final targetChainId = int.tryParse(chainIdStripped, radix: 16);
    if (targetChainId == null || targetChainId <= 0) {
      throw {'code': -32602, 'message': 'Invalid chainId format'};
    }
    return targetChainId;
  }

  int? _indexOfChain(int chainId) {
    for (int i = 0; i < ethCoinModels.length; i++) {
      final cm = ethCoinModels[i];
      final cmChainId = cm.isTest
          ? cm.coin['chainId_test']
          : cm.coin['chainId'];
      if (cmChainId == chainId) return i;
    }
    return null;
  }

  String? _handleSwitchChain(List<dynamic> params) {
    final finish = LocalAnalytics.instance.start(ProductMetric.networkSwitch);
    try {
      final result = _switchChain(params);
      finish(ProductResult.success);
      return result;
    } catch (_) {
      finish(ProductResult.rejected);
      rethrow;
    }
  }

  String? _switchChain(List<dynamic> params) {
    final targetChainId = _parseChainIdParam(params);
    final i = _indexOfChain(targetChainId);
    if (i == null) throw {'code': 4902, 'message': 'Unrecognized chain ID'};
    if (_selectedChainIndex != i) _chainRevision++;
    _selectedChainIndex = i;
    _web3client?.dispose();
    _web3client = null;
    return null; // success (null means no error)
  }

  /// Chain added by the last `wallet_addEthereumChain`, to be switched to
  /// once the browser rebuilds the handler with the new wallet chain list.
  int? _chainToSwitchAfterAdd;

  /// Returns and clears the chain to switch to after an add (see above).
  int? takeChainToSwitchAfterAdd() {
    final id = _chainToSwitchAfterAdd;
    _chainToSwitchAfterAdd = null;
    return id;
  }

  /// EIP-3085. A chain already in the wallet is simply switched to. A
  /// built-in chain is added from the wallet's own registry (the DApp's RPC
  /// is ignored). Anything else becomes a custom network only after the user
  /// approves it and its RPC proves the requested chain ID and genesis.
  Future<String?> _handleAddChain(
    List<dynamic> params,
    String origin,
    void Function() validateRequest,
  ) async {
    final chainId = _parseChainIdParam(params);
    if (_indexOfChain(chainId) != null) return _handleSwitchChain(params);
    final request = params[0] as Map;

    final builtInKey = CustomEvmChain.builtInKeyFor(chainId);
    if (builtInKey != null) {
      final wap = globalProviderContainer.read(wapBridgeProvider);
      final config = json.decode(
        json.encode(allChainUrlMap[builtInKey]),
      ) as Map<String, dynamic>;
      final base = config['baseInfo'] as Map<String, dynamic>;
      final approved = await _requestApproval(
        origin: origin,
        method: 'wallet_addEthereumChain',
        details: {
          'name': base['name'],
          'symbol': base['unit'],
          'chainId': chainId,
          'rpc': Uri.tryParse('${base['service']}')?.host ?? '',
          'builtIn': true,
        },
      );
      if (!approved) throw {'code': 4001, 'message': 'User rejected'};
      validateRequest();
      await wap.addWalletChain(config);
      _chainToSwitchAfterAdd = chainId;
      return null;
    }

    final name = request['chainName']?.toString().trim() ?? '';
    final currency = request['nativeCurrency'];
    final symbol = currency is Map
        ? currency['symbol']?.toString().trim().toUpperCase() ?? ''
        : '';
    final decimals = currency is Map ? currency['decimals'] : null;
    final rpcs = request['rpcUrls'];
    final rpc = rpcs is List && rpcs.isNotEmpty ? rpcs.first.toString() : '';
    final explorers = request['blockExplorerUrls'];
    final explorer = explorers is List && explorers.isNotEmpty
        ? explorers.first.toString()
        : '';
    if (name.isEmpty || name.length > 30) {
      throw {'code': -32602, 'message': 'Invalid chainName'};
    }
    if (!RegExp(r'^[A-Z0-9]{1,10}$').hasMatch(symbol)) {
      throw {'code': -32602, 'message': 'Invalid nativeCurrency.symbol'};
    }
    // The wallet supports custom EVM gas tokens with 18 decimals.
    if (decimals != 18) {
      throw {'code': -32602, 'message': 'nativeCurrency.decimals must be 18'};
    }
    if (!RpcEndpointPolicy.isValid(rpc)) {
      throw {'code': -32602, 'message': 'rpcUrls must contain an https URL'};
    }
    if (explorer.isNotEmpty &&
        !(Uri.tryParse(explorer)?.isScheme('https') ?? false)) {
      throw {'code': -32602, 'message': 'Invalid blockExplorerUrls'};
    }
    final wap = globalProviderContainer.read(wapBridgeProvider);
    final owner = wap.walletDataOwnerUuid;
    final wallet = wap.isWalletReady ? wap.walletInfo : null;
    void validateNetworkSlot() {
      if (wallet == null ||
          !wap.isWalletReady ||
          wap.walletDataOwnerUuid != owner ||
          !identical(wap.walletInfo, wallet)) {
        throw {'code': 4001, 'message': 'Wallet changed; retry the request'};
      }
      final chains = wap.walletMap;
      if (allChainUrlMap[symbol] != null || chains[symbol] != null) {
        throw {'code': -32602, 'message': 'Symbol already used by a network'};
      }
      if (CustomEvmChain.chainIdExists(
        chainId,
        customChains: CustomEvmChain.customNetworks(chains),
      )) {
        throw {'code': -32602, 'message': 'Chain ID already used by a network'};
      }
    }

    validateNetworkSlot();

    final endpoint = RpcEndpointPolicy.parse(rpc);
    final approved = await _requestApproval(
      origin: origin,
      method: 'wallet_addEthereumChain',
      details: {
        'name': name,
        'symbol': symbol,
        'chainId': chainId,
        'rpc': endpoint.host,
        'builtIn': false,
        'idnHost': RpcEndpointPolicy.needsHostnameWarning(endpoint)
            ? endpoint.host
            : null,
      },
    );
    if (!approved) throw {'code': 4001, 'message': 'User rejected'};
    validateRequest();

    final check = await CustomEvmChain.verifyRpc(rpc, chainId);
    if (!check.isOk) {
      throw {
        'code': -32603,
        'message': switch (check.failure!) {
          CustomRpcFailure.unreachable => 'RPC is unreachable',
          CustomRpcFailure.chainIdMismatch =>
            'RPC reports chain ID ${check.reportedChainId}, not $chainId',
          CustomRpcFailure.genesisUnverified => 'RPC genesis unverified',
        },
      };
    }
    validateRequest();
    validateNetworkSlot();
    await wap.addWalletChain(
      CustomEvmChain.buildConfig(
        symbol: symbol,
        name: name,
        decimals: 18,
        chainId: chainId,
        rpc: rpc,
        genesisHash: check.genesisHash!,
        browser: explorer,
      ),
    );
    _chainToSwitchAfterAdd = chainId;
    return null;
  }

  // ── Signing methods ────────────────────────────────────────────────────────

  Future<String> _handlePersonalSign(
    List<dynamic> params,
    String origin,
    void Function() validateRequest,
  ) async {
    // 裸字符串会被上层归一化为 -32603，参数校验失败按规范应报 -32602
    if (params.length < 2) {
      throw {'code': -32602, 'message': 'Invalid params'};
    }
    final rawData = params[0] as String;
    // Verify the requested address matches our wallet
    final requestedAddress = (params[1] as String).toLowerCase();
    if (requestedAddress != address.toLowerCase()) {
      throw {'code': -32602, 'message': 'Address mismatch'};
    }
    final stripped = web3.strip0x(rawData);
    final encodedMessage = _isValidHex(stripped)
        ? web3.hexToBytes(stripped)
        : Uint8List.fromList(utf8.encode(rawData));
    final siwe = SiweMessage.tryParse(
      utf8.decode(encodedMessage, allowMalformed: true),
    );
    if (siwe != null &&
        (!siwe.matchesOrigin(origin) ||
            siwe.address.toLowerCase() != requestedAddress)) {
      throw {
        'code': 4001,
        'message': 'Sign-in origin or account does not match',
      };
    }
    // Ask user for approval — show the actual DApp origin
    final approved = await _requestApproval(
      origin: origin,
      method: 'personal_sign',
      details: {'message': rawData, 'address': address, 'chainId': chainIdInt},
    );
    if (!approved) throw {'code': 4001, 'message': 'User rejected'};
    validateRequest();

    final privateKey = await _getPrivateKey();
    validateRequest();
    final signedData = privateKey.signPersonalMessageToUint8List(
      encodedMessage,
    );
    return bytesToHex(signedData, include0x: true);
  }

  // eth_sign intentionally removed — dangerous method that signs arbitrary data.
  // DApps should use personal_sign or eth_signTypedData instead.

  Future<String> _handleSignTypedData(
    String method,
    List<dynamic> params,
    String origin,
    void Function() validateRequest,
  ) async {
    if (params.length < 2) {
      throw {'code': -32602, 'message': 'Invalid params'};
    }
    final requestedAddress = (params[0] as String).toLowerCase();
    if (requestedAddress != address.toLowerCase()) {
      throw {'code': -32602, 'message': 'Address mismatch'};
    }
    final jsonData = params[1] as String;

    final approved = await _requestApproval(
      origin: origin,
      method: method,
      details: {'data': jsonData},
    );
    if (!approved) throw {'code': 4001, 'message': 'User rejected'};
    validateRequest();

    final privateKey = await _getPrivateKey();
    validateRequest();

    final Map<String, dynamic> typedData = json.decode(jsonData);
    final typedMessage = TypedMessage.fromJson(typedData);

    final version = method.contains('v3')
        ? TypedDataVersion.v3
        : TypedDataVersion.v4;
    final hash = hashTypedData(typedData: typedMessage, version: version);
    final signature = web3.sign(hash, privateKey.privateKey);

    final r = signature.r.toRadixString(16).padLeft(64, '0');
    final s = signature.s.toRadixString(16).padLeft(64, '0');
    final v = signature.v.toRadixString(16).padLeft(2, '0');
    return '0x$r$s$v';
  }

  // ── Transaction methods ────────────────────────────────────────────────────

  Future<void> _approveTransaction(
    Map<String, dynamic> txMap,
    String origin,
    String method,
    void Function() validateRequest,
  ) async {
    validateRequest();
    // Validate the from address matches our wallet to prevent spoofing
    final txFrom = (txMap['from'] as String?)?.toLowerCase();
    if (txFrom != null &&
        txFrom.isNotEmpty &&
        txFrom != address.toLowerCase()) {
      throw {'code': -32602, 'message': 'From address does not match wallet'};
    }

    final chain = ethCoinModels[_selectedChainIndex];
    final approved = await _requestApproval(
      origin: origin,
      method: method,
      // Chain identity lets the sheet simulate the call (balance changes).
      details: {
        ...txMap,
        'coinType': chain.config.coinType,
        'isTest': chain.isTest,
      },
    );
    if (!approved) throw {'code': 4001, 'message': 'User rejected'};
    validateRequest();
  }

  Future<(Map<String, dynamic>, web3.EthPrivateKey, web3.Web3Client)>
  _prepareTx(
    List<dynamic> params,
    String origin,
    String method,
    void Function() validateRequest,
  ) async {
    if (params.isEmpty || params.first is! Map<String, dynamic>) {
      throw {'code': -32602, 'message': 'Invalid transaction'};
    }
    final txMap = params.first as Map<String, dynamic>;
    await _approveTransaction(txMap, origin, method, validateRequest);
    final privateKey = await _getPrivateKey();
    validateRequest();
    final web3client = await _getWeb3Client();
    validateRequest();
    return (txMap, privateKey, web3client);
  }

  Future<String> _handleSendTransaction(
    List<dynamic> params,
    String origin,
    void Function() validateRequest,
  ) async {
    final (txMap, privateKey, web3client) = await _prepareTx(
      params,
      origin,
      'eth_sendTransaction',
      validateRequest,
    );

    final transaction = _buildTransaction(txMap);
    final cm = ethCoinModels[_selectedChainIndex];
    final signed = await web3client.signTransaction(
      privateKey,
      transaction,
      chainId: cm.isTest ? cm.coin['chainId_test'] : cm.coin['chainId'],
    );
    // Nonce/gas lookups during signing can outlive the originating page.
    validateRequest();
    return web3client.sendRawTransaction(signed);
  }

  Future<String> _handleSignTransaction(
    List<dynamic> params,
    String origin,
    void Function() validateRequest,
  ) async {
    final (txMap, privateKey, web3client) = await _prepareTx(
      params,
      origin,
      'eth_signTransaction',
      validateRequest,
    );

    final transaction = _buildTransaction(txMap);
    final signed = await web3client.signTransaction(
      privateKey,
      transaction,
      chainId: chainIdInt,
    );
    validateRequest();
    return bytesToHex(signed, include0x: true);
  }

  // ── EIP-747 wallet_watchAsset ─────────────────────────────────────────────

  /// Adds an ERC-20 token to the wallet after the user confirms.
  ///
  /// Symbol and decimals are read from the contract on the current chain;
  /// the DApp's values are only compared, never trusted, so a page cannot
  /// plant a token that mislabels its units or impersonates another ticker.
  /// The DApp-supplied image URL is ignored.
  Future<bool> _handleWatchAsset(
    List<dynamic> params,
    String origin,
    void Function() validateRequest,
  ) async {
    final request = params.isNotEmpty ? params.first : null;
    if (request is! Map) {
      throw {'code': -32602, 'message': 'Invalid wallet_watchAsset params'};
    }
    if (request['type']?.toString().toUpperCase() != 'ERC20') {
      throw {'code': -32602, 'message': 'Only ERC20 assets are supported'};
    }
    final options = request['options'];
    final contract = options is Map ? options['address']?.toString() : null;
    if (contract == null ||
        !RegExp(r'^0x[0-9a-fA-F]{40}$').hasMatch(contract)) {
      throw {'code': -32602, 'message': 'Invalid token address'};
    }

    final chainModel = ethCoinModels[_selectedChainIndex];
    final coinType = chainModel.config.coinType;
    final wap = globalProviderContainer.read(wapBridgeProvider);
    final chain = (wap.walletMap[coinType.toUpperCase()] as Map?)
        ?.cast<String, dynamic>();
    if (chain == null) {
      throw {'code': 4901, 'message': 'Chain not available in this wallet'};
    }
    final selectedId = chainIdInt;
    final suggestedId = options['chainId'];
    if (suggestedId != null && suggestedId != selectedId) {
      throw {
        'code': 4902,
        'message': 'Asset chain is not the selected network',
      };
    }
    final rpc = _rpcUrl;
    final key = contract.toUpperCase();
    Object? existing = chain['mainnets'];
    if (chain['isTest'] == true) {
      final testnets = chain['testnets'];
      final first = testnets is List && testnets.isNotEmpty
          ? testnets.first
          : null;
      existing = first is Map ? first['testnetContract'] : null;
    }
    if (existing is Map && existing[key] != null) return true;

    final String symbol;
    final int decimals;
    try {
      final rpcId = await _forwardToRpc('eth_chainId', [], rpc: rpc);
      if (rpcId is! String ||
          !RegExp(r'^0x[0-9a-fA-F]{1,16}$').hasMatch(rpcId) ||
          BigInt.parse(rpcId.substring(2), radix: 16) !=
              BigInt.from(selectedId)) {
        throw const FormatException('RPC chain ID mismatch');
      }
      final code = await _forwardToRpc('eth_getCode', [
        contract,
        'latest',
      ], rpc: rpc);
      if (code is! String ||
          code.length > 2097154 ||
          !RegExp(r'^0x(?:[0-9a-fA-F]{2})+$').hasMatch(code)) {
        throw const FormatException('Missing contract code');
      }
      final rawSymbol = await _forwardToRpc('eth_call', [
        {'to': contract, 'data': '0x95d89b41'},
        'latest',
      ], rpc: rpc);
      final rawDecimals = await _forwardToRpc('eth_call', [
        {'to': contract, 'data': '0x313ce567'},
        'latest',
      ], rpc: rpc);
      symbol = decodeAbiStringOrBytes32(rawSymbol);
      if (rawDecimals is! String ||
          !RegExp(r'^0x[0-9a-fA-F]{64}$').hasMatch(rawDecimals)) {
        throw const FormatException('Invalid token decimals');
      }
      final precision = BigInt.parse(rawDecimals.substring(2), radix: 16);
      if (precision > BigInt.from(36))
        throw const FormatException('Unsupported precision');
      decimals = precision.toInt();
    } catch (_) {
      throw {'code': -32602, 'message': 'Not an ERC20 token on this network'};
    }
    if (symbol.isEmpty || decimals < 0 || decimals > 36) {
      throw {'code': -32602, 'message': 'Not an ERC20 token on this network'};
    }
    validateRequest();

    final claimedSymbol = options['symbol']?.toString();
    final claimedDecimals = int.tryParse('${options['decimals']}');
    final approved = await _requestApproval(
      origin: origin,
      method: 'wallet_watchAsset',
      details: {
        'contract': contract,
        'symbol': symbol,
        'decimals': decimals,
        'network': chainModel.coin['name']?.toString() ?? coinType,
        'mismatch':
            (claimedSymbol != null && claimedSymbol != symbol) ||
            (claimedDecimals != null && claimedDecimals != decimals),
      },
    );
    if (!approved) {
      throw {'code': 4001, 'message': 'User rejected the request'};
    }
    validateRequest();

    await wap.addConfirmedWalletToken(
      parent: chainModel,
      contract: contract,
      symbol: symbol,
      decimals: decimals,
      validateRequest: validateRequest,
    );
    return true;
  }

  // ── EIP-5792 wallet_sendCalls ─────────────────────────────────────────────

  static const _callsVersion = '2.0.0';
  static const _maxCallsPerBundle = 10;

  final _bundles = <(String, String, String), _CallBundle>{};

  /// This wallet's accounts are EOAs: calls run one after another, never
  /// atomically, so every chain reports `atomic: unsupported`.
  Map<String, dynamic> _handleGetCapabilities(List<dynamic> params) {
    if (params.isEmpty ||
        params.first.toString().toLowerCase() != address.toLowerCase()) {
      throw {'code': 4100, 'message': 'Unauthorized account'};
    }
    final requested = params.length > 1 && params[1] is List
        ? (params[1] as List).map((e) => e.toString().toLowerCase()).toSet()
        : null;
    return {
      for (final cm in ethCoinModels)
        '0x${(cm.isTest ? cm.coin['chainId_test'] : cm.coin['chainId']).toRadixString(16)}':
            {
              'atomic': {'status': 'unsupported'},
            },
    }..removeWhere((k, _) => requested != null && !requested.contains(k));
  }

  /// Sends each call as its own `eth_sendTransaction`, so every call keeps
  /// the normal approval, simulation and signing checks.
  Future<Map<String, String>> _handleSendCalls(
    List<dynamic> params,
    String origin,
    void Function() validateRequest,
  ) async {
    final request = params.isNotEmpty ? params.first : null;
    if (request is! Map || request['calls'] is! List) {
      throw {'code': -32602, 'message': 'Invalid wallet_sendCalls params'};
    }
    if (request['atomicRequired'] == true) {
      throw {'code': 5760, 'message': 'Atomicity not supported'};
    }
    if (request['version'] != _callsVersion ||
        request['atomicRequired'] is! bool) {
      throw {'code': -32602, 'message': 'Invalid bundle version or atomicity'};
    }
    void checkCapabilities(Object? capabilities) {
      if (capabilities == null) return;
      if (capabilities is! Map) {
        throw {'code': -32602, 'message': 'Invalid capabilities'};
      }
      if (capabilities.values.any((c) => c is! Map || c['optional'] != true)) {
        throw {'code': 5700, 'message': 'Unsupported non-optional capability'};
      }
    }

    checkCapabilities(request['capabilities']);
    final chain = request['chainId']?.toString() ?? '';
    if (chain.toLowerCase() != chainIdHex.toLowerCase()) {
      throw {'code': 5710, 'message': 'Unsupported chain ID'};
    }
    final from = request['from']?.toString();
    if (from != null && from.toLowerCase() != address.toLowerCase()) {
      throw {'code': 4100, 'message': 'Unauthorized account'};
    }
    final calls = (request['calls'] as List).cast<Object?>();
    if (calls.isEmpty || calls.length > _maxCallsPerBundle) {
      throw {'code': 5740, 'message': 'Bundle too large'};
    }
    final id = request['id'] ?? _newBundleId();
    if (id is! String || id.isEmpty || id.length > 8194) {
      throw {'code': -32602, 'message': 'Invalid bundle ID'};
    }
    final key = (origin, address.toLowerCase(), id);
    if (_bundles.containsKey(key)) {
      throw {'code': 5720, 'message': 'Duplicate bundle ID'};
    }
    final transactions = <Map<String, dynamic>>[];
    for (final call in calls) {
      if (call is! Map) throw {'code': -32602, 'message': 'Invalid call'};
      checkCapabilities(call['capabilities']);
      final to = call['to'];
      final data = call['data'];
      final value = call['value'];
      if ((to != null &&
              (to is! String ||
                  !RegExp(r'^0x[0-9a-fA-F]{40}$').hasMatch(to))) ||
          (data != null &&
              (data is! String ||
                  !RegExp(r'^0x(?:[0-9a-fA-F]{2})*$').hasMatch(data))) ||
          (value != null &&
              (value is! String ||
                  !RegExp(r'^0x(?:0|[1-9a-fA-F][0-9a-fA-F]{0,63})$')
                      .hasMatch(value)))) {
        throw {'code': -32602, 'message': 'Invalid call'};
      }
      final tx = <String, dynamic>{
        'from': address,
        'to': ?to,
        'data': ?data,
        'value': ?value,
      };
      transactions.add(tx);
    }
    final bundle = _CallBundle(chainIdInt, _rpcUrl, calls.length);
    _bundles[key] = bundle;
    try {
      for (final tx in transactions) {
        await _approveTransaction(
          tx,
          origin,
          'eth_sendTransaction',
          validateRequest,
        );
      }
      final signer = await _getPrivateKey();
      validateRequest();
      final client = await _getWeb3Client();
      for (final tx in transactions) {
        validateRequest();
        final signed = await client.signTransaction(
          signer,
          _buildTransaction(tx),
          chainId: bundle.chainId,
        );
        validateRequest();
        // A timeout may happen after the node accepted the transaction.
        final hash = web3.bytesToHex(web3.keccak256(signed), include0x: true);
        bundle.hashes.add(hash);
        try {
          final reported = await client.sendRawTransaction(signed);
          if (reported.toLowerCase() != hash) break;
        } on RPCError catch (error) {
          final message = error.message.toLowerCase();
          if (message.contains('insufficient funds') ||
              message.contains('intrinsic gas too low') ||
              message.contains('invalid sender') ||
              message.contains('max fee per gas less than block base fee')) {
            bundle.hashes.removeLast();
          }
          rethrow;
        }
      }
    } catch (_) {
      if (bundle.hashes.isEmpty) {
        _bundles.remove(key);
        rethrow;
      }
    } finally {
      bundle.submitting = false;
    }
    return {'id': id};
  }

  String _newBundleId() {
    final r = Random.secure();
    return '0x${List.generate(32, (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0')).join()}';
  }

  Future<Map<String, dynamic>> _handleGetCallsStatus(
    List<dynamic> params,
    String origin,
  ) async {
    final id = params.isNotEmpty ? params.first.toString() : '';
    final bundle = _bundles[(origin, address.toLowerCase(), id)];
    if (bundle == null) {
      throw {'code': 5730, 'message': 'Unknown bundle ID'};
    }
    final hashes = List.of(bundle.hashes);
    final receipts = <Map<String, dynamic>>[];
    for (final hash in hashes) {
      final r = await _forwardToRpc('eth_getTransactionReceipt', [
        hash,
      ], rpc: bundle.rpc);
      if (r is Map) receipts.add(Map<String, dynamic>.from(r));
    }
    final ok = receipts.where((r) => r['status'] == '0x1').length;
    // 100 pending · 200 all confirmed · 500 all reverted · 600 partial.
    final int status;
    if (bundle.submitting || receipts.length < hashes.length) {
      status = 100;
    } else if (ok == bundle.callCount) {
      status = 200;
    } else if (ok == 0) {
      status = 500;
    } else {
      status = 600;
    }
    return {
      'version': _callsVersion,
      'id': id,
      'chainId': '0x${bundle.chainId.toRadixString(16)}',
      'atomic': false,
      'status': status,
      'receipts': receipts,
    };
  }

  // ── RPC forwarding ─────────────────────────────────────────────────────────

  Future<dynamic> _forwardToRpc(
    String method,
    List<dynamic> params, {
    String? rpc,
  }) async {
    final endpoint = rpc ?? _rpcUrl;
    final client = Client();
    try {
      final response = await client.post(
        Uri.parse(endpoint),
        headers: ProxyConfig.mergeAuthHeaders(endpoint, {
          'Content-Type': 'application/json',
        }),
        body: json.encode({
          'jsonrpc': '2.0',
          'id': 1,
          'method': method,
          'params': params,
        }),
      );
      final body = json.decode(response.body) as Map<String, dynamic>;
      if (body.containsKey('error')) {
        throw body['error'];
      }
      return body['result'];
    } finally {
      client.close();
    }
  }

  // ── Internal helpers ───────────────────────────────────────────────────────

  Future<bool> _requestApproval({
    required String origin,
    required String method,
    required Map<String, dynamic> details,
  }) {
    if (onSigningRequest == null) return Future.value(false);
    return onSigningRequest!(origin: origin, method: method, details: details);
  }

  Future<web3.EthPrivateKey> _getPrivateKey() async {
    final expectedAddress = address.toLowerCase();
    final walletService = globalProviderContainer.read(walletServiceProvider);
    if (walletService == null) throw 'Wallet service not available';

    // 私钥必须来自与对外 address 同一账户。address 用 ethCoinModels(=当前
    // 活跃钱包 selectedWalletIndex);此前却用 miningWalletIndex 取私钥——用户
    // 切换过挖矿钱包(miningIndex≠selectedIndex)时会用 A 账户私钥签、却以 B
    // 账户地址报给 DApp(接线复审第二轮 P1 安全)。
    final selectedIndex = globalProviderContainer.read(
      selectedWalletIndexProvider,
    );
    final currentIndex = selectedIndex >= 0 ? selectedIndex : 0;
    String? pKey = await walletService.getPrivateKeyForWallet(currentIndex);

    if (pKey == null) {
      final mnemonic = await walletService.getMnemonicForWallet(currentIndex);
      if (mnemonic != null) {
        final cm = ethCoinModels[_selectedChainIndex];
        pKey = await _trustdart.getPrivateKey(
          mnemonic,
          cm.coin['coinType'],
          getPathWithIndex(cm.coin['path']['legacy'], cm.pathIndex),
        );
      }
    }

    if (pKey == null) throw 'Could not get private key';

    final decodedKey = base64Decode(pKey);
    if (decodedKey.length != 32) throw 'Invalid private key length';
    final privateKey = web3.EthPrivateKey(decodedKey);
    if (privateKey.address.eip55With0x.toLowerCase() != expectedAddress) {
      throw {
        'code': 4001,
        'message': 'Signing account changed; retry the request',
      };
    }
    return privateKey;
  }

  Future<web3.Web3Client> _getWeb3Client() async {
    _web3client ??= web3.Web3Client(_rpcUrl, Client());
    return _web3client!;
  }

  /// Parse a hex or decimal string to BigInt.
  /// DApps send values as hex (e.g. "0xde0b6b3a7640000") per JSON-RPC spec.
  static BigInt _parseBigInt(String s) {
    if (s.startsWith('0x') || s.startsWith('0X')) {
      return BigInt.parse(s.substring(2), radix: 16);
    }
    return BigInt.tryParse(s) ?? BigInt.zero;
  }

  /// Parse a hex or decimal string to int.
  static int? _parseInt(String s) {
    if (s.startsWith('0x') || s.startsWith('0X')) {
      return int.tryParse(s.substring(2), radix: 16);
    }
    return int.tryParse(s);
  }

  web3.Transaction _buildTransaction(Map<String, dynamic> txMap) {
    final from = txMap['from'] as String?;
    final to = txMap['to'] as String?;
    final value = txMap['value'] as String?;
    final data = txMap['data'] as String?;
    final gasLimit = txMap['gas'] as String? ?? txMap['gasLimit'] as String?;
    final gasPrice = txMap['gasPrice'] as String?;
    final maxFeePerGas = txMap['maxFeePerGas'] as String?;
    final maxPriorityFeePerGas = txMap['maxPriorityFeePerGas'] as String?;
    final nonce = txMap['nonce'] as String?;

    return web3.Transaction(
      from: from != null ? wallet_types.EthereumAddress.fromHex(from) : null,
      to: to != null ? wallet_types.EthereumAddress.fromHex(to) : null,
      value: value != null
          ? wallet_types.EtherAmount.fromBigInt(
              wallet_types.EtherUnit.wei,
              _parseBigInt(value),
            )
          : null,
      gasPrice: gasPrice != null
          ? wallet_types.EtherAmount.fromBigInt(
              wallet_types.EtherUnit.wei,
              _parseBigInt(gasPrice),
            )
          : null,
      maxFeePerGas: maxFeePerGas != null
          ? wallet_types.EtherAmount.fromBigInt(
              wallet_types.EtherUnit.wei,
              _parseBigInt(maxFeePerGas),
            )
          : null,
      maxPriorityFeePerGas: maxPriorityFeePerGas != null
          ? wallet_types.EtherAmount.fromBigInt(
              wallet_types.EtherUnit.wei,
              _parseBigInt(maxPriorityFeePerGas),
            )
          : null,
      maxGas: gasLimit != null ? _parseInt(gasLimit) : null,
      nonce: nonce != null ? _parseInt(nonce) : null,
      data: (data != null && data != '0x') ? web3.hexToBytes(data) : null,
    );
  }

  static final RegExp _hexRegExp = RegExp(r'^[0-9a-fA-F]+$');

  static bool _isValidHex(String s) {
    if (s.isEmpty) return false;
    return _hexRegExp.hasMatch(s);
  }

  void dispose() {
    _isDisposed = true;
    _web3client?.dispose();
    _web3client = null;
  }
}

class _CallBundle {
  _CallBundle(this.chainId, this.rpc, this.callCount);
  final int chainId;
  final String rpc;
  final int callCount;
  final hashes = <String>[];
  bool submitting = true;
}
