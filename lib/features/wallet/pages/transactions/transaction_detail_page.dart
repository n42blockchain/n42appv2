import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/shared/utils/in_app_browser.dart';
import 'package:n42_wallet/features/wallet/utils/browser/browser_txhash.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/generated/l10n.dart';

import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/transactions/btc_replace_actions.dart';
import 'package:n42_wallet/features/wallet/pages/transactions/transaction_detail_widgets.dart';

class TransactionDetailPage extends StatelessWidget {
  final String? time;
  final String? from;
  final String? to;
  final String? txHash;
  final String? gas;
  final String? gasPrice;
  final String? gasUsed;
  final String? blockNumber;
  final String? coinType;
  final String? value;
  final bool? isTest;

  /// Local record status label, e.g. pending / success / not confirmed.
  final String? status;

  /// Explanation shown under [status] when its outcome is not known.
  final String? statusHint;

  /// BTC account that sent [txHash]; enables speed-up / cancel (RBF) while
  /// the transaction is unconfirmed.
  final CoinModel? btcReplaceAccount;

  /// Called with the replacement transaction's hash.
  final ValueChanged<String>? onReplaced;

  const TransactionDetailPage({
    this.time,
    this.from,
    this.to,
    this.txHash,
    this.gas,
    this.gasPrice,
    this.blockNumber,
    this.coinType,
    this.gasUsed,
    this.value,
    this.isTest,
    this.status,
    this.statusHint,
    this.btcReplaceAccount,
    this.onReplaced,
    super.key,
  });

  /// [status] is already a localized label; it decides the badge look.
  TxOutcome _outcome(S s) {
    if (status == s.g_key_t_1) return TxOutcome.success;
    if (status == s.g_key_t_2) return TxOutcome.pending;
    if (status == s.g_key_t_3) return TxOutcome.failed;
    return TxOutcome.unknown;
  }

  @override
  Widget build(BuildContext context) {
    final explorerUrl = (coinType != null && txHash != null)
        ? getBrowserTxHash(coinType!, txHash!, isTest: isTest)
        : '';
    final s = S.of(context);
    final ensType = coinType ?? 'ETH';
    return Scaffold(
      appBar: AppBarWidget(
        text: s.g_key_tran_4,
        actions: explorerUrl.isNotEmpty
            ? [
                IconButton(
                  icon: const Icon(Icons.open_in_browser_outlined),
                  tooltip: s.g_key_196,
                  onPressed: () => InAppBrowser.open(context, explorerUrl),
                ),
              ]
            : null,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TxSummary(
                amount: value ?? '',
                status: status,
                outcome: _outcome(s),
                hint: statusHint,
              ),
              TxFactCard(
                rows: [
                  txAddressFact(context, s.g_key_75, from, coinType: ensType),
                  txAddressFact(context, s.g_key_38, to, coinType: ensType),
                ],
              ),
              TxFactCard(
                rows: [
                  txFact(context, s.g_key_wallet_k25, time),
                  txFact(context, s.g_key_wallet_k54, blockNumber),
                  txFact(context, s.g_key_t_7, gas),
                  txFact(context, s.g_key_t_15, gasPrice),
                  txFact(context, s.g_key_t_6, gasUsed),
                  txCopyFact(context, s.g_key_wallet_k37, txHash),
                ],
              ),
              if (btcReplaceAccount != null && (txHash ?? '').isNotEmpty)
                BtcReplaceActions(
                  coinModel: btcReplaceAccount!,
                  txHash: txHash!,
                  onReplaced: onReplaced,
                ),
              SizedBox(height: AppSpacing.space12),
            ],
          ),
        ),
      ),
    );
  }
}
