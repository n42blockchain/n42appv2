// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:n42_wallet/core/security/rpc_endpoint_policy.dart';

import 'dart:convert';
import 'dart:io';

import 'package:meta/meta.dart';
import 'package:web3dart/web3dart.dart';
import 'package:wallet/wallet.dart' show EthereumAddress, EtherAmount;
import 'package:n42_wallet/features/wallet/mpc/mpc_evm_transaction_signer.dart';
import 'package:n42_wallet/features/wallet/mpc/mpc_provider.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/eth_api.dart';
import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/core/network/mev_protection.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';
import 'package:n42_wallet/features/utils/data_utils.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/api/chain_data_api.dart';
import 'package:n42_wallet/features/wallet/utils/chain/chain_eip1559.dart';
import 'package:n42_wallet/features/wallet/utils/chain/l1_data_fee.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/utils/transaction/coin_gas.dart';
import 'package:n42_wallet/features/wallet/utils/transfer_serializer.dart';
import 'package:n42_wallet/features/wallet/utils/validation/signature_validator.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';

import 'chain_sender.dart';

/// EVM-compatible chain sender.
/// Handles ETH, BNB, MATIC, AVAX, FTM, CELO, ONE, OP, ARB, BASE, etc.
class EvmSender implements ChainSender {
  final Map<String, dynamic>? _defaultChainConfig;
  final _chainDataApi = ChainDataApi();
  final Trustdart _trustdart;
  final _dataUtils = DataUtils();
  final Object? Function() _ownerIdentity;
  final String? Function() _readMnemonic;
  final MpcEvmTransactionSigner? _mpcSigner;
  final WalletInfo? Function() _readWallet;
  final MpcProvider? Function(String) _resolveMpcProvider;

  static WalletInfo? _currentWallet() {
    try {
      return globalWapAdapter.isWalletReady
          ? globalWapAdapter.walletInfo
          : null;
    } catch (_) {
      return null;
    }
  }

  static Object? _currentOwner() {
    try {
      if (!globalWapAdapter.isWalletReady) return null;
      return (
        AppGlobals.walletStorageUuid,
        AppGlobals.userInfo,
        globalWapAdapter.walletIndex,
        globalWapAdapter.walletInfo,
      );
    } catch (_) {
      return null;
    }
  }

  static String? _currentMnemonic() {
    try {
      return globalWapAdapter.isWalletReady
          ? globalWapAdapter.walletInfo.mnemonic
          : null;
    } catch (_) {
      return null;
    }
  }

  static bool _matchesEvmAddress(
    String? providerAddress,
    String walletAddress,
  ) =>
      providerAddress != null &&
      EthereumAddress.fromHex(providerAddress.trim()) ==
          EthereumAddress.fromHex(walletAddress.trim());

  EvmSender({
    Map<String, dynamic>? chainConfig,
    Trustdart? trustdart,
    Object? Function()? ownerIdentity,
    String? Function()? readMnemonic,
    MpcEvmTransactionSigner? mpcSigner,
    WalletInfo? Function()? readWallet,
    MpcProvider? Function(String)? resolveMpcProvider,
  }) : _defaultChainConfig = chainConfig,
       _trustdart = trustdart ?? Trustdart(),
       _mpcSigner = mpcSigner,
       _readWallet = readWallet ?? _currentWallet,
       _resolveMpcProvider =
           resolveMpcProvider ?? MpcProviderRegistry.instance.get,
       _ownerIdentity = ownerIdentity ?? _currentOwner,
       _readMnemonic = readMnemonic ?? _currentMnemonic;

