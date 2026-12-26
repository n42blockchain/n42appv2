import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/security/address_label_service.dart';
import 'package:n42_wallet/features/wallet/api/chain_data_enhanced_api.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/btc_transaction_recode_model.dart';
import 'package:n42_wallet/features/wallet/models/transation_record_model.dart';
import 'package:n42_wallet/features/wallet/provider/transaction_state_resolver.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart'
    show toEther;
import 'package:n42_wallet/features/wallet/pages/transactions/transaction_detail_eth.dart';
import 'package:n42_wallet/features/wallet/pages/transactions/transaction_detail_page.dart';
import 'package:n42_wallet/features/wallet/pages/transactions/transaction_detail_trx.dart';
import 'package:n42_wallet/features/wallet/widgets/ens_address_display.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';

class WalletChainInfoTransactionsItem extends StatelessWidget {
  final int? type; //0 BTC类型的 1 除了btc其它类型的
  final dynamic transactionModel;
  final CoinModel? coinModel;
  final dynamic onBack;

  /// Local aggregate history has no signing account or derivation context.
  final bool readOnly;
  const WalletChainInfoTransactionsItem({
    required this.type,
    required this.transactionModel,
    required this.coinModel,
    required this.onBack,
    this.readOnly = false,
    super.key,
  });

  bool get _isBtcType => type == 0;

  CoinConfigView get _config =>
      CoinConfigView(transactionModel.coin as Map<String, dynamic>);

  String get _amountLabel =>
      '${toEther(transactionModel.price.toString(), _config.decimals)} '
      '${_config.unit.toUpperCase()}';

  bool _isOutgoing() {
    if (_isBtcType) {
      final tx = transactionModel as BtcTransactionRecodeModel;
      final index = tx.inputsAddressList.indexWhere(
        (e) =>
            coinModel!.address.toString().toUpperCase() ==
            e.toString().toUpperCase(),
      );
      return index != -1;
    }
    return transactionModel.from1.toString().toLowerCase() ==
        coinModel!.address.toString().toLowerCase();
  }

  String _counterpartyAddress(bool isOut) {
    if (_isBtcType) {
      final tx = transactionModel as BtcTransactionRecodeModel;
      return isOut ? tx.outputAddressStrValue : tx.inputAddressStrValue;
    }
    return isOut ? transactionModel.to1 : transactionModel.from1;
  }

  bool get _isMempoolTx => transactionModel is MempoolTxItem;

  /// Pending for longer than the resolver's unknown threshold: the chain has
  /// not given a result, so "pending" would overstate what is known.
  bool get _isUnconfirmed =>
      !_isBtcType &&
      transactionModel is TransationRecordModel &&
      TransactionStateResolver.isUnconfirmed(transactionModel);

  String get _statusText => _isUnconfirmed
      ? S.current.g_tx_status_unconfirmed
      : getBuyStateText(transactionModel.state);

  AppBadgeTone get _statusTone {
    if (_isUnconfirmed) return AppBadgeTone.warning;
    return switch (transactionModel.state) {
      1 => AppBadgeTone.success,
      2 => AppBadgeTone.danger,
      _ => AppBadgeTone.neutral,
    };
  }

  String get _coinTypeForEns {
    final coinType = coinModel?.config.coinType;
    return coinType == null || coinType.isEmpty ? 'ETH' : coinType;
  }

