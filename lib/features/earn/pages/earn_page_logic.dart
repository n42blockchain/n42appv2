// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/earn/provider/earn_provider.dart';
import 'package:n42_wallet/features/staking/models/staking_models.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/ast_swap/swap_ast_home.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/earn/pages/earn_page.dart';
import 'package:n42_wallet/features/loyalty/loyalty_wallet_address.dart';

/// 业务逻辑 mixin：状态加载、导航、工具方法
mixin EarnPageLogicMixin on ConsumerState<EarnPage> {
  static final _trailingZeros = RegExp(r'0+$');
  static final _trailingDot = RegExp(r'\.$');

  /// First address and price per staking chain, in ETH / SOL / ATOM order.
  /// Records compare by value, so `select` on it only fires on real changes.
  static ({(String?, String?, String?) address, (double, double, double) price})
  stakingAccounts(List<CoinModel> coins) {
    CoinModel? find(String coinType) => coins
        .where(
          (cm) =>
              cm.config.coinType == coinType &&
              (cm.address?.toString() ?? '').isNotEmpty,
        )
        .firstOrNull;
    final eth = find('ETH'), sol = find('SOL'), atom = find('ATOM');
    return (
      address: (
        eth?.address?.toString(),
        sol?.address?.toString(),
        atom?.address?.toString(),
      ),
      price: (eth?.coinPrice ?? 0, sol?.coinPrice ?? 0, atom?.coinPrice ?? 0),
    );
  }

  void updateStakedPrices() {
    final (eth, sol, atom) = stakingAccounts(
      ref.read(wapBridgeProvider).coinList,
    ).price;
    ref
        .read(earnProvider.notifier)
        .updateCoinPrices(ethPrice: eth, solPrice: sol, atomPrice: atom);
  }

  Future<void> loadStakedData() {
    updateStakedPrices();
    final (eth, sol, atom) = stakingAccounts(
      ref.read(wapBridgeProvider).coinList,
    ).address;
    return ref
        .read(earnProvider.notifier)
        .loadPositions(ethAddress: eth, solAddress: sol, atomAddress: atom);
  }

  String get walletAddress {
    final wap = ref.read(wapBridgeProvider);
    return selectLoyaltyWalletAddress(wap.coinList);
  }

  /// Swap 导航：底部弹出选择"买 N"
  void navigateToSwap(BuildContext context) {
    final s = S.of(context);
    showAppSheet(
      context,
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.all(AppSpacing.space8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              s.g_key_earn_select_swap,
              style: AppTypography.headline.copyWith(
                color: AppColorTokens.of(sheetContext).textPrimary,
              ),
            ),
            SizedBox(height: AppSpacing.space4),
            _swapOptionTile(
              sheetContext,
              icon: Icons.currency_exchange,
              title: s.g_key_earn_buy_n,
              subtitle: s.g_key_earn_buy_n_desc,
              onTap: () {
                Navigator.pop(sheetContext);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SwapAstHome()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _swapOptionTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final c = AppColorTokens.of(context);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: AppSpacing.space12,
        height: AppSpacing.space12,
        decoration: BoxDecoration(
          color: c.brandSubtle,
          borderRadius: AppRadius.brMd,
        ),
        child: Icon(icon, color: c.brandOnTint, size: AppSpacing.space6),
      ),
      title: Text(
        title,
        style: AppTypography.body.copyWith(
          fontWeight: FontWeight.w600,
          color: c.textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: AppTypography.caption.copyWith(color: c.textSecondary),
      ),
      trailing: Icon(Icons.chevron_right, color: c.textSecondary),
      onTap: onTap,
    );
  }

  void showBurnNftTip(BuildContext context) {
    final s = S.of(context);
    showDialog(
      context: context,
      builder: (ctx) => AppDialog(
        title: s.g_key_nft_burn_title,
        titleIcon: Icons.local_fire_department_rounded,
        content: SingleChildScrollView(
          child: Text(
            '${s.g_key_burn_nft_tip}\n\n'
            '${s.g_key_burn_nft_steps}\n'
            '${s.g_key_burn_nft_step1}\n'
            '${s.g_key_burn_nft_step2}\n'
            '${s.g_key_burn_nft_step3}\n'
            '${s.g_key_burn_nft_step4}',
            style: AppTypography.body.copyWith(
              color: AppColorTokens.of(ctx).textSecondary,
            ),
          ),
        ),
        confirmText: s.g_key_burn_got_it,
        onConfirm: () => Navigator.pop(ctx),
      ),
    );
  }

  // ─── 工具方法 ────────────────────────────────────────────────────────────────

  /// 将最小单位 BigInt 按链精度换算，格式化为可读字符串（最多 6 位有效小数）
  String formatBigIntForChain(
    BigInt raw,
    StakingChainType chainType,
    String symbol,
  ) {
    if (raw == BigInt.zero) return '0 $symbol';
    final amount = EarnState.tokenAmount(raw, chainType);
    final formatted = amount
        .toStringAsFixed(6)
        .replaceAll(_trailingZeros, '')
        .replaceAll(_trailingDot, '');
    return '$formatted $symbol';
  }
}
