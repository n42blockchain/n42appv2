import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:n42_wallet/core/security/address_similarity.dart';

import 'dart:async';
import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:web3dart/web3dart.dart';

import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';
import 'package:n42_wallet/features/sqlite/app_database.dart';
import 'package:n42_wallet/features/wallet/data/transaction_record_dao.dart';
import 'package:n42_wallet/features/utils/regular.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/eth_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/trx_api.dart';
import 'package:n42_wallet/features/wallet/api/gas_tracker_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_data_api.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/evm_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/sender_factory.dart';
import 'package:n42_wallet/features/wallet/api/coin_wallet_ops.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/gas_estimate_model.dart';
import 'package:n42_wallet/features/wallet/models/transation_record_model.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_utils.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/transaction_providers.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/wallet/services/recent_address_service.dart';
import 'package:n42_wallet/features/wallet/utils/chain/chain_eip1559.dart';
import 'package:n42_wallet/features/wallet/utils/chain/l1_data_fee.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/utils/decimal_amount.dart';
import 'package:n42_wallet/features/wallet/utils/transaction/coin_gas.dart';
import 'package:n42_wallet/generated/l10n.dart';

bool shouldBlockGasEstimateForAmountError({
  required String amountErrorMessage,
  String? amountOverride,
}) => amountOverride == null && amountErrorMessage.isNotEmpty;

