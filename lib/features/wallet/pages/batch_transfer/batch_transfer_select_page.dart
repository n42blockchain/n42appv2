// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/batch_transfer/batch_transfer_page.dart';
import 'package:n42_wallet/features/wallet/provider/batch_transfer_provider.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';

/// Batch transfer token selection page.
class BatchTransferSelectPage extends ConsumerWidget {
  const BatchTransferSelectPage({super.key});

  static const _evmChains = {
    'ETH',
    'BNB',
    'MATIC',
    'ARB',
    'OP',
    'AVAX',
    'FTM',
    'CRO',
    'CELO',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // The provider mutates its list in place, so watch what is shown.
    ref.watch(
      wapBridgeProvider.select(
        (wallet) =>
            _supported(wallet.coinList)
                .map((coin) => '${coin.config.symbol}:${coin.balance}')
                .join(','),
      ),
    );
    final coins = _supported(ref.read(wapBridgeProvider).coinList).toList();
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_batch_title),
      body: coins.isEmpty
          ? _buildEmptyState(context)
          : ListView.builder(
              padding: EdgeInsets.all(AppSpacing.space8),
              itemCount: coins.length + 1,
              itemBuilder: (context, index) => index == 0
                  ? _buildHeader(context)
                  : _buildCoinItem(context, coins[index - 1]),
            ),
    );
  }

  static Iterable<CoinModel> _supported(List<CoinModel> coins) => coins.where(
    (coin) => _evmChains.contains(coin.config.symbol.toUpperCase()),
  );

  Widget _buildEmptyState(BuildContext context) {
    return AppEmptyState(
      icon: Icons.send_rounded,
      title: S.of(context).g_key_batch_no_supported,
      message: S.of(context).g_key_batch_evm_only,
    );
  }

  Widget _buildHeader(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_key_batch_select_token,
            style: AppTypography.headline.copyWith(color: c.textPrimary),
          ),
          SizedBox(height: AppSpacing.space2),
          Text(
            S.of(context).g_key_batch_send_multiple,
            style: AppTypography.footnote.copyWith(color: c.textSecondary),
          ),
        ],
      ),
    );
  }

  static int _decimals(CoinModel coin) =>
      coin.config.contains('decimals') ? coin.config.decimals : 18;

  Widget _buildCoinItem(BuildContext context, CoinModel coin) {
    final c = AppColorTokens.of(context);
    final symbol = coin.config.symbol;
    final name = coin.config.name.isEmpty ? symbol : coin.config.name;
    final footnote = AppTypography.footnote.copyWith(color: c.textSecondary);

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      child: AppCard(
        padding: EdgeInsets.all(AppSpacing.space8),
        onTap: () => _navigateToBatchTransfer(context, coin),
        child: Row(
          children: [
            ImageNetWork(
              imageUrl: coin.config.icon,
              width: AppSpacing.space16,
              height: AppSpacing.space16,
              placeholder: 'assets/img/list_default.png',
            ),
            SizedBox(width: AppSpacing.space6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: AppTypography.headline.copyWith(
                      color: c.textPrimary,
                    ),
                  ),
                  Text(symbol, style: footnote),
                ],
              ),
            ),
            SizedBox(width: AppSpacing.space4),
            Text(
              _formatBalance(coin.balance, _decimals(coin)),
              style: AppTypography.subheadline.copyWith(
                color: c.textPrimary,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            Icon(Icons.chevron_right, color: c.textTertiary),
          ],
        ),
      ),
    );
  }

  String _formatBalance(BigInt balance, int decimals) {
    try {
      final divisor = BigInt.from(10).pow(decimals);
      final intPart = balance ~/ divisor;
      final fracPart = balance.remainder(divisor);
      final fracLen = decimals > 4 ? 4 : decimals;
      final fracStr = fracPart
          .toString()
          .padLeft(decimals, '0')
          .substring(0, fracLen);
      return '$intPart.$fracStr';
    } catch (_) {
      return '0.0000';
    }
  }

  void _navigateToBatchTransfer(BuildContext context, CoinModel coin) {
    final chainSymbol = coin.config.symbol;
    final config = chainUrlMap[chainSymbol];
    final baseInfo = (config?['baseInfo'] as Map<String, dynamic>?) ?? {};
    final address = coin.address?.toString() ?? '';
    // Created once: the route builder runs again when the app theme or locale
    // changes, and a new provider there would drop the entered recipients.
    final provider = BatchTransferProvider();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BatchTransferPage(
          chainSymbol: chainSymbol,
          rpcUrl: baseInfo['service'] as String? ?? '',
          chainId: baseInfo['chainId'] as int? ?? 1,
          fromAddress: address,
          tokenSymbol: chainSymbol,
          decimals: _decimals(coin),
          balance: coin.balance,
          batchTransferProvider: provider,
        ),
      ),
    );
  }
}
