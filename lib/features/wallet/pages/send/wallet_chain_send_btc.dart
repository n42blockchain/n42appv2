import 'dart:async';

import 'package:decimal/decimal.dart' as dec;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flustars_flutter3/flustars_flutter3.dart' as flustars;
import 'package:intl/intl.dart';
import 'package:validators/validators.dart';

import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/component/pages/scan_page.dart';
import 'package:n42_wallet/features/sqlite/app_database.dart';
import 'package:n42_wallet/features/wallet/data/transaction_record_dao.dart';
import 'package:n42_wallet/features/utils/regular.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/btc_api.dart';
import 'package:n42_wallet/features/wallet/api/gas_tracker_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_data_api.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';
import 'package:n42_wallet/features/wallet/api/sender/btc_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/features/wallet/models/btc_transaction_recode_model.dart';
import 'package:n42_wallet/features/wallet/api/coin_wallet_ops.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/non_evm_fee_model.dart';
import 'package:n42_wallet/features/wallet/pages/gas/non_evm_gas_settings_page.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_form.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_utils.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_base_send.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/transaction_providers.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/services/recent_address_service.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/widgets/info_row.dart';
import 'package:n42_wallet/features/wallet/widgets/non_evm_fee_selector.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/utils/transaction/utxo_order.dart';

import 'package:n42_wallet/features/wallet/utils/decimal_amount.dart';

part 'wallet_chain_send_btc_logic.dart';
part 'wallet_chain_send_btc_tx.dart';
part 'wallet_chain_send_btc_widgets.dart';

class WalletChainSendBtc extends ConsumerStatefulWidget {
  final CoinModel coinModel;
  final String? toAmount;
  final String? toAddress;

  const WalletChainSendBtc(
    this.coinModel, {
    this.toAddress,
    this.toAmount,
    super.key,
  });

  @override
  ConsumerState<WalletChainSendBtc> createState() => _WalletChainSendBtcState();
}

class _WalletChainSendBtcState extends ConsumerState<WalletChainSendBtc>
    with _BtcSendLogicMixin, _BtcSendTxMixin, _BtcSendWidgetsMixin {
  final oCcy = NumberFormat('#,##0.00########', 'en_US');

  @override
  void initState() {
    super.initState();
    valueTextEditingController.text = '0';
    if (widget.toAddress != null) {
      toTextEditingController.text = widget.toAddress!;
      valueTextEditingController.text = widget.toAmount ?? '0';
      toTextFieldEnabel = false;
    }
    initData();
  }

  /// An amount is fixed only if it came along with the address.
  bool get _amountEnabled => toTextFieldEnabel || widget.toAmount == null;

  @override
  void dispose() {
    _amountDebounce?.cancel();
    toTextEditingController.dispose();
    valueTextEditingController.dispose();
    byteFeeTextEditingController.dispose();
    toNode.dispose();
    valueNode.dispose();
    byteFeeNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SendFormScaffold(
      title: widget.coinModel.config.miniName,
      onDismissKeyboard: closeKeyboard,
      onSend: reviewTransaction,
      loading: load == Load.loading || _sendPreparing,
      children: [
        SendRecipientField(
          coinType: widget.coinModel.config.coinType,
          controller: toTextEditingController,
          focusNode: toNode,
          errorMessage: toErrorMessage,
          enabled: toTextFieldEnabel,
          onAddress: toAddressCheck,
          onEditingComplete: () {
            FocusScope.of(context).requestFocus(valueNode);
            toAddressCheck(toTextEditingController.text.trim());
          },
          onScan: scanQR,
        ),
        SendAmountCard(
          coinModel: widget.coinModel,
          controller: valueTextEditingController,
          focusNode: valueNode,
          errorMessage: amountErrorMessage,
          enabled: _amountEnabled,
          onChanged: (value) {
            // A typed amount ends "send max", which would send everything.
            _fee.maxPrice = 0;
            // Debounced so typing does not start a UTXO/native call per key.
            _amountDebounce?.cancel();
            _amountDebounce = Timer(
              const Duration(milliseconds: 300),
              () => amountCheck(value: value),
            );
          },
          onEditingComplete: () {
            amountCheck();
            FocusScope.of(context).requestFocus(toNode);
          },
          onMax: _amountEnabled ? maxTag : null,
        ),
        costCard(),
        SendErrorWidget(
          message: errorMessage,
          margin: EdgeInsets.only(top: AppSpacing.space6),
        ),
      ],
    );
  }
}
