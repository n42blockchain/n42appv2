// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:n42_wallet/core/api_hub/datasources/debank_datasource.dart';
import 'package:n42_wallet/features/wallet/pages/portfolio/defi_positions_section.dart';
import 'package:n42_wallet/features/wallet/pages/portfolio/portfolio_holdings.dart';
import 'package:n42_wallet/features/wallet/pages/portfolio/portfolio_models.dart';
import 'package:n42_wallet/features/wallet/pages/portfolio/portfolio_movers.dart';
import 'package:n42_wallet/features/wallet/pages/portfolio/portfolio_record_utils.dart';
import 'package:n42_wallet/features/wallet/pages/portfolio/portfolio_widgets.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

// ─── Entry point ─────────────────────────────────────────────────────────────

class PortfolioPage extends ConsumerWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final PortfolioSnapshot(:records, :evmAddress) = ref.watch(
      wapBridgeProvider.select(portfolioSnapshotOf),
    );
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_portfolio_title),
      body: SafeArea(
        child: records.isEmpty
            ? AppEmptyState(
                icon: Icons.donut_large_outlined,
                title: S.of(context).g_portfolio_no_assets,
              )
            : _buildContent(context, records, evmAddress),
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    List<CoinRecord> records,
    String? evmAddress,
  ) {
    final s = S.of(context);
    final priced = records.where((r) => r.value > 0).toList();
    final total = priced.fold(0.0, (sum, r) => sum + r.value);
    final gain = priced.fold(
      0.0,
      (sum, r) => sum + calcPnl(r.value, r.percentage),
    );
    final previous = total - gain;

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.space8,
            AppSpacing.space8,
            AppSpacing.space8,
            0,
          ),
          sliver: SliverList.list(
            children: [
              PortfolioSummary(
                totalValue: total,
                change: priced.isEmpty ? null : gain,
                changePercent: previous > 0 ? gain / previous * 100 : 0,
                unpriced: records.length - priced.length,
              ),
              if (priced.isNotEmpty) ...[
                _sectionTitle(context, s.g_portfolio_allocation),
                AppCard(
                  child: PortfolioAllocation(
                    records: priced,
                    totalValue: total,
                  ),
                ),
                _sectionTitle(context, s.g_portfolio_movers),
                AppCard(child: _movers(context, priced)),
              ],
            ],
          ),
        ),
        // 无 DeBank API key 时整块隐藏。
        if (DeBankDatasource.hasApiKey && evmAddress != null)
          SliverPadding(
            padding: EdgeInsets.only(top: AppSpacing.space12),
            sliver: SliverToBoxAdapter(
              child: DeFiPositionsSection(walletAddress: evmAddress),
            ),
          ),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
          sliver: SliverToBoxAdapter(
            child: _sectionTitle(context, s.g_portfolio_all_holdings),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.space8,
            0,
            AppSpacing.space8,
            AppSpacing.space16,
          ),
          sliver: SliverList.separated(
            itemCount: records.length,
            separatorBuilder: (_, _) => SizedBox(height: AppSpacing.space4),
            itemBuilder: (_, i) =>
                HoldingRow(record: records[i], totalValue: total),
          ),
        ),
      ],
    );
  }

  Widget _sectionTitle(BuildContext context, String title) => Padding(
    padding: EdgeInsets.only(
      top: AppSpacing.space12,
      bottom: AppSpacing.space6,
    ),
    child: Text(
      title,
      style: AppTypography.headline.copyWith(
        color: AppColorTokens.of(context).textPrimary,
      ),
    ),
  );

  Widget _movers(BuildContext context, List<CoinRecord> records) {
    // Largest gain first.
    final sorted = List<CoinRecord>.of(records)
      ..sort(
        (a, b) => calcPnl(
          b.value,
          b.percentage,
        ).compareTo(calcPnl(a.value, a.percentage)),
      );
    final gainers = sorted.where((r) => r.percentage >= 0).take(3).toList();
    // The three largest losses, smallest of them first.
    final losers = sorted.reversed
        .where((r) => r.percentage < 0)
        .take(3)
        .toList()
        .reversed
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (gainers.isNotEmpty)
          MoverRow(label: S.of(context).g_portfolio_gainers, records: gainers),
        if (gainers.isNotEmpty && losers.isNotEmpty)
          SizedBox(height: AppSpacing.space8),
        if (losers.isNotEmpty)
          MoverRow(label: S.of(context).g_portfolio_losers, records: losers),
      ],
    );
  }
}
