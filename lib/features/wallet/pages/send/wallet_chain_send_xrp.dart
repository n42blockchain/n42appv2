import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';
import 'package:n42_wallet/features/sqlite/app_database.dart';
import 'package:n42_wallet/features/wallet/data/transaction_record_dao.dart';
import 'package:n42_wallet/features/utils/regular.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/xrp_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_data_api.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/sender_factory.dart';
import 'package:n42_wallet/features/wallet/api/coin_wallet_ops.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/transation_record_model.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_base_send.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/utils/transaction/coin_gas.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:intl/intl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/transaction_providers.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:decimal/decimal.dart' as dec;
import 'package:n42_wallet/features/wallet/pages/send/send_form.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_utils.dart';
import 'package:n42_wallet/features/wallet/services/recent_address_service.dart';
import 'package:n42_wallet/features/wallet/widgets/non_evm_fee_selector.dart';

import 'package:n42_wallet/features/wallet/utils/decimal_amount.dart';

part 'wallet_chain_send_xrp_logic.dart';
part 'wallet_chain_send_xrp_widgets.dart';

class WalletChainSendXrp extends ConsumerStatefulWidget {
  final CoinModel coinModel;
  final String? initialToAddress;
  const WalletChainSendXrp(this.coinModel, {this.initialToAddress, super.key});

  @override
  ConsumerState<WalletChainSendXrp> createState() => _WalletChainSendXrpState();
}

class _WalletChainSendXrpState extends ConsumerState<WalletChainSendXrp>
    with _XrpSendLogicMixin, _XrpSendWidgetsMixin {
  @override
  void initState() {
    super.initState();
    valueTextEditingController.text = "0";
    if (widget.initialToAddress?.isNotEmpty == true) {
      toTextEditingController.text = widget.initialToAddress!;
    }
    initData();
  }

  @override
  void dispose() {
    toTextEditingController.dispose();
    valueTextEditingController.dispose();
    destTagCtrl.dispose();
    toNode.dispose();
    valueNode.dispose();
    destTagNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SendFormScaffold(
      title: widget.coinModel.config.miniName,
      onDismissKeyboard: closeKeyboard,
      onSend: sendTransaction,
      loading: load == Load.loading,
      children: [
        SendRecipientField(
          coinType: widget.coinModel.config.coinType,
          controller: toTextEditingController,
          focusNode: toNode,
          errorMessage: toErrorMessage,
          onAddress: toAddressCheck,
          onEditingComplete: () {
            FocusScope.of(context).requestFocus(valueNode);
            toAddressCheck(toTextEditingController.text.trim());
          },
        ),
        SendExtraField(
          label:
              '${S.of(context).g_ui_destination_tag} ${S.of(context).g_xrp_optional}',
          hintText: S.of(context).g_xrp_dest_tag_hint,
          controller: destTagCtrl,
          focusNode: destTagNode,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        SendAmountCard(
          coinModel: widget.coinModel,
          controller: valueTextEditingController,
          focusNode: valueNode,
          errorMessage: amountErrorMessage,
          balanceLines: balanceLines(),
          onChanged: (value) => amountCheck(value: value),
          onEditingComplete: () {
            amountCheck();
            FocusScope.of(context).requestFocus(toNode);
          },
          onMax: maxTag,
        ),
        SendCostCard(
          coinModel: widget.coinModel,
          chainModel: chainModel,
          fee: NonEvmFeeCompact(
            feeText: sendFeeText(widget.coinModel, chainModel, totalGasPrice),
            fiatText: sendFeeFiat(widget.coinModel, chainModel, totalGasPrice),
          ),
        ),
        recipientAccountCard(),
        SendErrorWidget(
          message: errorMessage,
          margin: EdgeInsets.only(top: AppSpacing.space6),
        ),
      ],
    );
  }
}
