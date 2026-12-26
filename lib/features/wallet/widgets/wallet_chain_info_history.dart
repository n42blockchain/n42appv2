import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/transactions/transaction_history_list.dart';
import 'package:n42_wallet/features/wallet/widgets/transaction_rows_skeleton.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_chain_info_transactions_item.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Recent transactions of one asset, as slivers so only visible rows build.
/// Shared by the general and the XRP asset pages.
List<Widget> walletChainHistorySlivers(
  BuildContext context, {
  required CoinModel coinModel,
  required bool isBtc,
  required List<dynamic> transactions,
  required bool loading,
  required bool failed,
  required VoidCallback onRetry,
  required VoidCallback onBack,
  Widget? action,
}) {
  final s = S.of(context);
  final c = AppColorTokens.of(context);

  final Widget? placeholder = transactions.isNotEmpty
      ? null
      : loading
      ? const TransactionRowsSkeleton()
      : failed
      ? AppEmptyState(
          icon: Icons.cloud_off_outlined,
          title: s.g_audit_activity_error,
          message: s.g_key_error_19,
          action: AppButton(
            key: const ValueKey('wallet_chain_history_retry'),
            label: s.g_key_retry,
            variant: AppButtonVariant.secondary,
            expand: false,
            onPressed: onRetry,
          ),
        )
      : AppEmptyState(icon: Icons.receipt_long_outlined, title: s.g_key_132);

  return [
    SliverPadding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space2,
      ),
      sliver: SliverToBoxAdapter(
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppTouch.minTarget),
          child: Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    s.g_coin_key_1,
                    style: AppTypography.headline.copyWith(
                      color: c.textPrimary,
                    ),
                  ),
                ),
              ),
              ?action,
            ],
          ),
        ),
      ),
    ),
    SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      sliver: placeholder != null
          ? SliverToBoxAdapter(child: placeholder)
          : SliverList.builder(
              itemCount: transactions.length,
              itemBuilder: (_, index) => WalletChainInfoTransactionsItem(
                coinModel: coinModel,
                type: isBtc ? 0 : 1,
                transactionModel: transactions[index],
                onBack: onBack,
              ),
            ),
    ),
    if (transactions.isNotEmpty)
      SliverPadding(
        padding: EdgeInsets.all(AppSpacing.space8),
        sliver: SliverToBoxAdapter(
          child: AppButton(
            label: s.g_mining_key_49,
            variant: AppButtonVariant.text,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => TransactionHistoryList(coinModel),
              ),
            ),
          ),
        ),
      ),
  ];
}
