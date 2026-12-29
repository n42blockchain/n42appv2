import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/component/pages/scan_page.dart';
import 'package:n42_wallet/features/utils/data_utils.dart';
import 'package:n42_wallet/features/utils/regular.dart';
import 'package:n42_wallet/features/wallet/api/chain_data_api.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/gas_estimate_model.dart';
import 'package:n42_wallet/features/wallet/models/transation_record_model.dart';
import 'package:n42_wallet/features/wallet/pages/send/scan_to_pay_utils.dart';
import 'package:n42_wallet/features/wallet/pages/gas/gas_settings_page.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_utils.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_base_send.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_chain_send_ens.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_chain_send_form.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_chain_send_gas.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_chain_send_logic.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/wallet/services/ens_service.dart';
import 'package:n42_wallet/features/wallet/utils/eip681.dart';
import 'package:n42_wallet/features/wallet/utils/validation/address_validator.dart';
import 'package:n42_wallet/features/wallet/widgets/ens_address_field.dart';
import 'package:n42_wallet/features/wallet/widgets/ens_confirm_dialog.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';

class WalletChainSend extends ConsumerStatefulWidget {
  final CoinModel coinModel;
  final String? initialToAddress;
  final String? initialAmount;

  const WalletChainSend(
    this.coinModel, {
    this.initialToAddress,
    this.initialAmount,
    super.key,
  });

  @override
  ConsumerState<WalletChainSend> createState() => _WalletChainSendState();
}