  @override
  Future<SendResult> send(SendParams params) {
    // Resolve at send time: factory-cached EVM senders outlive wallet switches.
    if (_mpcSigner == null) {
      try {
        final wallet = _readWallet();
        if (wallet?.isMpc == true) {
          final selected = wallet!;
          final providerId = selected.mpcProvider;
          final userId = selected.mpcUserId;
          final walletAddress = selected.coinInfo?['ETH']?['address'];
          if (selected.watchOnly ||
              providerId == null ||
              walletAddress is! String ||
              walletAddress.trim().isEmpty) {
            return Future.value(
              const SendResult.fail('MPC wallet identity is unavailable'),
            );
          }
          final provider = _resolveMpcProvider(providerId);
          if (provider == null ||
              provider.providerId != providerId ||
              !provider.isLoggedIn ||
              !_matchesEvmAddress(provider.currentAddress, walletAddress)) {
            return Future.value(
              const SendResult.fail('Sign in to the selected MPC wallet'),
            );
          }
          final owner = _ownerIdentity();
          bool current() =>
              identical(_readWallet(), selected) &&
              _ownerIdentity() == owner &&
              selected.isMpc &&
              !selected.watchOnly &&
              selected.mpcProvider == providerId &&
              selected.mpcUserId == userId &&
              selected.coinInfo?['ETH']?['address'] == walletAddress;
          return EvmSender(
            chainConfig: _defaultChainConfig,
            trustdart: _trustdart,
            ownerIdentity: _ownerIdentity,
            readMnemonic: _readMnemonic,
            readWallet: _readWallet,
            resolveMpcProvider: _resolveMpcProvider,
            mpcSigner: MpcEvmTransactionSigner(provider, isCurrent: current),
          ).send(params);
        }
      } catch (_) {
        return Future.value(
          const SendResult.fail('MPC wallet context is unavailable'),
        );
      }
    }
    if (_mpcSigner != null &&
        (params.privateKey != null || params.beforeBroadcast == null)) {
      return Future.value(
        const SendResult.fail(
          'MPC transfers require durable broadcast persistence and no local key',
        ),
      );
    }
    final mpcAddress = _mpcSigner?.provider.currentAddress;
    // Capture before the serializer can await another transaction. Never read
    // a replacement account's signing material after network requests.
    final Object? owner;
    final String? mnemonic;
    try {
      owner = _ownerIdentity();
      mnemonic = _mpcSigner == null && params.privateKey == null
          ? _readMnemonic()
          : null;
    } catch (_) {
      return Future.value(const SendResult.fail('Wallet is not ready'));
    }
    bool signerIsCurrent() {
      try {
        if (_mpcSigner != null) {
          return _ownerIdentity() == owner &&
              _mpcSigner.isCurrent() &&
              _mpcSigner.provider.isLoggedIn &&
              mpcAddress != null &&
              _matchesEvmAddress(
                _mpcSigner.provider.currentAddress,
                mpcAddress,
              ) &&
              _matchesEvmAddress(mpcAddress, params.fromAddress);
        }
        return _ownerIdentity() == owner &&
            (params.privateKey != null ||
                (owner != null && mnemonic == _readMnemonic()));
      } catch (_) {
        return false;
      }
    }

    // 同一地址的发送串行化：nonce 从查询（pending tag）到广播之间没有
    // 互斥，快速双击/自动重试会拿到同一 nonce 各自签名广播（双花）。
    final start = LocalAnalytics.instance.capture();
    return TransferSerializer.run(
      '${params.coinType}:${params.fromAddress}',
      () async {
        CompleteMetric? signing;
        CompleteMetric? submitting;
        try {
          final result = await _sendSerialized(
            params,
            mnemonic,
            signerIsCurrent,
            onSign: () => signing = start(ProductMetric.txSign),
            onSigned: () => signing?.call(ProductResult.success),
            onSubmit: () => submitting = start(ProductMetric.txSubmit),
          );
          if (result.success && (result.txHash?.isNotEmpty ?? false)) {
            submitting?.call(ProductResult.success);
          }
          return result;
        } finally {
          signing?.call(ProductResult.failed);
          submitting?.call(ProductResult.unknown);
        }
      },
    );
  }

