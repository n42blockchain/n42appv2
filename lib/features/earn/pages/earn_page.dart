// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/earn/provider/earn_provider.dart';
import 'package:n42_wallet/features/earn/pages/earn_page_logic.dart';
import 'package:n42_wallet/features/earn/pages/earn_page_widgets.dart';
import 'package:n42_wallet/features/earn/pages/earn_page_sections.dart';
import 'package:n42_wallet/features/earn/pages/earn_page_products.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/widgets/app_home_top_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;

/// Earn 页面
///
/// 展示所有收益相关功能：Stake, Bridge, Mining, Swap, Airdrop, Rewards 等。
/// 通过 [earnProvider] 获取三链实时 APY 和用户活跃质押仓位。
class EarnPage extends ConsumerStatefulWidget {
  const EarnPage({super.key});

  @override
  ConsumerState<EarnPage> createState() => _EarnPageState();
}

class _EarnPageState extends ConsumerState<EarnPage>
    with
        EarnPageLogicMixin,
        EarnPageWidgetsMixin,
        EarnPageSectionsMixin,
        EarnPageProductsMixin {
  @override
  void initState() {
    super.initState();
    // 初始化时加载多链质押仓位
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      loadStakedData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final earnState = ref.watch(earnProvider);
    // The page stays alive in the home tabs: follow wallet switches, so one
    // wallet's positions are never shown for another.
    ref.listen(
      wapBridgeProvider.select(
        (w) => EarnPageLogicMixin.stakingAccounts(w.coinList),
      ),
      (previous, next) => previous?.address == next.address
          ? updateStakedPrices()
          : loadStakedData(),
    );
    final gap = SizedBox(height: AppSpacing.space12);
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => Future.wait([
            loadStakedData(),
            ref.read(earnProvider.notifier).refreshApys(),
          ]),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              AppHomeTopBar(
                title: S.of(context).g_key_earn_title,
                onLeftImageClick: () => Scaffold.of(context).openDrawer(),
                onLeftImageUri: "assets/img/menu.png",
              ),
              SizedBox(height: AppSpacing.space6),
              buildEarningsCard(context, earnState, onRetry: loadStakedData),
              SizedBox(height: AppSpacing.space8),
              buildMainFeatures(context, earnState),
              gap,
              buildRecommendedProducts(context, earnState),
              gap,
              buildActiveProducts(context, earnState, onRetry: loadStakedData),
              gap,
              buildMoreFeatures(context),
              gap,
              buildQuickTools(context),
              SizedBox(height: AppSpacing.space16),
            ],
          ),
        ),
      ),
    );
  }
}
