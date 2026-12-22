// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/earn/provider/earn_provider.dart';
import 'package:n42_wallet/features/staking/models/staking_models.dart';
import 'package:n42_wallet/features/wallet/pages/ast_swap/swap_ast_home.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/earn/pages/earn_page.dart';
import 'package:n42_wallet/features/loyalty/loyalty_wallet_address.dart';

/// 业务逻辑 mixin：状态加载、导航、工具方法
mixin EarnPageLogicMixin on ConsumerState<EarnPage> {
  static final _trailingZeros = RegExp(r'0+$');
  static final _trailingDot = RegExp(r'\.$');

  void loadStakedData() {
    final wap = ref.read(wapBridgeProvider);
    String? ethAddr, solAddr, atomAddr;
    double ethPrice = 0.0, solPrice = 0.0, atomPrice = 0.0;
    for (final cm in wap.coinList) {
      final coinType = cm.coin['coinType'] as String? ?? '';
      final addr = cm.address?.toString() ?? '';
      if (addr.isEmpty) continue;
      if (coinType == 'ETH' && ethAddr == null) {
        ethAddr = addr;
        ethPrice = cm.coinPrice;
      }
      if (coinType == 'SOL' && solAddr == null) {
        solAddr = addr;
        solPrice = cm.coinPrice;
      }
      if (coinType == 'ATOM' && atomAddr == null) {
        atomAddr = addr;
        atomPrice = cm.coinPrice;
      }
    }
    ref
        .read(earnProvider.notifier)
        .updateCoinPrices(
          ethPrice: ethPrice,
          solPrice: solPrice,
          atomPrice: atomPrice,
        );
    ref
        .read(earnProvider.notifier)
        .loadPositions(
          ethAddress: ethAddr,
          solAddress: solAddr,
          atomAddress: atomAddr,
        );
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

  Color chainColor(StakingChainType chainType) {
    switch (chainType) {
      case StakingChainType.ethereum:
        return const Color(0xFF627EEA);
      case StakingChainType.solana:
        return const Color(0xFF9945FF);
      case StakingChainType.cosmos:
        return const Color(0xFF232A52);
      case StakingChainType.polkadot:
        return const Color(0xFFE6007A);
    }
  }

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

  /// 根据链类型返回实时 APY（apyLoading 时降级到默认值）
  double liveApy(EarnState earnState, StakingChainType chainType) {
    switch (chainType) {
      case StakingChainType.ethereum:
        return earnState.ethApy;
      case StakingChainType.solana:
        return earnState.solApy;
      case StakingChainType.cosmos:
        return earnState.atomApy;
      case StakingChainType.polkadot:
        return 0.0;
    }
  }
}