class _WalletChainSendState extends ConsumerState<WalletChainSend>
    with EnsResolveMixin, SendLogicMixin {
  @override
  CoinModel get coinModel => widget.coinModel;

  CoinModel? _chainModel;

  @override
  CoinModel? get chainModel => _chainModel;

  @override
  set chainModel(CoinModel? v) => _chainModel = v;

  @override
  late final Regular regular = Regular();

  late final DataUtils dataUtils = DataUtils();

  @override
  late final ChainDataApi chainDataApi = ChainDataApi();

  late final AddressValidator addressValidator = AddressValidator(
    chainDataApi: chainDataApi,
  );

  @override
  final TextEditingController toTextEditingController = TextEditingController();
  @override
  final TextEditingController valueTextEditingController =
      TextEditingController();
  @override
  final TextEditingController noteTextEditingController =
      TextEditingController();

  final FocusNode toNode = FocusNode();
  final FocusNode valueNode = FocusNode();
  final FocusNode noteNode = FocusNode();
  late bool _isPaymentRequestAmountLocked;

  @override
  void initState() {
    super.initState();
    // EIP-681 value=0 视为未指定金额：0 过不了金额校验，锁定输入只会让表单卡死。
    final initialAmount = widget.initialAmount?.trim() ?? '';
    final hasRequestAmount =
        initialAmount.isNotEmpty && (double.tryParse(initialAmount) ?? 0) > 0;
    valueTextEditingController.text = hasRequestAmount ? initialAmount : '0';
    _isPaymentRequestAmountLocked = hasRequestAmount;
    toTextEditingController.addListener(_onAddressInputChanged);
    if (widget.initialToAddress?.isNotEmpty == true) {
      toTextEditingController.text = widget.initialToAddress!;
    }
    initData();
  }

  @override
  void dispose() {
    toTextEditingController.removeListener(_onAddressInputChanged);
    cancelEnsTimer();
    toTextEditingController.dispose();
    valueTextEditingController.dispose();
    noteTextEditingController.dispose();
    toNode.dispose();
    valueNode.dispose();
    noteNode.dispose();
    super.dispose();
  }

  void _onAddressInputChanged() {
    onToAddressInputChanged(
      toTextEditingController.text.trim(),
      widget.coinModel.config.coinType,
    );
  }

  @override
  Future<String?> toAddressCheck(String addr) async {
    if (addr.isEmpty) {
      toErrorMessage = S.current.g_key_41;
      setState(() {});
      return null;
    }

    final coinType = widget.coinModel.config.coinType;
    final revision = ensRevision;
    final sender = widget.coinModel.address.toString();
    final isTest = widget.coinModel.isTest;
    bool current() =>
        mounted &&
        revision == ensRevision &&
        widget.coinModel.isTest == isTest &&
        widget.coinModel.config.coinType == coinType &&
        widget.coinModel.address.toString() == sender;
    final result = await addressValidator.validateAddress(
      coinType: coinType,
      address: addr,
      senderAddress: sender,
      allowEns: isEnsSupported(coinType),
    );
    if (!mounted || !current()) return null;

    if (!result.isValid) {
      toErrorMessage = result.errorMessage ?? S.current.g_key_t_50;
      setState(() {});
      return null;
    }

    if (result.isEnsResolved && result.ensName != null) {
      final recipient = (
        isTest,
        sender,
        coinType,
        result.ensName!,
        result.resolvedAddress!,
      );
      if (confirmedRecipient != recipient) {
        confirmedRecipient = null;
        final confirmed = await EnsConfirmDialog.show(
          context: context,
          ensName: result.ensName!,
          resolvedAddress: result.resolvedAddress ?? '',
          tokenSymbol: widget.coinModel.config.symbol,
        );
        if (!current() || !confirmed) return null;
        confirmedRecipient = recipient;
      }
    }

    toErrorMessage = '';
    if (!mounted) return null;
    setState(() {});
    return result.resolvedAddress;
  }

  @override
  void closeKeyboard() {
    FocusScope.of(context).unfocus();
  }

  Future<void> _openGasSettings() async {
    if (gasEstimate == null) return;
    if (isN42Native &&
        toTextEditingController.text.trim().isNotEmpty &&
        valueTextEditingController.text.isNotEmpty &&
        valueTextEditingController.text != '0') {
      amountCheck(includeFee: false);
      if (amountErrorMessage.isNotEmpty) return;
      final estimated = await estimateGasEthLocal();
      if (!mounted || estimated != true) return;
      amountCheck();
    }
    final result = await Navigator.push<GasEstimateModel>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            GasSettingsPage(gasEstimate: gasEstimate!, l1DataFee: l1DataFee),
      ),
    );
    if (result != null && mounted) {
      setState(() {
        gasEstimate = result;
        totalGasPrice = gasEstimate!.currentTotalFee + l1DataFee;
        gasPrice = gasEstimate!.currentOption.effectiveGasPrice;
        gas = gasEstimate!.gasLimit;
      });
    }
  }

  @override
  Widget buildWalletBaseSend(TransationRecordModel trModel, String chainUnit) =>
      WalletBaseSend(trModel, null, chainUnit);

  Future<void> scanQR() async {
    final scanValue = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => ScanPage()),
    );
    if (!mounted) return;
    if (scanValue != null) {
      await _applyScannedValue(scanValue);
    }
  }

  Future<void> _applyScannedValue(String scanValue) async {
    final request = Eip681.parse(scanValue);
    if (request == null) {
      _setRecipient(scanValue);
      await toAddressCheck(scanValue);
      return;
    }

    final resolution = ScanToPayResolver.resolve(
      request: request,
      coinModels: ref.read(wapBridgeProvider).coinList.whereType<CoinModel>(),
      currentCoin: widget.coinModel,
    );
    if (resolution == null) {
      ToastUtils.show(S.of(context).g_key_scan_pay_unsupported);
      return;
    }

    if (!ScanToPayResolver.sameAsset(widget.coinModel, resolution.coinModel)) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => WalletChainSend(
            resolution.coinModel,
            initialToAddress: resolution.recipient,
            initialAmount: resolution.amount,
          ),
        ),
      );
      return;
    }

    _setRecipient(resolution.recipient);
    if (resolution.amount != null) {
      setState(() {
        _isPaymentRequestAmountLocked = true;
        valueTextEditingController.text = resolution.amount!;
        amountCheck(value: resolution.amount!);
      });
    }
    await toAddressCheck(resolution.recipient);
  }

  void _setRecipient(String address) {
    toTextEditingController.text = address;
    if (!EnsService.isEnsName(address)) {
      setState(() {
        ensStatus = EnsResolveStatus.idle;
        ensResult = null;
      });
    }
  }

  void searchToAddressWidget() {
    showAddressPickerSheet(
      context,
      coinModel: widget.coinModel,
      onAddressSelected: (addr) {
        toTextEditingController.text = addr;
        toAddressCheck(addr);
      },
      onScanQR: () async {
        Navigator.pop(context);
        await scanQR();
      },
    );
  }

  Color _themeColor(AppThemeKeys key) =>
      AppColorTokens.resolve(context, key.name);

  bool get _isEvm =>
      widget.coinModel.config.blockchainType == BlockchainType.Ethereum.name;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        text: '${S.of(context).g_key_37} ${widget.coinModel.config.miniName}',
      ),
      body: SafeArea(
        child: GestureDetector(
          onTap: closeKeyboard,
          child: Stack(
            children: [
              Positioned.fill(
                child: SingleChildScrollView(child: _buildScrollContent()),
              ),
              _buildSendButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScrollContent() {
    final isContract = widget.coinModel.config.isContract as bool? ?? false;
    return Column(
      children: [
        RecentAddressBar(
          coinType: widget.coinModel.config.coinType,
          onSelected: (addr) {
            toTextEditingController.text = addr;
            toAddressCheck(addr);
          },
        ),
        SendToWidget(
          controller: toTextEditingController,
          focusNode: toNode,
          nextFocusNode: valueNode,
          toErrorMessage: toErrorMessage,
          ensStatus: ensStatus,
          ensResult: ensResult,
          onAddressValidate: (addr) async => toAddressCheck(addr),
          onSearchTap: searchToAddressWidget,
        ),
        SendAmountWidget(
          coinModel: widget.coinModel,
          controller: valueTextEditingController,
          focusNode: valueNode,
          nextFocusNode: toNode,
          amountErrorMessage: amountErrorMessage,
          onChanged: (v) => amountCheck(value: v),
          onEditingComplete: amountCheck,
          onMaxTap: maxTag,
          isAmountLocked: _isPaymentRequestAmountLocked,
        ),
        if (_isEvm && !isContract)
          SendNoteWidget(
            controller: noteTextEditingController,
            focusNode: noteNode,
            nextFocusNode: toNode,
            noteErrorMessage: noteErrorMessage,
            onChanged: (v) {
              noteErrorMessage = v.length > 100
                  ? S.of(context).nicknameMessage(100)
                  : '';
              setState(() {});
            },
          ),
        _buildMinerFee(),
        SendErrorWidget(message: errorMessage),
        const SizedBox(height: 100),
      ],
    );
  }

  Widget _buildMinerFee() {
    if (gasEstimate != null && useAdvancedGas && _isEvm) {
      return AdvancedMinerFeeWidget(
        coinModel: widget.coinModel,
        chainModel: _chainModel,
        gasEstimate: gasEstimate!,
        totalGasPrice: totalGasPrice,
        onGasSettingsTap: _openGasSettings,
        l1DataFee: l1DataFee,
      );
    }
    return StandardMinerFeeWidget(
      coinModel: widget.coinModel,
      chainModel: _chainModel,
      gasPrice: gasPrice,
      gas: gas,
      totalGasPrice: totalGasPrice,
    );
  }

  Widget _buildSendButton() {
    final isLoading = load == Load.loading;

    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Column(
        children: [
          Divider(height: 0.5, indent: 0, endIndent: 0),
          Container(
            padding: EdgeInsets.all(AppSpacing.space8),
            // Grows past the design height so the 44pt button is never clipped.
            constraints: BoxConstraints(minHeight: 74.0),
            color: _themeColor(AppThemeKeys.backGroundColor),
            child: AppButton(
              label: S.of(context).g_key_48,
              onPressed: sendTransaction,
              loading: isLoading,
            ),
          ),
        ],
      ),
    );
  }
}