  Future<SendResult> _sendSerialized(
    SendParams params,
    String? mnemonic,
    bool Function() signerIsCurrent, {
    required void Function() onSign,
    required void Function() onSigned,
    required void Function() onSubmit,
  }) async {
    final coinType = params.coinType;
    final chainConfig = params.chainConfig ?? _defaultChainConfig;
    // CoinModel stores baseInfo itself, while other callers may pass a full
    // registry entry. Normalize both shapes before reading RPC settings.
    final int? resolvedChainId = resolveChainId(
      chainConfig,
      isTest: params.isTest,
    );
    // 测试网缺 chainId_test 时绝不能回退主网 chainId：签出的交易在主网合法。
    if (resolvedChainId == null) {
      return SendResult.fail(
        'Missing ${params.isTest ? 'testnet' : 'mainnet'} chain ID for $coinType',
      );
    }
    final chainId = resolvedChainId;
    final isContract = params.contractAddress.isNotEmpty;
    final invalidOverride = [
      params.valueWeiOverride,
      params.tokenValueWeiOverride,
    ].whereType<BigInt>().any((value) => !_isValidUint256(value));
    if (invalidOverride) return SendResult.fail('Invalid transfer amount');

    // Resolve the amount exactly once, before the first RPC. Gas estimation,
    // balance checks, and signing must observe the same integer amount. The
    // legacy double is consulted only when the applicable exact override is
    // absent; callers with an override may retain a lossy/non-finite display
    // amount without affecting transaction semantics.
    final exactOverride = isContract
        ? params.tokenValueWeiOverride
        : params.valueWeiOverride;
    final BigInt requestedValue;
    if (exactOverride != null) {
      requestedValue = exactOverride;
    } else {
      if (!params.amount.isFinite || params.amount < 0) {
        return SendResult.fail('Invalid transfer amount');
      }
      try {
        requestedValue = ethToWeiString(
          params.amountDecimalString,
          isContract ? params.tokenDecimals : params.decimals,
        );
      } on FormatException {
        return SendResult.fail('Invalid transfer amount');
      }
      if (!_isValidUint256(requestedValue)) {
        return SendResult.fail('Invalid transfer amount');
      }
    }
    // 有 raw calldata(DEX/加速重放等)时按合约档取 gas 上限——native 档 50000
    // 对带 data 的估算可能因 cap 过低报 gas exceeds allowance。
    final hasCalldata = (params.calldata ?? '').length > 2;
    final gas = getCoinGas(coinType, contract: isContract || hasCalldata);

    final rpcOverride =
        resolveRpcOverride(chainConfig, isTest: params.isTest) ??
        EthAPI.walletRpcUrl(coinType, isTest: params.isTest);
    final remoteChain = await EthAPI.init(
      coinType,
      rpcOverride,
      null,
    ).getChainId();
    if (remoteChain.error || remoteChain.data != BigInt.from(chainId)) {
      return SendResult.fail(
        'RPC chain ID does not match the selected network',
      );
    }

    final baseConfig = chainConfig?['baseInfo'] is Map
        ? chainConfig!['baseInfo'] as Map
        : chainConfig;
    final pinnedGenesis =
        baseConfig?[params.isTest ? 'genesisHash_test' : 'genesisHash'];
    if (pinnedGenesis != null) {
      try {
        RpcEndpointPolicy.parse(rpcOverride);
        final block = await EthAPI.init(null, rpcOverride, null).baseRPCEth(
          'eth_getBlockByNumber',
          ['0x0', false],
          enableRetry: false,
        );
        if (RpcEndpointPolicy.genesisHash(block.valueOrNull) != pinnedGenesis) {
          return SendResult.fail('RPC genesis fingerprint changed');
        }
      } catch (_) {
        return SendResult.fail('Cannot verify RPC network fingerprint');
      }
    }

    // Get token balance if contract transfer
    BigInt balance = BigInt.zero;
    if (isContract) {
      final mm =
          await _chainDataApi.getBalance(
            BlockchainType.Ethereum.name,
            coinType,
            params.fromAddress,
            contract: params.contractAddress,
            isTest: params.isTest,
            rpc: rpcOverride,
          ) ??
          _errMM();
      if (mm.error) return SendResult.fail(mm.data?.toString());
      balance = mm.data as BigInt;
      if (balance == BigInt.zero) {
        return SendResult.fail(S.current.g_key_wallet_m4);
      }
    }

    // Get chain balance for gas
    final mmchain =
        await _chainDataApi.getBalance(
          BlockchainType.Ethereum.name,
          coinType,
          params.fromAddress,
          contract: '',
          isTest: params.isTest,
          rpc: rpcOverride,
        ) ??
        _errMM();
    if (mmchain.error) return SendResult.fail(mmchain.data?.toString());
    final chainBalance = mmchain.data as BigInt;
    if (chainBalance == BigInt.zero) {
      return SendResult.fail(S.current.g_key_wallet_m5(coinType));
    }

    // Get gas price
    final mmg =
        await _chainDataApi.getGasPrice(
          BlockchainType.Ethereum.name,
          coinType,
          isTest: params.isTest,
          rpc: rpcOverride,
        ) ??
        _errMM();
    if (mmg.error) return SendResult.fail(mmg.data?.toString());

    final baseFee = mmg.data as BigInt;
    final is1559 = get1559WithChainSymbol(coinType);
    var gasPrice = is1559 ? baseFee * BigInt.from(2) : baseFee;
    // eth_gasPrice already embeds the node's suggested tip (OP: 1e6 wei on a
    // ~1e4 base fee), so using it as the tip overpaid and made the charge
    // ~14x what the send page displayed. Prefer the fee the user selected.
    BigInt? selectedTip;
    final selectedCap = params.selectedMaxFeePerGas;
    if (selectedCap != null && selectedCap > BigInt.zero) {
      gasPrice = selectedCap;
      if (is1559) {
        var tip = params.selectedPriorityFeePerGas ?? BigInt.zero;
        if (tip < BigInt.zero) tip = BigInt.zero;
        if (tip > gasPrice) tip = gasPrice;
        selectedTip = tip;
        // The selected cap is the maximum the user approved. EIP-1559
        // already limits the effective tip when base + tip exceeds the cap.
        final latestBase = await _latestBaseFee(rpcOverride);
        if (latestBase != null && gasPrice < latestBase) {
          return const SendResult.fail('Base fee exceeds the selected fee cap');
        }
      }
    }
    // 加速/取消：期望 gasPrice 下限。取 max(网络当前, 期望值)，既保证覆盖交易
    // 一定 ≥ 网络当前（否则矿工不会替换），又保证 ≥ 原交易×提价系数。
    if (params.gasPriceOverride != null &&
        params.gasPriceOverride! > gasPrice) {
      gasPrice = params.gasPriceOverride!;
    }

    // Finalize both replacement fee caps before estimation and reservation.
    // Raising the fee cap after the balance check under-reserves the signed fee.
    var effectiveTip = selectedTip ?? baseFee;
    if (params.tipOverride != null && params.tipOverride! > effectiveTip) {
      effectiveTip = params.tipOverride!;
      if (gasPrice < effectiveTip) gasPrice = effectiveTip;
    }

    final data = buildMsgData(
      calldata: params.calldata,
      message: params.memo,
      isAndroid: Platform.isAndroid,
    );
    if (data.length.isOdd || !RegExp(r'^[0-9a-fA-F]*$').hasMatch(data)) {
      return const SendResult.fail('Invalid transaction data');
    }
    // Estimate the same calldata the native signer will use.
    final estimateMm = await _chainDataApi.getGasEstimateEthV2(
      params.fromAddress,
      params.toAddress,
      gasPrice,
      requestedValue,
      BigInt.from(gas),
      coinType,
      contract: params.contractAddress,
      // 关键:raw calldata 必须参与估算——否则对合约地址的"无 data 裸估"
      // 要么 revert 要么估出 21000,上链后 out-of-gas(接线复审 P0-1,
      // 波及 DEX approve/swap、Aave、staking、DApp 签名与交易加速重放)。
      data: data.isEmpty || isContract ? '' : '0x$data',
      isTest: params.isTest,
      rpc: rpcOverride,
    );
    if (estimateMm.error) return SendResult.fail(estimateMm.data?.toString());

    final estimatedGas = estimateMm.data;
    if (estimatedGas is! BigInt ||
        estimatedGas <= BigInt.zero ||
        estimatedGas > BigInt.from(9007199254740991)) {
      return SendResult.fail('Invalid RPC gas estimate');
    }
    int gasLimit = estimatedGas.toInt();
    if (coinType == CoinType.OP.name || coinType == CoinType.BOBA.name) {
      gasLimit = (gasLimit * 3 + 1) ~/ 2;
    }
    // Reserve exactly the limit that will be signed, including for Max.
    gasLimit = coinType == CoinType.N.name && !isContract && !hasCalldata
        ? n42TransferGasLimit(estimatedGas).toInt()
        : (gasLimit * 6 + 4) ~/ 5;

    var totalGasPrice = gasPrice * BigInt.from(gasLimit);
    if (L1DataFee.appliesTo(chainId)) {
      final l1Fee = await L1DataFee.estimateForSize(
        isContract
            ? L1DataFee.tokenTransferTxSize
            : L1DataFee.nativeTransferTxSize,
        payload: hexToBytes(data),
        gasLimit: BigInt.from(gasLimit),
        chainId: chainId,
        rpc: rpcOverride,
        coinType: coinType,
        isTest: params.isTest,
      );
      if (l1Fee != null) totalGasPrice += L1DataFee.withBuffer(l1Fee);
    }

    // Calculate value and validate
    BigInt valuePrice;
    // An exact override also owns the displayed result amount. Keeping a
    // stale NaN/Infinity/negative legacy double here would report a malformed
    // actualAmount after signing the correct integer value.
    double adjustedValue = exactOverride == null
        ? params.amount
        : toEther(
            requestedValue.toString(),
            isContract ? params.tokenDecimals : params.decimals,
          ).toDouble();

    if (!isContract) {
      valuePrice = requestedValue;
      // Reconcile fees only for an explicit send-max request. A fixed amount
      // must either be signed unchanged or fail; proximity to the balance is
      // not permission to reduce the amount approved by the user.
      final maxSendable = chainBalance - totalGasPrice;
      if (params.sendMax &&
          valuePrice <= chainBalance &&
          maxSendable > BigInt.zero &&
          valuePrice >= maxSendable) {
        valuePrice = maxSendable;
        adjustedValue = toEther(
          valuePrice.toString(),
          params.decimals,
        ).toDouble();
      }
      if (totalGasPrice + valuePrice > chainBalance) {
        return SendResult.fail(S.current.g_key_wallet_m5(coinType));
      }
    } else {
      valuePrice = requestedValue;
      if (valuePrice > balance) {
        return SendResult.fail(S.current.g_key_wallet_m4);
      }
      if (totalGasPrice > chainBalance) {
        return SendResult.fail(S.current.g_key_wallet_m5(coinType));
      }
    }

    onSign();
    final signResult = await _sign(
      coinType: coinType,
      path: params.path,
      fromAddress: params.fromAddress,
      toAddress: params.toAddress,
      valuePrice: valuePrice,
      gasPrice: gasPrice,
      gasPrice2: effectiveTip,
      gasLimit: gasLimit,
      chainId: chainId,
      contractAddress: params.contractAddress,
      isTest: params.isTest,
      privateKey: params.privateKey,
      mnemonic: mnemonic,
      signerIsCurrent: signerIsCurrent,
      message: params.memo,
      calldata: params.calldata,
      rpc: rpcOverride,
      nonceOverride: params.nonceOverride,
    );
    if (signResult is SendResult) return signResult;
    if (!signerIsCurrent()) {
      return const SendResult.fail('Wallet changed before broadcast');
    }
    final signStr = signResult as String;

    // Validate signature
    final sigResult = SignatureValidator.validateSignedTransaction(
      signedTx: signStr,
      coinType: coinType,
    );
    if (!sigResult.isValid) {
      return SendResult.fail(
        sigResult.errorMessage ?? 'Signature validation failed',
      );
    }

    onSigned();
    final persist = params.beforeBroadcast;
    final localHash = persist == null
        ? null
        : '0x${bytesToHex(keccak256(hexToBytes(signStr)))}';
    if (persist != null) {
      try {
        await persist(localHash!);
      } catch (_) {
        return SendResult.fail(
          'Could not save the transaction before broadcast',
        );
      }
    }

    if (!signerIsCurrent()) {
      return const SendResult.fail('Wallet changed before broadcast');
    }

    onSubmit();
    // MEV 保护：高风险交易（DEX swap/授权/大额转账）在支持的链（当前仅主网
    // ETH，见 MevProtectionService.supportedChains）上优先经 Flashbots
    // Protect 私有交易池广播，绕开公开 mempool 防三明治/抢跑攻击；失败
    // （网络问题/端点不可用）静默回退到普通 RPC 广播，不因保护层故障阻断
    // 用户的正常交易。
    if (!params.isTest &&
        // 加速/取消(nonceOverride)不得进私池:原交易在公共 mempool,私池
        // 替换概率性失效且新 hash 公共 RPC 查不到(接线复审 P1-2);
        // 非 ETH 链即便配置的 RPC 返回 chainId 1 也不能被劫持到主网
        // Flashbots；ETH 仍保留原有私有广播路径。
        params.nonceOverride == null &&
        coinType == CoinType.ETH.name &&
        MevProtectionService.instance.isEnabled &&
        MevProtectionService.isAvailable(chainId) &&
        MevProtectionService.assessRisk(
          chainId: chainId,
          data: params.calldata ?? '0x',
          value: valuePrice,
        ).shouldProtect) {
      try {
        final txHash = await MevProtectionService.instance
            .sendProtectedTransaction(chainId: chainId, signedTx: signStr);
        if (localHash != null && txHash.toLowerCase() != localHash) {
          return SendResult.uncertain(
            localHash,
            'Unexpected broadcast hash',
            actualAmount: adjustedValue,
          );
        }
        return SendResult.ok(txHash, actualAmount: adjustedValue);
      } catch (_) {
        // A private submission can have reached the network even on timeout.
        if (!signerIsCurrent()) {
          return SendResult.uncertain(
            localHash ?? '0x${bytesToHex(keccak256(hexToBytes(signStr)))}',
            'Wallet changed after broadcast attempt',
            actualAmount: adjustedValue,
          );
        }
        // 落到下方普通 RPC 广播兜底。
      }
    }

    final sendMm =
        await _chainDataApi.sendTx(
          BlockchainType.Ethereum.name,
          coinType,
          signStr,
          netMode: params.isTest ? 'test' : 'main',
          rpc: rpcOverride,
        ) ??
        _errMM();

    if (sendMm.error) {
      if (localHash != null) {
        return SendResult.uncertain(
          localHash,
          sendMm.data?.toString(),
          actualAmount: adjustedValue,
        );
      }
      return SendResult.fail(sendMm.data?.toString());
    }
    if (localHash != null &&
        sendMm.data?.toString().toLowerCase() != localHash) {
      return SendResult.uncertain(
        localHash,
        'Unexpected broadcast hash',
        actualAmount: adjustedValue,
      );
    }
    return SendResult.ok(sendMm.data?.toString(), actualAmount: adjustedValue);
  }

