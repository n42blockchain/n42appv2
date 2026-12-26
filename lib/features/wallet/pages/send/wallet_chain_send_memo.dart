import 'package:n42_wallet/features/wallet/api/chain_api/near_api.dart';
import 'package:n42_wallet/features/wallet/services/egld_quote_service.dart';
import 'package:n42_wallet/features/wallet/services/cardano_quote_service.dart';
import 'package:n42_wallet/features/wallet/utils/cardano/transfer_plan.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/xlm_api.dart';
import 'package:n42_wallet/features/wallet/utils/stellar/spendable_balance.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/transaction_providers.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/sqlite/app_database.dart';
import 'package:n42_wallet/features/wallet/data/transaction_record_dao.dart';
import 'package:n42_wallet/features/utils/regular.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/cosmos_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/sender_factory.dart';
import 'package:n42_wallet/features/wallet/api/coin_wallet_ops.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/transation_record_model.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_form.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_utils.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_base_send.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/features/wallet/services/recent_address_service.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/utils/transaction/coin_gas.dart';
import 'package:n42_wallet/features/wallet/widgets/non_evm_fee_selector.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import 'package:n42_wallet/features/wallet/utils/decimal_amount.dart';

part 'wallet_chain_send_memo_logic.dart';
part 'wallet_chain_send_memo_widgets.dart';

/// 通用 Memo 发送页，覆盖所有无专属发送页的非 EVM 链。
///
/// 支持：收款地址、金额、可选备注（Memo/Note）。
/// 实际交易由 [SenderFactory] 路由到对应链的 [ChainSender]；若链暂不支持，
/// 则捕获异常并友好提示。
class WalletChainSendMemo extends ConsumerStatefulWidget {
  final CoinModel coinModel;
  final XlmApi? stellarApi;
  final NearApi Function(bool)? nearApiFactory;
  final CardanoQuoteService? cardanoQuotes;
  final EgldQuoteService? egldQuotes;
  final Future<SendResult> Function(SendParams)? transactionSender;
  final Future<int> Function(TransationRecordModel)? persistTransaction;
  final Future<bool> Function(TransationRecordModel)?
  releaseUnsubmittedTransaction;
  final Future<bool> Function(TransationRecordModel)? markTransactionDispatch;
  final Future<int> Function(TransationRecordModel)? dismissPendingTransactions;
  final Future<bool> Function(TransationRecordModel, String)?
  markTransactionRejected;
  const WalletChainSendMemo(
    this.coinModel, {
    super.key,
    this.transactionSender,
    this.stellarApi,
    this.nearApiFactory,
    this.cardanoQuotes,
    this.egldQuotes,
    this.persistTransaction,
    this.markTransactionDispatch,
    this.releaseUnsubmittedTransaction,
    this.dismissPendingTransactions,
    this.markTransactionRejected,
  });

  @override
  ConsumerState<WalletChainSendMemo> createState() =>
      _WalletChainSendMemoState();
}

class _WalletChainSendMemoState extends ConsumerState<WalletChainSendMemo>
    with _MemoSendLogicMixin, _MemoSendWidgetsMixin {
  @override
  void initState() {
    super.initState();
    valueCtrl.text = '0';
    if (_isEgldNative) {
      for (final controller in [toCtrl, valueCtrl, memoCtrl]) {
        controller.addListener(_invalidateEgldQuote);
      }
    }
    initData();
  }

  @override
  void dispose() {
    toCtrl.dispose();
    valueCtrl.dispose();
    memoCtrl.dispose();
    toNode.dispose();
    valueNode.dispose();
    memoNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SendFormScaffold(
      title: widget.coinModel.config.miniName.toUpperCase(),
      onDismissKeyboard: closeKeyboard,
      onSend: sendTransaction,
      loading: load == Load.loading,
      children: [
        SendRecipientField(
          coinType: widget.coinModel.config.coinType,
          controller: toCtrl,
          focusNode: toNode,
          errorMessage: toError,
          onAddress: toAddressCheck,
          onEditingComplete: () {
            FocusScope.of(context).requestFocus(valueNode);
            toAddressCheck(toCtrl.text.trim());
          },
        ),
        SendAmountCard(
          coinModel: widget.coinModel,
          controller: valueCtrl,
          focusNode: valueNode,
          errorMessage: amountError,
          onChanged: (value) => amountCheck(value: value),
          onEditingComplete: () {
            amountCheck();
            FocusScope.of(context).requestFocus(toNode);
          },
          onMax: maxTag,
        ),
        SendExtraField(
          label: S.of(context).g_key_send_memo_label,
          hintText: S.of(context).g_key_send_memo_hint,
          controller: memoCtrl,
          focusNode: memoNode,
          maxLines: 2,
          onEditingComplete: closeKeyboard,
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
