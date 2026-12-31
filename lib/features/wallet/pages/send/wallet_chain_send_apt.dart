// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/wallet/services/apt_submission_journal.dart';
import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/features/sqlite/app_database.dart';
import 'package:n42_wallet/features/wallet/data/transaction_record_dao.dart';
import 'package:n42_wallet/features/utils/regular.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/apt_api.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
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
import 'package:n42_wallet/features/wallet/widgets/non_evm_fee_selector.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/utils/decimal_amount.dart';
import 'package:n42_wallet/features/wallet/utils/transaction/coin_gas.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/transaction_providers.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';

part 'wallet_chain_send_apt_logic.dart';

class WalletChainSendApt extends ConsumerStatefulWidget {
  final CoinModel coinModel;
  final String? initialToAddress;
  final ChainSender? sender;
  final AptSubmissionJournal? submissionJournal;
  final AptApi? recoveryApi;
  final Future<void> Function(AptPendingSubmission, AptTransactionReceipt)?
  recoveryWriter;
  final Future<int> Function(TransationRecordModel)? transactionWriter;
  const WalletChainSendApt(
    this.coinModel, {
    this.initialToAddress,
    this.sender,
    this.submissionJournal,
    this.recoveryApi,
    this.recoveryWriter,
    this.transactionWriter,
    super.key,
  });

  @override
  ConsumerState<WalletChainSendApt> createState() => _WalletChainSendAptState();
}

class _WalletChainSendAptState extends ConsumerState<WalletChainSendApt>
    with _AptSendLogicMixin {
  @override
  void initState() {
    super.initState();
    valueTextEditingController.text = '0';
    if (widget.initialToAddress?.isNotEmpty == true) {
      toTextEditingController.text = widget.initialToAddress!;
    }
    initData();
    refreshPending();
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
    return SendFormScaffold(
      title: widget.coinModel.config.miniName,
      onDismissKeyboard: closeKeyboard,
      onSend:
          _checkingPending ||
              _pendingLoadError ||
              _pendingSubmission != null ||
              _acceptedHash != null
          ? null
          : sendTransaction,
      loading: load == Load.loading,
      children: [
        if (_pendingSubmission != null || _pendingLoadError)
          Padding(
            padding: EdgeInsets.only(bottom: AppSpacing.space8),
            child: AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).g_key_bridge_tx_pending,
                    style: AppTypography.headline.copyWith(
                      color: AppColorTokens.of(context).textPrimary,
                    ),
                  ),
                  if (_pendingSubmission != null)
                    SelectableText(
                      _pendingSubmission!.hash,
                      style: AppTypography.footnote.copyWith(
                        color: AppColorTokens.of(context).textSecondary,
                      ),
                    ),
                  TextButton.icon(
                    key: const ValueKey('apt-recovery-refresh'),
                    onPressed: _checkingPending ? null : recoverPending,
                    icon: const Icon(Icons.refresh),
                    label: Text(S.of(context).g_key_bridge_refresh),
                  ),
                ],
              ),
            ),
          ),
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
        SendAmountCard(
          coinModel: widget.coinModel,
          controller: valueTextEditingController,
          focusNode: valueNode,
          errorMessage: amountErrorMessage,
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
        SendErrorWidget(
          message: errorMessage,
          margin: EdgeInsets.only(top: AppSpacing.space6),
        ),
      ],
    );
  }
}
