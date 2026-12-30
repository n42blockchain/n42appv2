// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/bridge/pages/bridge_home_page.dart';
import 'package:n42_wallet/features/airdrop/pages/airdrop_home_page.dart';
import 'package:n42_wallet/features/earn/provider/earn_provider.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/features/loyalty/pages/loyalty_home_page.dart';
import 'package:n42_wallet/features/staking/pages/staking_home_page.dart';
import 'package:n42_wallet/features/staking/pages/staking_ui_helpers.dart';
import 'package:n42_wallet/features/hardware_wallet/pages/hardware_wallet_page.dart';
import 'package:n42_wallet/features/wallet/pages/gas/gas_tracker_page.dart';
import 'package:n42_wallet/features/wallet/pages/batch_transfer/batch_transfer_select_page.dart';
import 'package:n42_wallet/features/wallet/pages/perps/perps_page.dart';
import 'package:n42_wallet/features/earn/pages/earn_page.dart';
import 'package:n42_wallet/features/earn/pages/earn_page_logic.dart';
import 'package:n42_wallet/features/earn/pages/earn_page_widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;

/// 页面区域 mixin：主要功能区、快捷工具
mixin EarnPageSectionsMixin
    on ConsumerState<EarnPage>, EarnPageLogicMixin, EarnPageWidgetsMixin {
  /// Mining 是 HomePage 的常驻 tab（index 1，Android/iOS 一致），它依赖
  /// HomePage 的 Scaffold 提供底部导航条与 drawer。旧实现用 Navigator.push
  /// 把它当独立全屏页面推出，导致底部导航消失、左上角菜单 openDrawer() 失效。
  /// 正确做法是切回 HomePage 的 Mining tab，让页面回到主导航容器内。
  static const int miningTabIndex = 1;

  void _openMiningTab() {
    ref.read(homeTabIndexProvider.notifier).state = miningTabIndex;
  }

  void _open(BuildContext context, Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  Widget buildMainFeatures(BuildContext context, EarnState earnState) {
    final s = S.of(context);
    return Padding(
      padding: AppSpacing.pageHorizontal,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildFeatureCard(
            context,
            title: s.g_key_stake_stake,
            icon: Icons.savings_outlined,
            primary: true,
            onTap: () => _open(context, const StakingHomePage()),
          ),
          buildFeatureCard(
            context,
            title: s.g_key_earn_mining,
            icon: Icons.developer_board_rounded,
            onTap: _openMiningTab,
          ),
          // iOS 商店审核对 DEX/交易所类功能审查严格(Guideline 3.1.5),
          // 该入口(Buy N42)在 iOS 上隐藏,仅 Android 保留。
          if (AppConfig.swapFeatureEnabled)
            buildFeatureCard(
              context,
              title: s.g_key_earn_swap,
              icon: Icons.currency_exchange_rounded,
              onTap: () => navigateToSwap(context),
            ),
          buildFeatureCard(
            context,
            title: s.g_key_bridge_title,
            icon: Icons.swap_horiz_rounded,
            onTap: () => _open(context, const BridgeHomePage()),
          ),
        ],
      ),
    );
  }

  Widget buildMoreFeatures(BuildContext context) {
    final s = S.of(context);
    final note = AppTypography.footnote.copyWith(
      color: AppColorTokens.of(context).textSecondary,
    );
    return Padding(
      padding: AppSpacing.pageHorizontal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          stakingSectionHeader(context, s.g_key_earn_more),
          StakingGroup(
            children: [
              StakingRow(
                icon: Icons.card_giftcard_rounded,
                title: s.g_key_airdrop_title,
                subtitle: Text(s.g_key_earn_claim_free, style: note),
                onTap: () => _open(
                  context,
                  AirdropHomePage(walletAddress: walletAddress),
                ),
              ),
              StakingRow(
                icon: Icons.workspace_premium_outlined,
                title: s.g_key_loyalty_title,
                subtitle: Text(s.g_key_earn_daily_bonus, style: note),
                onTap: () => _open(
                  context,
                  LoyaltyHomePage(walletAddress: walletAddress),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildQuickTools(BuildContext context) {
    final s = S.of(context);
    return Padding(
      padding: AppSpacing.pageHorizontal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          stakingSectionHeader(context, s.g_key_earn_quick_tools),
          AppCard(
            padding: EdgeInsets.all(AppSpacing.space4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildToolItem(
                  context,
                  icon: Icons.security_rounded,
                  label: s.g_key_earn_ledger,
                  onTap: () => _open(context, const HardwareWalletPage()),
                ),
                buildToolItem(
                  context,
                  icon: Icons.local_gas_station_outlined,
                  label: s.g_key_earn_gas,
                  onTap: () => _open(context, const GasTrackerPage()),
                ),
                buildToolItem(
                  context,
                  icon: Icons.send_outlined,
                  label: s.g_key_earn_batch,
                  onTap: () => _open(context, const BatchTransferSelectPage()),
                ),
                buildToolItem(
                  context,
                  icon: Icons.local_fire_department_outlined,
                  label: s.g_key_earn_burn,
                  onTap: () => showBurnNftTip(context),
                ),
                buildToolItem(
                  context,
                  icon: Icons.candlestick_chart_outlined,
                  label: s.g_key_earn_perps,
                  onTap: () =>
                      _open(context, PerpsPage(walletAddress: walletAddress)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
