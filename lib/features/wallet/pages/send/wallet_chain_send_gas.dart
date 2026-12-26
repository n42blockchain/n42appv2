import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/gas_estimate_model.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_form.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_utils.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/widgets/gas_selector_widget.dart';
import 'package:n42_wallet/features/wallet/widgets/info_row.dart';
import 'package:n42_wallet/features/wallet/widgets/non_evm_fee_selector.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// 矿工费展示区块（标准模式）。
///
/// The total leads; gas price and limit (EVM/Tron only) sit under Advanced.
class StandardMinerFeeWidget extends StatelessWidget {
  const StandardMinerFeeWidget({
    super.key,
    required this.coinModel,
    required this.chainModel,
    required this.gasPrice,
    required this.gas,
    required this.totalGasPrice,
  });

  final CoinModel coinModel;
  final CoinModel? chainModel;
  final BigInt gasPrice;
  final BigInt gas;
  final BigInt totalGasPrice;

  @override
  Widget build(BuildContext context) {
    final blockchainType = coinModel.config.blockchainType;
    final coinType = coinModel.config.coinType;
    final isContract = coinModel.config.isContract;
    final isEthereum = blockchainType == BlockchainType.Ethereum.name;
    final isTron = blockchainType == BlockchainType.Tron.name;
    final payer = feeCoinOf(coinModel, chainModel);
    final decimals = payer?.config.decimals ?? 18;

    final exceeds =
        isContract &&
        (isEthereum || isTron) &&
        totalGasPrice > (chainModel?.balance ?? BigInt.zero);
    final unit = isEthereum ? payer?.config.unit.toUpperCase() : coinType;
    final known = payer != null && totalGasPrice > BigInt.zero;
    final feeText = known
        ? '${Decimal.parse(toEther(totalGasPrice.toString(), decimals).toString())} $unit'
        : '—';
    final gasPriceText = gasPrice == BigInt.zero
        ? '—'
        : isEthereum
        ? '${Decimal.parse(toGWei(gasPrice.toString()).toString())} Gwei'
        : '${toEther(gasPrice.toString(), decimals)} $coinType';

    return SendCostCard(
      coinModel: coinModel,
      chainModel: chainModel,
      feeExceedsBalance: exceeds,
      fee: NonEvmFeeCompact(
        feeText: feeText,
        fiatText: sendFeeFiat(coinModel, chainModel, totalGasPrice),
        hasError: exceeds,
      ),
      advanced: [
        InfoRow(label: S.of(context).g_key_t_17, value: gasPriceText),
        if (isEthereum || isTron)
          InfoRow(
            label: S.of(context).g_key_101,
            value: gas == BigInt.zero ? '—' : '$gas',
          ),
      ],
    );
  }
}

/// 高级矿工费展示区块（带 Gas 选择器，仅 EVM 链有高级估算时使用）。
class AdvancedMinerFeeWidget extends StatelessWidget {
  const AdvancedMinerFeeWidget({
    super.key,
    required this.coinModel,
    required this.chainModel,
    required this.gasEstimate,
    required this.totalGasPrice,
    required this.onGasSettingsTap,
    this.l1DataFee,
  });

  final CoinModel coinModel;
  final CoinModel? chainModel;
  final GasEstimateModel gasEstimate;
  final BigInt totalGasPrice;
  final VoidCallback onGasSettingsTap;

  /// Rollup L1 data fee shown on top of the gas-market fee.
  final BigInt? l1DataFee;

  @override
  Widget build(BuildContext context) {
    final exceeds =
        coinModel.config.isContract &&
        totalGasPrice > (chainModel?.balance ?? BigInt.zero);
    return SendCostCard(
      coinModel: coinModel,
      chainModel: chainModel,
      feeExceedsBalance: exceeds,
      fee: GasSelectorCompact(
        gasEstimate: gasEstimate,
        onTap: onGasSettingsTap,
        extraFee: l1DataFee,
        fiatText: sendFeeFiat(
          coinModel,
          chainModel,
          gasEstimate.currentTotalFee + (l1DataFee ?? BigInt.zero),
        ),
        hasError: exceeds,
      ),
    );
  }
}
