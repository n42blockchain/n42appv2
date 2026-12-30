import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:decimal/decimal.dart' as dec;
import 'package:flutter/material.dart';

String _swapFeeString(dynamic value, {String fallback = ''}) {
  if (value == null) return fallback;
  return value.toString();
}

/// 矿工费详情面板，显示链余额、Gas Price、Gas Limit 和预估总费用。
class SwapAstMinerFeeWidget extends StatelessWidget {
  final CoinModel? payCoinModel;
  final BigInt totalGasPrice;
  final BigInt gasPrice;
  final BigInt gas;

  const SwapAstMinerFeeWidget({
    super.key,
    required this.payCoinModel,
    required this.totalGasPrice,
    required this.gasPrice,
    required this.gas,
  });

  @override
  Widget build(BuildContext context) {
    if (payCoinModel == null) return const SizedBox.shrink();

    final configCoinType = payCoinModel!.config.coinType;
    final String title = configCoinType.isNotEmpty
        ? configCoinType
        : CoinType.N.name;
    final feeStrings = _buildFeeStrings(context, title);
    // Zero means the gas price has not been read yet, not a free transfer.
    final known = gasPrice > BigInt.zero;

    final rows = <Widget>[
      _buildFeeRow(
        context,
        label: S.of(context).g_key_29,
        value:
            '${payCoinModel!.balanceStringAll()} ${payCoinModel!.config.unit}',
      ),
      _buildFeeRow(
        context,
        label: S.of(context).g_key_t_15,
        value: known ? feeStrings.gasPriceStr : '—',
      ),
      if (feeStrings.gasLimitStr != null)
        _buildFeeRow(
          context,
          label: S.of(context).g_key_101,
          value: feeStrings.gasLimitStr!,
        ),
      _buildFeeRow(
        context,
        label: S.of(context).g_key_t_16,
        value: known ? feeStrings.totalGasPriceStr : '—',
        valueColor: feeStrings.totalGasPriceColor,
        emphasize: true,
        showWarningIcon: feeStrings.insufficient,
      ),
    ];

    return AppCard(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      child: Column(children: rows),
    );
  }

  _FeeStrings _buildFeeStrings(BuildContext context, String title) {
    final String blockchainType = _swapFeeString(
      payCoinModel!.config.blockchainType,
    );
    final int decimals = payCoinModel!.config.decimals == 0
        ? 18
        : payCoinModel!.config.decimals;
    Color totalGasPriceColor = AppColorTokens.of(context).textPrimary;
    bool insufficient = false;

    if (blockchainType == BlockchainType.Ethereum.name) {
      final String unit = payCoinModel!.config.unit.isEmpty
          ? title
          : payCoinModel!.config.unit;
      if (totalGasPrice > payCoinModel!.balance) {
        totalGasPriceColor = AppColorTokens.of(context).danger;
        insufficient = true;
      }
      return _FeeStrings(
        totalGasPriceStr:
            '${dec.Decimal.parse(toEther(totalGasPrice.toString(), decimals).toString())} $unit',
        gasPriceStr:
            '${dec.Decimal.parse(toGWei(gasPrice.toString()).toString())} Gwei',
        totalGasPriceColor: totalGasPriceColor,
        gasLimitStr: gas.toString(),
        insufficient: insufficient,
      );
    }

    if (blockchainType == BlockchainType.Tron.name) {
      if (toEther(totalGasPrice.toString(), decimals).toDouble() >
          payCoinModel!.balanceDoubleAll()) {
        totalGasPriceColor = AppColorTokens.of(context).danger;
        insufficient = true;
      }
      return _FeeStrings(
        totalGasPriceStr:
            '${dec.Decimal.parse(toEther(totalGasPrice.toString(), decimals).toString())} $title',
        gasPriceStr:
            '${dec.Decimal.parse(toEther(gasPrice.toString(), decimals).toString())} $title',
        totalGasPriceColor: totalGasPriceColor,
        gasLimitStr: gas.toString(),
        insufficient: insufficient,
      );
    }

    // Default chains
    return _FeeStrings(
      totalGasPriceStr: '${toEther(totalGasPrice.toString(), decimals)} $title',
      gasPriceStr: '${toEther(gasPrice.toString(), decimals)} $title',
      totalGasPriceColor: totalGasPriceColor,
    );
  }

  Widget _buildFeeRow(
    BuildContext context, {
    required String label,
    required String value,
    Color? valueColor,
    bool emphasize = false,
    bool showWarningIcon = false,
  }) {
    final tokens = AppColorTokens.of(context);
    final labelStyle = AppTypography.bodySm.copyWith(
      color: tokens.textSecondary,
    );
    final valueStyle = AppTypography.bodySm.copyWith(
      color: valueColor ?? tokens.textPrimary,
      fontWeight: emphasize ? FontWeight.w600 : FontWeight.normal,
    );
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(child: Text(label, style: labelStyle)),
          SizedBox(width: AppSpacing.space4),
          // 余额不足不只靠红色：补 error 图标（规范 §5 红线）。
          if (showWarningIcon) ...[
            Icon(
              Icons.error_outline,
              size: 14.0,
              color: valueColor ?? tokens.danger,
            ),
            SizedBox(width: AppSpacing.space2),
          ],
          Flexible(
            child: Text(value, style: valueStyle, textAlign: TextAlign.end),
          ),
        ],
      ),
    );
  }
}

class _FeeStrings {
  final String totalGasPriceStr;
  final String gasPriceStr;
  final Color totalGasPriceColor;
  final String? gasLimitStr;
  final bool insufficient;

  const _FeeStrings({
    required this.totalGasPriceStr,
    required this.gasPriceStr,
    required this.totalGasPriceColor,
    this.gasLimitStr,
    this.insufficient = false,
  });
}