/// Business logic mixin for _WalletChainSendState.
///
/// Handles Gas estimation, balance fetching, amount validation, and the
/// full send/sign transaction flow.
mixin SendLogicMixin<T extends StatefulWidget> on State<T> {
  // Abstract requirements that the host State must satisfy.
  CoinModel get coinModel;
  CoinModel? get chainModel;
  set chainModel(CoinModel? v);

  // ref is provided by ConsumerState as a late final field.
  WidgetRef get ref;
  Regular get regular;
  ChainDataApi get chainDataApi;

  // Gas & balance state
  BigInt totalGasPrice = BigInt.zero;
  BigInt gasPrice = BigInt.zero;
  BigInt gas = BigInt.zero;

  /// Rollup L1 data fee (native unit), already included in [totalGasPrice].
  BigInt l1DataFee = BigInt.zero;
  BigInt transferValue = BigInt.zero;

  GasEstimateModel? gasEstimate;
  bool useAdvancedGas = false;

  Load load = Load.loading;
  Load gasLimitLoad = Load.finish;

  // Error messages
  String toErrorMessage = '';
  String noteErrorMessage = '';
  String amountErrorMessage = '';
  String errorMessage = '';

  // Controllers provided by host
  TextEditingController get toTextEditingController;
  TextEditingController get valueTextEditingController;
  TextEditingController get noteTextEditingController;

  // Helpers provided by host
  Future<String?> toAddressCheck(String addr);
  void closeKeyboard();

  String get _coinType => coinModel.config.coinType;
  String get _blockchainType => coinModel.config.blockchainType;
  bool get _isContract => coinModel.config.isContract;
  int get _decimals => (coinModel.coin['decimals'] as num?)?.toInt() ?? 18;

  bool _ensureChainConfig() {
    if (_coinType.isNotEmpty && _blockchainType.isNotEmpty) return true;
    errorMessage = S.current.g_ui3_invalid_coin_config;
    ToastUtils.show(errorMessage);
    return false;
  }

  // Init

  Future<void> initData() async {
    if (!_ensureChainConfig()) {
      if (mounted) setState(() => load = Load.finish);
      return;
    }
    if (_isContract) {
      final wap = ref.read(wapBridgeProvider);
      final idx = wap.coinModels.indexWhere((e) {
        if (e.config.coinType != _coinType) return false;
        if (coinModel.privateKey != null) {
          return e.privateKey == coinModel.privateKey;
        }
        return true;
      });
      if (idx < 0) {
        errorMessage = S.current.g_ui3_missing_parent_chain(_coinType);
        ToastUtils.show(errorMessage);
        if (mounted) setState(() => load = Load.finish);
        return;
      }
      chainModel = wap.coinModels[idx];
      if (chainModel != null) await fetchCoinBalance(chainModel!, wap);
      if (!mounted) return;
      setState(() {});
    }
    gas = BigInt.from(getCoinGas(_coinType, contract: _isContract));
    await getBalance();
    await getGasPrice();
    await refreshL1DataFee();
  }

  Future<void> getBalance() async {
    setState(() => load = Load.loading);
    final isOk = await fetchCoinBalance(
      coinModel,
      ref.read(wapBridgeProvider),
      getToken: false,
    );
    if (!mounted) return;
    if (isOk != false) return;
    errorMessage = S.current.g_key_t_44;
    ToastUtils.show(errorMessage);
    setState(() => load = Load.finish);
  }

  /// 解析当前 coinModel 的 RPC 地址。
  ///
  /// 对所有 EVM 链（不限于 custom）优先返回链自身的 service URL，避免
  /// 将 N42 API 不支持的 coinType（如 XDAI、PLUME 等）发送到后台而触发
  /// 5xx 错误，进而积累 circuit breaker 计数导致后续请求报 "Dio Error"。
  /// 合约代币无自身 service 时，回退到父链（chainModel）的 RPC。
  String? _resolveRpc() {
    if (_blockchainType == BlockchainType.Ethereum.name) {
      final source = (_isContract && chainModel != null)
          ? chainModel!.coin
          : coinModel.coin;
      final svc =
          (coinModel.isTest ? source['service_test'] : source['service'])
              as String?;
      if (svc != null && svc.isNotEmpty) return svc;
    }
    // 非 EVM 链 / service 为空时：自定义链返回配置 RPC，否则 null（走 N42 API）
    if (!coinModel.config.custom) return null;
    return coinModel.isTest
        ? coinModel.config.serviceTest
        : coinModel.config.service;
  }

  Future<void> getGasPrice() async {
    setState(() => load = Load.loading);
    if (!_ensureChainConfig()) {
      if (mounted) setState(() => load = Load.finish);
      return;
    }
    final isEthereum = _blockchainType == BlockchainType.Ethereum.name;

    if (isEthereum) {
      await _fetchAdvancedGasEstimate();
    }
    final mm =
        await chainDataApi.getGasPrice(
          _blockchainType,
          _coinType,
          isTest: coinModel.isTest,
          rpc: _resolveRpc(),
        ) ??
        MessageModel.error();
    if (mm.error == false) {
      gasPrice = mm.data;
      if (get1559WithChainSymbol(_coinType) && isEthereum) {
        gasPrice = gasPrice * BigInt.from(2);
      }
    } else {
      errorMessage = mm.data.toString();
      ToastUtils.show(errorMessage);
    }
    if (gasEstimate != null && useAdvancedGas) {
      totalGasPrice = gasEstimate!.currentTotalFee + l1DataFee;
      gasPrice = gasEstimate!.currentOption.effectiveGasPrice;
      gas = gasEstimate!.gasLimit;
    } else {
      totalGasPrice = gasPrice * gas + l1DataFee;
    }
    load = Load.finish;
    setState(() {});
  }

  Future<void> _fetchAdvancedGasEstimate() async {
    if (_coinType.isEmpty) return;
    final result = await GasTrackerApi().getGasEstimate(
      coinType: _coinType,
      isTest: coinModel.isTest,
      isContract: _isContract,
    );
    if (!result.error && result.data is GasEstimateModel) {
      gasEstimate = result.data as GasEstimateModel;
      useAdvancedGas = true;
    }
  }

  /// Chain config used for RPC / chain ID: a token uses its parent chain.
  Map<String, dynamic> get _evmChainSource =>
      (_isContract && chainModel != null) ? chainModel!.coin : coinModel.coin;

  /// Refreshes the rollup L1 data fee preview and folds it into
  /// [totalGasPrice]. No-op (fee 0) on chains without an L1 data fee.
  Future<void> refreshL1DataFee() async {
    if (_blockchainType != BlockchainType.Ethereum.name) return;
    final chainId = EvmSender.resolveChainId(
      _evmChainSource,
      isTest: coinModel.isTest,
    );
    if (chainId == null || !L1DataFee.appliesTo(chainId)) return;
    final note = _isContract ? '' : noteTextEditingController.text.trim();
    final size = _isContract
        ? L1DataFee.tokenTransferTxSize
        : L1DataFee.nativeTransferTxSize;
    final fee = await L1DataFee.estimateForSize(
      size,
      payload: utf8.encode(note),
      gasLimit: gas,
      chainId: chainId,
      rpc: _resolveRpc(),
      coinType: _coinType,
      isTest: coinModel.isTest,
    );
    if (!mounted || fee == null) return;
    setState(() {
      totalGasPrice = totalGasPrice - l1DataFee + fee;
      l1DataFee = fee;
    });
  }

  Future<dynamic> estimateGasEthLocal({
    String? resolvedRecipient,
    String? amountOverride,
    bool dismissKeyboard = true,
  }) async {
    if (dismissKeyboard) closeKeyboard();
    if (gasLimitLoad == Load.loading) return;
    setState(() => gasLimitLoad = Load.loading);
    if (_blockchainType != BlockchainType.Ethereum.name &&
        _blockchainType != BlockchainType.Tron.name) {
      return;
    }
    try {
      final address = toTextEditingController.text.trim();
      final amount = valueTextEditingController.text;
      final note = noteTextEditingController.text.trim();
      String? toAddr = resolvedRecipient;
      if (toAddr == null) {
        // Max supplies its own estimate. An invalid value already
        // present in the input must not prevent it from calculating and
        // replacing that value with the transferable maximum.
        if (shouldBlockGasEstimateForAmountError(
          amountErrorMessage: amountErrorMessage,
          amountOverride: amountOverride,
        )) {
          return;
        }
        toAddr = await toAddressCheck(address);
        if (toAddr == null) return;
      }
      if (toErrorMessage != '') return;
      final price = amountOverride ?? amount;
      if (price.isEmpty) return;

      final gaslimit = BigInt.from(
        getCoinGas(_coinType, contract: _isContract),
      );

      final ethMessage = await _callGasEstimateApi(
        coinModel: coinModel,
        toAddr: toAddr,
        price: price,
        gasPrice: gasPrice,
        gaslimit: gaslimit,
        data: isN42Native && note.isNotEmpty
            ? bytesToHex(utf8.encode(note), include0x: true)
            : '',
      );

      if (!mounted ||
          address != toTextEditingController.text.trim() ||
          amount != valueTextEditingController.text ||
          note != noteTextEditingController.text.trim()) {
        return false;
      }
      if (ethMessage.error == false) {
        gas = ethMessage.data;
        if (_coinType == CoinType.BOBA.name || _coinType == CoinType.OP.name) {
          gas = gas * BigInt.from(3) ~/ BigInt.from(2);
        }
        if (isN42Native) {
          gas = n42TransferGasLimit(gas);
          gasEstimate = gasEstimate?.withGasLimit(gas);
        } else if (_blockchainType == BlockchainType.Ethereum.name &&
            !_isContract) {
          if (note.isNotEmpty) {
            final noteHex = bytesToHex(utf8.encode(note));
            gas = gas + BigInt.from(noteHex.length * 8);
          }
        }
        totalGasPrice = gasPrice * gas + l1DataFee;
        errorMessage = '';
        // Awaited so Max (which reads totalGasPrice right after this returns)
        // never computes balance − fee from a stale L1 fee.
        await refreshL1DataFee();
        return true;
      } else {
        errorMessage = ethMessage.data;
        return false;
      }
    } catch (e) {
      errorMessage = e.toString();
      return false;
    } finally {
      if (mounted) {
        setState(() => gasLimitLoad = Load.finish);
      }
    }
  }

  /// 使用 Decimal 精确校验金额，避免浮点精度问题。
  void amountCheck({String value = '', bool includeFee = true}) {
    if (value.isEmpty) value = valueTextEditingController.text;
    final int decimals = _decimals;
    final int minValue = decimals == 0 ? 1 : 0;

    // 格式校验
    if (value.isEmpty) {
      _setAmountError(S.of(context).g_key_46(minValue));
      return;
    }
    final isValidNum = regular.regularNums(value);
    final isValidDec = regular.regularDouble(value);
    final isValidFormat = decimals == 0
        ? isValidNum
        : (isValidNum || isValidDec);
    if (!isValidFormat) {
      _setAmountError(S.of(context).g_key_134);
      return;
    }
    if (!hasNoNonZeroBeyondDecimalPlaces(value, decimals)) {
      _setAmountError(S.of(context).g_key_134);
      return;
    }

    final Decimal decimalValue;
    try {
      decimalValue = Decimal.parse(value);
    } catch (_) {
      _setAmountError(S.of(context).g_key_134);
      return;
    }
    if (decimalValue < Decimal.fromInt(minValue) ||
        decimalValue == Decimal.zero) {
      _setAmountError(S.of(context).g_key_46(minValue));
      return;
    }

    // 余额校验
    final BigInt valueBi = ethToWeiString(value, decimals);
    final isRipple = _blockchainType == BlockchainType.Ripple.name;
    // Ripple keeps a 10-unit reserve; the fee applies to everything except contract calls.
    final reserve = isRipple ? ethToWeiString('10', decimals) : BigInt.zero;
    final chargesFee = includeFee && (isRipple || !_isContract);
    final required =
        valueBi + (chargesFee ? totalGasPrice : BigInt.zero) + reserve;
    if (required > coinModel.balance) {
      _setAmountError(S.of(context).g_key_47);
      return;
    }
    if (!isRipple) transferValue = valueBi;
    amountErrorMessage = '';
    setState(() {});
  }

  void _setAmountError(String msg) {
    amountErrorMessage = msg;
    setState(() {});
  }

  /// Amount text written by the last native Max. While the field still holds
  /// it, the send is a sweep and the sender computes the exact value from the
  /// fees it actually signs with (gas cap and any rollup L1 fee).
  String? _maxAmountText;

  bool get _isNativeMaxSend =>
      !_isContract &&
      _maxAmountText != null &&
      valueTextEditingController.text == _maxAmountText;

  /// (fee cap, priority fee) of the gas option shown on the page, so the
  /// sender signs with the fee the user saw. Null without an advanced EVM
  /// estimate; the sender then derives its own fee as before.
  (BigInt, BigInt)? get _selectedFee {
    final estimate = gasEstimate;
    if (estimate == null ||
        !useAdvancedGas ||
        _blockchainType != BlockchainType.Ethereum.name) {
      return null;
    }
    final option = estimate.currentOption;
    final eip1559 = option.eip1559;
    if (eip1559 != null) {
      return (eip1559.maxFeePerGas, eip1559.maxPriorityFeePerGas);
    }
    final legacy = option.legacy;
    return legacy == null ? null : (legacy.gasPrice, legacy.gasPrice);
  }

  bool get isN42Native => _coinType == CoinType.N.name && !_isContract;

  Future<void> maxTag() async {
    if (gasLimitLoad == Load.loading) return;
    _maxAmountText = null;
    if (_isContract) {
      // 代币 Max 填入的就是整额余额，本身必然合法；不把它作为 amountOverride
      // 传入的话，输入框里残留的旧金额错误会挡掉这次 gas 估算。
      final maxAmount = bigIntToDecimalString(coinModel.balance, _decimals);
      valueTextEditingController.text = maxAmount;
      transferValue = coinModel.balance;
      estimateGasEthLocal(amountOverride: maxAmount);
    } else if (_blockchainType == BlockchainType.Ethereum.name ||
        _blockchainType == BlockchainType.Tron.name) {
      // Avoid probing with the full balance. On N42 only a nonzero value
      // triggers the account creation charge for a fresh recipient.
      // Keep the amount field focused. A delayed Max calculation must not
      // overwrite text the user entered while the gas RPC request was pending.
      final amountBeforeEstimate = valueTextEditingController.text;
      final rOK = await estimateGasEthLocal(
        amountOverride: isN42Native
            ? bigIntToDecimalString(BigInt.one, _decimals)
            : '0',
        dismissKeyboard: false,
      );
      if (rOK == true) {
        if (!mounted ||
            valueTextEditingController.text != amountBeforeEstimate) {
          return;
        }
        transferValue = maxTransferableAmount(
          balance: coinModel.balance,
          fee: totalGasPrice,
        );
        valueTextEditingController.text = bigIntToDecimalString(
          transferValue,
          _decimals,
        );
        if (_blockchainType == BlockchainType.Ethereum.name) {
          _maxAmountText = valueTextEditingController.text;
        }
      }
    } else {
      final reserve = _blockchainType == BlockchainType.Ripple.name
          ? ethToWeiString('10', _decimals)
          : BigInt.zero;
      transferValue = maxTransferableAmount(
        balance: coinModel.balance,
        fee: totalGasPrice,
        reserve: reserve,
      );
      valueTextEditingController.text = toEther(
        transferValue.toString(),
        _decimals,
      ).toString();
    }
    amountCheck();
  }

  Future<void> sendTransaction() async {
    if (load == Load.loading || gasLimitLoad == Load.loading) {
      ToastUtils.show('loading');
      return;
    }
    if (!isN42Native && amountErrorMessage != '') return;
    closeKeyboard();
    // A previous recipient's account creation fee may no longer apply.
    // Check the exact fee after the fresh estimate, before confirmation.
    amountCheck(includeFee: !isN42Native);
    if (amountErrorMessage != '') return;

    setState(() => load = Load.loading);

    final requestedFrom = coinModel.address;
    final requestedNetwork = coinModel.isTest;
    final requestedCoinType = _coinType;
    final requestedWallet = ref.read(wapBridgeProvider).walletIndex;
    final requestedAddress = toTextEditingController.text.trim();
    final requestedAmount = valueTextEditingController.text;
    final requestedNote = noteTextEditingController.text.trim();
    bool unchanged() =>
        coinModel.address == requestedFrom &&
        coinModel.isTest == requestedNetwork &&
        _coinType == requestedCoinType &&
        ref.read(wapBridgeProvider).walletIndex == requestedWallet &&
        toTextEditingController.text.trim() == requestedAddress &&
        valueTextEditingController.text == requestedAmount &&
        noteTextEditingController.text.trim() == requestedNote;
    final toAddr = await toAddressCheck(requestedAddress);
    if (!mounted) return;
    if (!unchanged()) return setState(() => load = Load.finish);
    if (toAddr == null) return setState(() => load = Load.finish);

    if (_blockchainType == BlockchainType.Ethereum.name) {
      final recent = await RecentAddressService.load(_coinType, maxCount: 10);
      if (!mounted) return;
      if (!unchanged()) return setState(() => load = Load.finish);
      final similar = similarRecentEvmAddress(
        toAddr,
        recent.map((entry) => entry.address),
      );
      if (similar != null) {
        final proceed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(S.of(context).g_ui3_similar_address_title),
            content: Text(
              '${S.of(context).g_ui3_similar_address_body}\n\n'
              '${S.of(context).g_wallet_receiver_address}: $toAddr\n\n'
              '${S.of(context).g_key_coin_search_recent}: $similar\n\n'
              '${S.of(context).g_ui3_similar_address_note}',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(S.of(context).g_key_79),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(S.of(context).g_key_batch_continue),
              ),
            ],
          ),
        );
        if (!mounted) return;
        if (proceed != true || !unchanged())
          return setState(() => load = Load.finish);
      }
    }

    final start = LocalAnalytics.instance.capture();
    final estimate = start(ProductMetric.feeEstimate);
    final estimated = await estimateGasEthLocal(resolvedRecipient: toAddr);
    estimate(estimated == true ? ProductResult.success : ProductResult.failed);
    if (!mounted) return;
    if (estimated != true || !unchanged()) {
      return setState(() => load = Load.finish);
    }
    if (errorMessage != '') return setState(() => load = Load.finish);

    // The asynchronous estimate can raise the fee after the initial amount
    // check. Revalidate exact amount + refreshed fee before confirmation.
    amountCheck();
    if (amountErrorMessage != '') return setState(() => load = Load.finish);

    final uBalance = _isContract
        ? (chainModel?.balance ?? BigInt.zero)
        : coinModel.balance;
    if (totalGasPrice > uBalance || coinModel.balance == BigInt.zero) {
      return setState(() => load = Load.finish);
    }
    if (!mounted) return;

    final trModel = _buildTransactionRecord(toAddr);
    final chainUnit = (chainModel?.coin['unit'] ?? coinModel.coin['unit'])
        .toString()
        .toUpperCase();
    final review = start(ProductMetric.transferReview);
    final check = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => buildWalletBaseSend(trModel, chainUnit),
      ),
    );
    review(check == true ? ProductResult.success : ProductResult.cancelled);
    if (!mounted) return;
    if (check == true && unchanged()) {
      await signTx(trModel);
    } else {
      setState(() => load = Load.finish);
    }
  }

  TransationRecordModel _buildTransactionRecord(String toAddr) {
    final trModel = TransationRecordModel()
      ..address = coinModel.address.toString()
      ..from1 = coinModel.address.toString()
      ..to1 = toAddr
      ..addrType = coinModel.addrType
      ..coin = coinModel.coin
      ..coinMiniName = _coinType
      ..walletIndex = ref.read(wapBridgeProvider).walletIndex
      ..contract = coinModel.isTest
          ? coinModel.config.contractTest
          : coinModel.config.contract
      ..isTest = coinModel.isTest ? 1 : 0
      ..gasPrice = totalGasPrice
      ..gas = gas.toInt()
      ..gasPriceValue = gasPrice
      ..price = transferValue;
    if (_blockchainType == BlockchainType.Ethereum.name) {
      trModel.message = noteTextEditingController.text.trim();
    }
    return trModel;
  }

  /// Implemented in host State to construct the confirmation screen.
  Widget buildWalletBaseSend(TransationRecordModel trModel, String chainUnit);

  bool _signing = false;
  String? _preparedHash;
  CompleteMetric? _finishTransfer;

  void beginTransferMeasurement() {
    _finishTransfer = LocalAnalytics.instance.start(ProductMetric.transfer);
  }

  void closeTransferMeasurement() {
    _finishTransfer?.call(
      _signing ? ProductResult.unknown : ProductResult.cancelled,
    );
  }

  Future<int> persistPreparedTransaction(TransationRecordModel record) =>
      AppDatabase().insertTransationRecord(record);

  Future<SendResult> submitWalletTransaction(SendParams params) => SenderFactory
      .instance
      .getSender(params.coinType, chainConfig: params.chainConfig)
      .send(params);

  Future<void> signTx(TransationRecordModel trModel) async {
    final recentAddressOwner = trModel.userUuid.isNotEmpty
        ? trModel.userUuid
        : RecentAddressService.currentUser;
    if (_signing || _preparedHash != null) {
      return;
    }
    if (!signTxCheck()) {
      if (mounted) setState(() => load = Load.finish);
      return;
    }
    bool completedWithExit = false;
    _signing = true;
    try {
      final addrType = coinModel.addrType;
      final chainConfig = _isContract
          ? (chainModel?.coin ?? coinModel.coin)
          : coinModel.coin;
      final pathConfig = CoinConfigView(chainConfig);
      final basePath =
          pathConfig.pathForAddrType(addrType) ?? "m/44'/60'/0'/0/0";
      final path = getPathWithIndex(basePath, coinModel.pathIndex);
      final nativeDecimals = _isContract
          ? ((chainModel?.coin['decimals'] as num?)?.toInt() ?? 18)
          : _decimals;

      final result = await submitWalletTransaction(
        SendParams(
          coinType: _coinType,
          fromAddress: trModel.from1,
          toAddress: trModel.to1,
          amount: toEther(trModel.price.toString(), _decimals).toDouble(),
          decimals: nativeDecimals,
          path: path,
          sendMax: _isNativeMaxSend,
          selectedMaxFeePerGas: _selectedFee?.$1,
          selectedPriorityFeePerGas: _selectedFee?.$2,
          isTest: coinModel.isTest,
          contractAddress: trModel.contract,
          tokenDecimals: _isContract ? _decimals : 0,
          memo: trModel.message,
          privateKey: coinModel.privateKey,
          chainConfig: chainConfig,
          beforeBroadcast: _blockchainType == BlockchainType.Ethereum.name
              ? (hash) async {
                  trModel.txHash = hash;
                  trModel.trId = await persistPreparedTransaction(trModel);
                  if (trModel.trId <= 0) {
                    throw StateError('Transaction was not saved');
                  }
                  _preparedHash = hash;
                }
              : null,
          // 精确 wei 透传:trModel.price 是精确 BigInt,amount 经 double 往返
          // 会上浮、令 MAX 全额被误判余额不足(第三轮 P1)。native/合约分别走
          // valueWeiOverride / tokenValueWeiOverride。
          valueWeiOverride: _isContract ? null : trModel.price,
          tokenValueWeiOverride: _isContract ? trModel.price : null,
        ),
      );

      _finishTransfer?.call(
        result.success && (result.txHash?.isNotEmpty ?? false)
            ? ProductResult.success
            : result.definitelyNotSubmitted || result.definitelyRejected
            ? ProductResult.failed
            : ProductResult.unknown,
      );
      if (result.success || (_preparedHash != null && result.txHash != null)) {
        trModel.txHash = result.txHash ?? '';
        if (trModel.trId == 0) {
          trModel.trId = await persistPreparedTransaction(trModel);
        }
        if (!mounted) return;
        ref.read(tripBridgeProvider).addUndoneTr(trModel, 1);
        await RecentAddressService.save(
          _coinType,
          trModel.to1,
          userUuid: recentAddressOwner,
        );
        if (!mounted) return;
        ToastUtils.show(
          result.success
              ? S.current.g_key_nft_41
              : S.current.g_key_bridge_tx_pending,
        );
        completedWithExit = true;
        Navigator.pop(context);
      } else {
        if (!mounted) return;
        errorMessage = result.error ?? '';
        ToastUtils.show(errorMessage);
      }
    } catch (e) {
      _finishTransfer?.call(ProductResult.unknown);
      errorMessage = e.toString();
      if (mounted) ToastUtils.show(e.toString());
    } finally {
      _signing = false;
      load = Load.finish;
      if (mounted && !completedWithExit) setState(() {});
    }
  }

  bool signTxCheck() {
    final isEthContract =
        _blockchainType == BlockchainType.Ethereum.name && _isContract;
    if (!isEthContract) return true;
    final chainBalance = chainModel?.balance ?? BigInt.zero;
    if (chainBalance == BigInt.zero || totalGasPrice > chainBalance) {
      ToastUtils.show(S.current.g_key_t_29(chainModel?.config.coinType ?? ''));
      return false;
    }
    return true;
  }
}