  Future<Object> _sign({
    required String coinType,
    required String path,
    required String fromAddress,
    required String toAddress,
    required BigInt valuePrice,
    required BigInt gasPrice,
    required BigInt gasPrice2,
    required int gasLimit,
    required int chainId,
    String contractAddress = '',
    bool isTest = false,
    String? privateKey,
    required String? mnemonic,
    required bool Function() signerIsCurrent,
    String? message,
    String? calldata,
    String? rpc,
    BigInt? nonceOverride,
  }) async {
    final gasPriceHex = _dataUtils.bigIntToHex(gasPrice, need0x: false);
    final gasPrice2Hex = _dataUtils.bigIntToHex(gasPrice2, need0x: false);
    final amountHex = _dataUtils.bigIntToHex(valuePrice, need0x: false);
    final chainIdHex = _dataUtils.bigIntToHex(
      BigInt.from(chainId),
      need0x: false,
    );
    // gasLimit already includes the safety buffer (applied in the send path);
    // do not re-multiply here or the signed limit would drift from the value
    // reserved by the balance check.
    final gasLimitHex = _dataUtils.bigIntToHex(
      BigInt.from(gasLimit),
      need0x: false,
    );

    // Get nonce — 加速/取消时强制复用 pending 交易的 nonce 以形成覆盖交易；
    // 否则查询 pending tag。
    final BigInt nonceBig;
    if (nonceOverride != null) {
      nonceBig = nonceOverride;
    } else {
      final mmn = await _chainDataApi.getTransactionCountEth(
        coinType,
        fromAddress,
        netMode: isTest ? 'test' : 'main',
        rpc: rpc,
      );
      if (mmn.error) return SendResult.fail(mmn.data?.toString());
      nonceBig = mmn.data as BigInt;
    }
    final nonceHex = _dataUtils.bigIntToHex(nonceBig, need0x: false);

    if (gasPrice == BigInt.zero) return SendResult.fail('Gas price error');

    final messageHex = buildMsgData(
      calldata: calldata,
      message: message,
      isAndroid: Platform.isAndroid,
    );

    final signMap = <String, String>{
      'chainId': chainIdHex,
      'gasPrice': gasPriceHex,
      'gasPrice2': gasPrice2Hex,
      'gasLimit': gasLimitHex,
      'toAddress': toAddress,
      'nonce': nonceHex,
      'contract': contractAddress.toLowerCase(),
      'amount': amountHex,
      'msgData': messageHex,
      'erc721Or1155': '',
      'is1559': get1559WithChainSymbol(coinType) ? 'true' : 'false',
    };

    if (!signerIsCurrent()) {
      return const SendResult.fail('Wallet changed before signing');
    }
    if (_mpcSigner != null) {
      if (nonceBig < BigInt.zero || nonceBig > BigInt.from(9007199254740991)) {
        return const SendResult.fail('Invalid MPC transaction nonce');
      }
      try {
        final recipient = EthereumAddress.fromHex(toAddress);
        final isToken = contractAddress.isNotEmpty;
        if (isToken && strip0x(calldata ?? '').isNotEmpty) {
          return const SendResult.fail('Ambiguous MPC token calldata');
        }
        final data = isToken
            ? hexToBytes(
                'a9059cbb${bytesToHex(recipient.value).padLeft(64, '0')}'
                '${valuePrice.toRadixString(16).padLeft(64, '0')}',
              )
            : hexToBytes(messageHex);
        final typed = get1559WithChainSymbol(coinType);
        final transaction = Transaction(
          from: EthereumAddress.fromHex(fromAddress),
          to: isToken ? EthereumAddress.fromHex(contractAddress) : recipient,
          nonce: nonceBig.toInt(),
          maxGas: gasLimit,
          value: EtherAmount.inWei(isToken ? BigInt.zero : valuePrice),
          data: data,
          gasPrice: typed ? null : EtherAmount.inWei(gasPrice),
          maxFeePerGas: typed ? EtherAmount.inWei(gasPrice) : null,
          maxPriorityFeePerGas: typed ? EtherAmount.inWei(gasPrice2) : null,
        );
        final signed = await _mpcSigner.sign(transaction, chainId: chainId);
        return '0x${bytesToHex(signed)}';
      } catch (_) {
        return const SendResult.fail('MPC transaction signing failed');
      }
    }
    if ((privateKey ?? mnemonic ?? '').trim().isEmpty) {
      return const SendResult.fail('Signing key is unavailable');
    }
    final Map derived;
    try {
      // EVM networks share Ethereum's address derivation. Native symbol
      // registries need not contain a user-added network; keep its exact path.
      derived = await _trustdart.generateAddress(
        CoinType.ETH.name,
        path,
        'legacy',
        mnemonic: privateKey == null ? mnemonic! : '',
        pk: privateKey ?? '',
        isTest: isTest,
      );
    } catch (_) {
      return const SendResult.fail('Unable to verify signing address');
    }
    if (!signerIsCurrent()) {
      return const SendResult.fail('Wallet changed before signing');
    }
    final address = derived['legacy'];
    if (address is! String ||
        !RegExp(r'^0x[0-9a-fA-F]{40}$').hasMatch(address) ||
        address.toLowerCase() != fromAddress.trim().toLowerCase()) {
      return const SendResult.fail('Signing key does not match sender address');
    }
    String signStr;
    if (privateKey == null) {
      signStr = await _trustdart.signTransaction(
        coinType,
        path,
        signMap,
        mnemonic: mnemonic!,
      );
    } else {
      signStr = await _trustdart.signTransaction(
        coinType,
        path,
        signMap,
        pk: privateKey,
      );
    }

    if (signStr.isEmpty) return SendResult.fail(S.current.g_key_wallet_m6);
    return '0x$signStr';
  }