  @override
  Widget build(BuildContext context) {
    if (_isMempoolTx) return _buildMempoolTxCard(context);

    final isOut = _isOutgoing();
    final counterparty = _counterpartyAddress(isOut);
    final message = _isBtcType ? '' : '${transactionModel.message ?? ''}';
    final secondary = _secondaryStyle(context);

    return _card(
      context,
      isOut: isOut,
      onTap: () => _onItemTap(context),
      children: [
        _spread([
          Text(
            isOut ? S.of(context).g_key_t_4 : S.of(context).g_key_t_5,
            style: AppTypography.headline.copyWith(
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
          // The sign repeats the direction, so it never rests on the icon
          // alone. The amount wraps rather than being cut.
          Text(
            transactionModel.price.toString() == '0'
                ? _amountLabel
                : '${isOut ? '−' : '+'}$_amountLabel',
            textAlign: TextAlign.end,
            style: AppTypography.headline.copyWith(
              color: AppColorTokens.of(context).textPrimary,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ]),
        SizedBox(height: AppSpacing.space2),
        _spread([
          EnsAddressText(
            address: counterparty,
            coinType: _coinTypeForEns,
            style: secondary,
          ),
          Text(transactionModel.getTxTimeStr(), style: secondary),
        ]),
        SizedBox(height: AppSpacing.space2),
        Wrap(
          spacing: AppSpacing.space4,
          runSpacing: AppSpacing.space2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            // Settled rows are the norm and stay quiet; the rest stand out.
            if (transactionModel.state == 1)
              Text(_statusText, style: secondary)
            else if (_statusText.isNotEmpty)
              AppBadge(
                label: _statusText,
                tone: _statusTone,
                icon: _statusIcon,
              ),
            ?_buildAddressLabel(counterparty),
          ],
        ),
        if (message.isNotEmpty) ...[
          SizedBox(height: AppSpacing.space2),
          Text(
            message,
            style: secondary,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
          ),
        ],
        if (transactionModel.state == 2 &&
            '${transactionModel.errorMessage}'.isNotEmpty) ...[
          SizedBox(height: AppSpacing.space2),
          Text(
            '${transactionModel.errorMessage}',
            style: secondary.copyWith(
              color: _readable(
                context,
                AppColorTokens.of(context).danger,
                AppColorTokens.of(context).bgSurface,
              ),
            ),
          ),
        ],
      ],
    );
  }

  IconData get _statusIcon => switch (transactionModel.state) {
    2 => Icons.close_rounded,
    _ => Icons.schedule_rounded,
  };

  TextStyle _secondaryStyle(BuildContext context) => AppTypography.footnote
      .copyWith(color: AppColorTokens.of(context).textSecondary);

  /// Two values at the row's ends; the second drops to its own line when they
  /// do not fit, for example at large text sizes.
  Widget _spread(List<Widget> children) => Wrap(
    alignment: WrapAlignment.spaceBetween,
    crossAxisAlignment: WrapCrossAlignment.center,
    spacing: AppSpacing.space4,
    runSpacing: AppSpacing.space2,
    children: children,
  );

  Widget _card(
    BuildContext context, {
    required bool isOut,
    required List<Widget> children,
    VoidCallback? onTap,
  }) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      child: AppCard(
        onTap: onTap,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: c.disabledBg,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isOut
                    ? Icons.arrow_upward_rounded
                    : Icons.arrow_downward_rounded,
                size: 20,
                color: c.textPrimary,
              ),
            ),
            SizedBox(width: AppSpacing.space6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// [color] shifted until it reaches 4.5:1 on [background].
  Color _readable(BuildContext context, Color color, Color background) =>
      AppContrast.ensure(color, [
        background,
      ], darken: Theme.of(context).brightness != Brightness.dark);

  Future<void> _pushAndCallback(BuildContext context, Widget page) async {
    final r = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
    if (!context.mounted) return;
    if (r == true) onBack();
  }

  Future<void> _onItemTap(BuildContext context) async {
    if (_isBtcType || readOnly) {
      _openDetailPage(context);
      return;
    }

    final blockchainType = coinModel!.config.blockchainType;
    final txHash = transactionModel.txHash;

    if (blockchainType == BlockchainType.Ethereum.name) {
      _pushAndCallback(context, TransactionDetailEth(coinModel!, txHash));
    } else if (blockchainType == BlockchainType.Tron.name) {
      _pushAndCallback(context, TransactionDetailTrx(coinModel!, txHash));
    } else {
      _openDetailPage(context);
    }
  }

  /// Generic detail page. BTC-type rows show the input address as sender and
  /// no status; other rows show the stored sender and status.
  void _openDetailPage(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TransactionDetailPage(
          from: _isBtcType ? transactionModel.address : transactionModel.from1,
          to: transactionModel.to1,
          txHash: transactionModel.txHash,
          value: _amountLabel,
          coinType: _config.coinType,
          time: transactionModel.getTxTimeStr(),
          isTest: coinModel?.isTest,
          status: _isBtcType ? null : _statusText,
          statusHint: _isUnconfirmed
              ? S.current.g_tx_status_unconfirmed_hint
              : null,
          // Only the sending BTC account may replace its own transaction.
          btcReplaceAccount:
              !readOnly && coinModel != null && _config.coinType == 'BTC'
              ? coinModel
              : null,
          onReplaced: (_) => onBack(),
        ),
      ),
    );
  }

  /// 获取交易状态文本
  String getBuyStateText(int state) => switch (state) {
    0 => S.current.g_key_t_2,
    1 => S.current.g_key_t_1,
    2 => S.current.g_key_t_3,
    _ => "",
  };

  Widget? _buildAddressLabel(String address) {
    final label = AddressLabelService.getLabel(address);
    if (label == null) return null;

    final tone = switch (label.riskLevel) {
      'danger' => AppBadgeTone.danger,
      'caution' => AppBadgeTone.warning,
      _ => AppBadgeTone.success,
    };
    return AppBadge(label: label.name, tone: tone);
  }

  Widget _buildMempoolTxCard(BuildContext context) {
    final tx = transactionModel as MempoolTxItem;
    final s = S.of(context);
    final myAddr = coinModel?.address?.toString().toLowerCase() ?? '';
    final isOut = tx.from.toLowerCase() == myAddr;
    final counterparty = isOut ? tx.to : tx.from;
    final secondary = _secondaryStyle(context);

    return _card(
      context,
      isOut: isOut,
      children: [
        _spread([
          Text(
            isOut ? s.g_key_t_4 : s.g_key_t_5,
            style: AppTypography.headline.copyWith(
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
          AppBadge(
            label: s.g_ui_mempool,
            tone: AppBadgeTone.warning,
            icon: Icons.schedule_rounded,
          ),
        ]),
        SizedBox(height: AppSpacing.space2),
        _spread([
          Text(
            counterparty.length > 16
                ? '${counterparty.substring(0, 8)}...${counterparty.substring(counterparty.length - 8)}'
                : counterparty,
            style: secondary,
          ),
          Text(s.g_ui_pending_mempool, style: secondary),
        ]),
      ],
    );
  }
}