// File-level helper: dispatches to Tron or Ethereum gas estimation API.
Future<MessageModel> _callGasEstimateApi({
  required CoinModel coinModel,
  required String toAddr,
  required String price,
  required BigInt gasPrice,
  required BigInt gaslimit,
  required String data,
}) async {
  final coinType = coinModel.config.coinType;
  const noLatestChains = {'OKT', 'MTR', 'METIS', 'VIC', 'BOBA', 'OP', 'GO'};

  final decimals = (coinModel.coin['decimals'] as num?)?.toInt() ?? 18;
  final weiValue = ethToWeiString(price, decimals);
  final contract = coinModel.isTest
      ? coinModel.config.contractTest
      : coinModel.config.contract;
  final blockchainType = coinModel.config.blockchainType;
  if (coinType.isEmpty || blockchainType.isEmpty) {
    return MessageModel.error()..data = S.current.g_ui3_invalid_coin_config;
  }

  if (blockchainType == BlockchainType.Tron.name) {
    return TrxApi().getGasEstimateTrx(
      coinModel.address,
      toAddr,
      gasPrice,
      weiValue,
      gaslimit,
      contract: contract,
      isTest: coinModel.isTest,
    );
  }

  final rpc = coinModel.isTest
      ? coinModel.config.serviceTest
      : coinModel.config.service;
  return EthAPI.init(null, rpc, null).getGasLimit(
    coinModel.address,
    toAddr,
    gasPrice,
    weiValue,
    gaslimit,
    contract: contract,
    isTest: coinModel.isTest,
    data: data,
    addLatest: !noLatestChains.contains(coinType),
  );
}
