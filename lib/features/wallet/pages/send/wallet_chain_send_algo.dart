import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';
import 'package:n42_wallet/features/sqlite/app_database.dart';
import 'package:n42_wallet/features/wallet/data/transaction_record_dao.dart';
import 'package:n42_wallet/features/utils/regular.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/algo_api.dart';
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

import 'package:intl/intl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/transaction_providers.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_form.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_utils.dart';
import 'package:n42_wallet/features/wallet/services/recent_address_service.dart';
import 'package:n42_wallet/features/wallet/widgets/info_row.dart';
import 'package:n42_wallet/features/wallet/widgets/non_evm_fee_selector.dart';

import 'package:n42_wallet/features/wallet/utils/decimal_amount.dart';

part 'wallet_chain_send_algo_logic.dart';
part 'wallet_chain_send_algo_widgets.dart';

class WalletChainSendAlgo extends ConsumerStatefulWidget {
  final CoinModel coinModel;
  final String? initialToAddress;
  const WalletChainSendAlgo(this.coinModel, {this.initialToAddress, super.key});

  @override
  ConsumerState<WalletChainSendAlgo> createState() =>
      _WalletChainSendAlgoState();
}

class _WalletChainSendAlgoState extends ConsumerState<WalletChainSendAlgo>
    with _AlgoSendLogicMixin, _AlgoSendWidgetsMixin {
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
    toNode.dispose();
    valueNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isAlgoCoin = widget.coinModel.config.coinType == CoinType.ALGO.name;
    return SendFormScaffold(
      title: widget.coinModel.config.miniName,
      onDismissKeyboard: closeKeyboard,
      sendLabel: algoTokenAdd
          ? S.of(context).g_key_48
          : S.of(context).g_key_159,
      onSend: () =>
          algoTokenAdd ? sendTransaction() : sendTransactionAlgoTokenEdit(true),
      loading: load == Load.loading,
      children: [
        if (isAlgoCoin && !algoTokenAdd)
          algoAddToken()
        else ...[
          SendRecipientField(
            coinType: widget.coinModel.config.coinType,
            controller: toTextEditingController,
            focusNode: toNode,
            errorMessage: toErrorMessage,
            showRecents: isAlgoCoin,
            onAddress: toAddressCheck,
            onEditingComplete: () {
              FocusScope.of(context).requestFocus(valueNode);
              toAddressCheck(toTextEditingController.text);
            },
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
            onMax: showMaxButton ? maxTag : null,
          ),
        ],
        costCard(),
        SendErrorWidget(
          message: errorMessage,
          margin: EdgeInsets.only(top: AppSpacing.space6),
        ),
      ],
    );
  }
}