  /// 把 calldata / memo 规范化为原生签名层期望的「不带 0x 前缀的 hex」。
  ///
  /// 此前 calldata 原样（含 0x）下发：Android 原生对它做 `toByteArray()`
  /// （UTF-8），等于把 hex 文本本身当字符串写进 tx data——所有合约调用
  /// （swap/approve/staking）上链必 revert，却仍返回 txHash 报成功、白烧 gas；
  /// iOS 的 `handHexData` 也不剥离 0x。统一在此规范化后，两端一律按 hex 解码。
  ///
  /// memo 一律先按 UTF-8 编码再转 hex，与 Android 原生此前的字节语义一致
  /// （原生对原始字符串做 UTF-8）。iOS 此前传的是 `codeUnits`(UTF-16) 的 hex：
  /// ASCII 下与 UTF-8 等价，但中文等非 ASCII memo 的码点超出单字节范围，会产出
  /// 错误/非法的 hex——统一为 UTF-8 同时修掉这一点。
  ///
  /// [isAndroid] 保留用于平台差异回归定位；当前两端契约已统一。
  @visibleForTesting
  static String buildMsgData({
    String? calldata,
    String? message,
    required bool isAndroid,
  }) {
    if (calldata != null) return strip0x(calldata);
    if (message != null) return bytesToHex(utf8.encode(message));
    return '';
  }

