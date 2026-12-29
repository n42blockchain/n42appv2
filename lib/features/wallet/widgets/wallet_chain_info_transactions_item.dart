import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/security/address_label_service.dart';
import 'package:n42_wallet/features/wallet/api/chain_data_enhanced_api.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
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

  String get _amountLabel =>
      '${toEther(transactionModel.price.toString(), transactionModel.coin['decimals'] ?? 0)} '
      '${transactionModel.coin['unit'].toString().toUpperCase()}';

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

  String _errorIcon() {
    return _isBtcType ? "assets/img/remind.png" : "assets/img/error.png";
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

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space8),
      child: AppCard(
        padding: EdgeInsets.symmetric(
          vertical: AppSpacing.space8,
          horizontal: AppSpacing.space8,
        ),
        onTap: () => _onItemTap(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 时间 + 箭头
            _buildTimeRow(context),
            Divider(
              height: 10.0,
              color: AppColorTokens.of(context).brandSubtle,
            ),
            // 方向图标 + 地址
            _buildDirectionRow(context, isOut),
            SizedBox(height: AppSpacing.space4),
            // 消息（仅非 BTC 类型）
            if (!_isBtcType && (transactionModel.message ?? "") != "") ...[
              Text(
                '${transactionModel.message}',
                style: AppTypography.bodySm.copyWith(
                  color: AppColorTokens.of(context).textSubtitle,
                ),
                textAlign: TextAlign.left,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
              SizedBox(height: AppSpacing.space4),
            ],
            // 金额 + 状态
            _buildAmountRow(context),
            // 错误状态
            _buildErrorSection(context),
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

  /// [color] as text on a [tint] layered over the card surface.
  Color _readableOnTint(BuildContext context, Color color, Color tint) =>
      _readable(
        context,
        color,
        Color.alphaBlend(tint, AppColorTokens.of(context).bgSurface),
      );

  Widget _buildTimeRow(BuildContext context) {
    return Row(
      children: [
        Text(
          transactionModel.getTxTimeStr(),
          style: AppTypography.bodySm.copyWith(
            color: AppColorTokens.of(context).textSubtitle,
          ),
        ),
        const Spacer(),
        Icon(
          Icons.arrow_forward_ios_sharp,
          size: 20,
          color: AppColorTokens.of(context).textPrimary,
        ),
      ],
    );
  }

  Widget _buildDirectionRow(BuildContext context, bool isOut) {
    return Row(
      children: [
        Container(
          width: 40.0,
          height: 40.0,
          decoration: BoxDecoration(
            color: AppColorTokens.of(context).info.withAlpha(24),
            borderRadius: AppRadius.brPill,
          ),
          margin: EdgeInsets.only(right: AppSpacing.space4),
          child: Icon(
            isOut ? Icons.arrow_upward : Icons.arrow_downward,
            color: AppColorTokens.of(context).info,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isOut ? S.of(context).g_key_t_4 : S.of(context).g_key_t_5,
                // Raw system green is about 2.2:1 on the card.
                style: AppTypography.bodyStrong.copyWith(
                  color: _readable(
                    context,
                    AppColorTokens.resolve(
                      context,
                      isOut
                          ? AppThemeKeys.errorTextColor.name
                          : AppThemeKeys.rightTextColor.name,
                    ),
                    AppColorTokens.of(context).bgSurface,
                  ),
                ),
              ),
              EnsAddressText(
                address: _counterpartyAddress(isOut),
                coinType: _coinTypeForEns,
                style: AppTypography.bodySm.copyWith(
                  color: AppColorTokens.of(context).textItem,
                ),
              ),
              _buildAddressLabel(context, _counterpartyAddress(isOut)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAmountRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            _amountLabel,
            style: AppTypography.bodySm.copyWith(
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
        ),
        AppBadge(label: _statusText, tone: _statusTone),
      ],
    );
  }

  Widget _buildErrorSection(BuildContext context) {
    return Visibility(
      visible: transactionModel.state == 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(height: 10.0, indent: 0, endIndent: 0),
          Container(
            padding: EdgeInsets.all(AppSpacing.space4),
            alignment: Alignment.centerLeft,
            decoration: BoxDecoration(
              borderRadius: AppRadius.brMd,
              color: AppColorTokens.of(context).dangerBg,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  _errorIcon(),
                  width: AppSpacing.space8,
                  height: AppSpacing.space8,
                ),
                SizedBox(width: AppSpacing.space2),
                Expanded(
                  child: Text(
                    transactionModel.errorMessage,
                    style: AppTypography.caption.copyWith(
                      color: _readableOnTint(
                        context,
                        AppColorTokens.of(context).danger,
                        AppColorTokens.of(context).dangerBg,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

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
          coinType: transactionModel.coin['coinType'],
          time: transactionModel.getTxTimeStr(),
          isTest: coinModel?.isTest,
          status: _isBtcType ? null : _statusText,
          statusHint: _isUnconfirmed
              ? S.current.g_tx_status_unconfirmed_hint
              : null,
          // Only the sending BTC account may replace its own transaction.
          btcReplaceAccount:
              !readOnly &&
                  coinModel != null &&
                  transactionModel.coin['coinType'] == 'BTC'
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

  Widget _buildAddressLabel(BuildContext context, String address) {
    final label = AddressLabelService.getLabel(address);
    if (label == null) return const SizedBox.shrink();

    final tone = switch (label.riskLevel) {
      'danger' => AppBadgeTone.danger,
      'caution' => AppBadgeTone.warning,
      _ => AppBadgeTone.success,
    };

    return Padding(
      padding: EdgeInsets.only(top: AppSpacing.space2),
      child: AppBadge(label: label.name, tone: tone),
    );
  }

  Widget _buildMempoolTxCard(BuildContext context) {
    final tx = transactionModel as MempoolTxItem;

    final warn = AppColorTokens.of(context).warning;
    final myAddr = coinModel?.address?.toString().toLowerCase() ?? '';
    final isOut = tx.from.toLowerCase() == myAddr;
    final counterparty = isOut ? tx.to : tx.from;

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space8),
      child: AppCard(
        padding: EdgeInsets.symmetric(
          vertical: AppSpacing.space8,
          horizontal: AppSpacing.space8,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Mempool badge instead of time
            Row(
              children: [
                AppBadge(
                  label: S.of(context).g_ui_mempool,
                  tone: AppBadgeTone.warning,
                ),
                const Spacer(),
                Text(
                  S.of(context).g_ui_pending_mempool,
                  style: AppTypography.captionSm.copyWith(
                    color: _readable(
                      context,
                      warn,
                      AppColorTokens.of(context).bgSurface,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 10.0),
            // Direction + address
            Row(
              children: [
                Container(
                  width: 40.0,
                  height: 40.0,
                  decoration: BoxDecoration(
                    color: AppColorTokens.resolve(
                      context,
                      AppThemeKeys.mainButtonBgColor3.name,
                    ),
                    borderRadius: BorderRadius.circular(40.0),
                  ),
                  margin: EdgeInsets.only(right: AppSpacing.space4),
                  child: Icon(
                    isOut ? Icons.arrow_upward : Icons.arrow_downward,
                    color: AppColorTokens.of(context).textItem,
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isOut
                            ? S.of(context).g_key_t_4
                            : S.of(context).g_key_t_5,
                        style: AppTypography.bodyStrong.copyWith(
                          color: _readable(
                            context,
                            AppColorTokens.resolve(
                              context,
                              isOut
                                  ? AppThemeKeys.errorTextColor.name
                                  : AppThemeKeys.rightTextColor.name,
                            ),
                            AppColorTokens.of(context).bgSurface,
                          ),
                        ),
                      ),
                      Text(
                        counterparty.length > 16
                            ? '${counterparty.substring(0, 8)}...${counterparty.substring(counterparty.length - 8)}'
                            : counterparty,
                        style: AppTypography.bodySm.copyWith(
                          color: AppColorTokens.of(context).textItem,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
