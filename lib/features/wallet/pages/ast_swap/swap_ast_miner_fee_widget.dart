import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:decimal/decimal.dart' as dec;
import 'package:flutter/material.dart';

String _swapFeeString(dynamic value, {String fallback = ''}) {
  if (value == null) return fallback;
  return value.toString();
}

int _swapFeeInt(dynamic value, {int fallback = 0}) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value?.toString() ?? '') ?? fallback;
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

    final tokens = AppColorTokens.of(context);
    final rows = <Widget>[
      _buildFeeRow(
        context,
        label: S.of(context).g_key_29,
        value:
            '${payCoinModel!.balanceStringAll()} ${payCoinModel!.coin['unit'] ?? ""}',
        valueColor: AppThemeUtils.getColorByKey(
          context,
          AppThemeKeys.mainButtonBgColor.name,
        ),
      ),
      _buildFeeRow(
        context,
        label: S.of(context).g_key_t_15,
        value: feeStrings.gasPriceStr,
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
        value: feeStrings.totalGasPriceStr,
        valueColor: feeStrings.totalGasPriceColor,
        emphasize: true,
        showWarningIcon: feeStrings.insufficient,
      ),
    ];

    // Insert hairline dividers between rows for even, predictable rhythm.
    final withDividers = <Widget>[];
    for (var i = 0; i < rows.length; i++) {
      if (i > 0) {
        withDividers.add(Divider(color: tokens.border, height: 1));
      }
      withDividers.add(rows[i]);
    }

    return Container(
      width: double.infinity,
      margin: AppSpacing.pageHorizontal,
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      decoration: BoxDecoration(
        borderRadius: AppRadius.brMd,
        color: tokens.bgSurface,
      ),
      child: Column(children: withDividers),
    );
  }

  _FeeStrings _buildFeeStrings(BuildContext context, String title) {
    final String blockchainType = _swapFeeString(
      payCoinModel!.config.blockchainType,
    );
    final int decimals = _swapFeeInt(
      payCoinModel!.coin['decimals'],
      fallback: 18,
    );
    Color totalGasPriceColor = AppColorTokens.of(context).textPrimary;
    bool insufficient = false;

    if (blockchainType == BlockchainType.Ethereum.name) {
      final String unit = _swapFeeString(
        payCoinModel!.coin['unit'],
        fallback: title,
      );
      if (totalGasPrice > payCoinModel!.balance) {
        totalGasPriceColor = AppColorTokens.of(context).danger;
        insufficient = true;
      }
      return _FeeStrings(
        totalGasPriceStr:
            '${dec.Decimal.parse(toEther(totalGasPrice.toString(), decimals).toString())}$unit',
        gasPriceStr:
            '${dec.Decimal.parse(toGWei(gasPrice.toString()).toString())}Gwei',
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
    final labelStyle = (emphasize ? AppTypography.body : AppTypography.bodySm)
        .copyWith(
          color: emphasize ? tokens.textPrimary : tokens.textSubtitle,
          fontWeight: emphasize ? FontWeight.w600 : FontWeight.normal,
        );
    final valueStyle = (emphasize ? AppTypography.body : AppTypography.bodySm)
        .copyWith(
          color: valueColor ?? tokens.textPrimary,
          fontWeight: emphasize ? FontWeight.w600 : FontWeight.normal,
        );
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: labelStyle),
          const Spacer(),
          // 余额不足不只靠红色：补 error 图标（规范 §5 红线）。
          if (showWarningIcon) ...[
            Icon(
              Icons.error_outline,
              size: ScreenUtil().setWidth(28),
              color: valueColor ?? tokens.danger,
            ),
            SizedBox(width: AppSpacing.space2),
          ],
          Flexible(
            child: Text(
              value,
              style: valueStyle,
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
            ),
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