  static MessageModel _errMM() => MessageModel.error();

  static final BigInt _maxUint256 = (BigInt.one << 256) - BigInt.one;

  static bool _isValidUint256(BigInt value) =>
      value >= BigInt.zero && value <= _maxUint256;

  /// `baseFeePerGas` of the latest block via the chain's own RPC, or null when
  /// there is no direct RPC or the call fails.
  Future<BigInt?> _latestBaseFee(String? rpc) async {
    if (rpc == null) return null;
    try {
      final block = await EthAPI.init(null, rpc, null).baseRPCEth(
        'eth_getBlockByNumber',
        ['latest', false],
        enableRetry: false,
      );
      final raw = (block.valueOrNull as Map?)?['baseFeePerGas'];
      if (raw is! String || !raw.startsWith('0x')) return null;
      return BigInt.tryParse(raw.substring(2), radix: 16);
    } catch (_) {
      return null;
    }
  }

  /// 从完整链配置解析当前网络的 EIP-155 chain ID。
  ///
  /// 配置同时保留 `chainId` 与 `chainId_test`。过去签名始终读取前者，测试网
  /// 交易会带主网 chain ID，被节点以 `invalid chain id for signer` 拒绝。
  ///
  /// 测试网缺独立 chain ID 时返回 null（fail-closed）：绝不能回退主网
  /// chainId——用主网 chain ID 签出的"测试网"交易在主网合法、可被重放。
  static int? resolveChainId(
    Map<String, dynamic>? chainConfig, {
    required bool isTest,
  }) {
    final baseInfo = _baseInfo(chainConfig);

    int read(dynamic value) {
      if (value is int) return value;
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    final selected = isTest
        ? read(baseInfo?['chainId_test'] ?? chainConfig?['testnetChainID'])
        : read(baseInfo?['chainId'] ?? chainConfig?['mainnetChainID']);
    return selected > 0 ? selected : null;
  }

  /// Returns the configured RPC for the selected EVM network when available.
  /// Accepts both registry entries and the baseInfo map stored in CoinModel.
  static String? resolveRpcOverride(
    Map<String, dynamic>? chainConfig, {
    required bool isTest,
  }) {
    final baseInfo = _baseInfo(chainConfig);
    final key = isTest ? 'service_test' : 'service';
    final rpc = baseInfo?[key]?.toString().trim();
    return rpc == null || rpc.isEmpty ? null : rpc;
  }

  /// Normalizes callers that provide either a full registry entry or baseInfo.
  static Map<String, dynamic>? _baseInfo(Map<String, dynamic>? chainConfig) {
    final nested = chainConfig?['baseInfo'];
    if (nested is Map<String, dynamic>) return nested;
    return chainConfig;
  }
}
