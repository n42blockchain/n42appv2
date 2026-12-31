import 'package:n42_wallet/generated/l10n.dart';
// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/features/wallet/pages/lending/aave_action_page.dart';
import 'package:n42_wallet/features/wallet/pages/lending/aave_service.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

/// Lending page — in-wallet Aave V3 supply and borrow interface.
///
/// Replaces the need to navigate to DApp browser for basic lending operations.
/// Shows available markets with APY rates and provides supply/borrow actions.
class LendingPage extends StatefulWidget {
  final int chainId;
  final String walletAddress;

  /// Test seam; production uses [AaveService.getReserves].
  final Future<List<AaveReserve>> Function(int chainId, {bool throwOnError})
  reservesLoader;

  const LendingPage({
    super.key,
    required this.chainId,
    required this.walletAddress,
    this.reservesLoader = AaveService.getReserves,
  });

  @override
  State<LendingPage> createState() => _LendingPageState();
}

class _LendingPageState extends State<LendingPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<AaveReserve> _reserves = [];
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadReserves();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadReserves() async {
    // A refresh keeps the current rows on screen until the new ones arrive.
    if (_reserves.isEmpty) setState(() => _loading = true);
    var reserves = _reserves;
    var failed = false;
    try {
      reserves = await widget.reservesLoader(
        widget.chainId,
        throwOnError: AaveService.isAvailable(widget.chainId),
      );
    } catch (_) {
      failed = true;
    }
    if (!mounted) return;
    setState(() {
      _reserves = reserves;
      _failed = failed;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          S.of(context).g_ui_aave_lending,
          style: AppTypography.title.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColorTokens.of(context).textPrimary,
          ),
        ),
        backgroundColor: AppColorTokens.of(context).bgBase,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColorTokens.of(context).brand,
          dividerColor: Colors.transparent,
          labelColor: AppColorTokens.of(context).textPrimary,
          unselectedLabelColor: AppColorTokens.of(context).textSubtitle,
          tabs: [
            Tab(text: S.of(context).g_ui3_supply),
            Tab(text: S.of(context).g_ui3_borrow),
          ],
        ),
      ),
      backgroundColor: AppColorTokens.of(context).bgBase,
      body: _loading
          ? _buildSkeleton()
          : TabBarView(
              controller: _tabController,
              children: [
                _buildMarketList(isSupply: true),
                _buildMarketList(isSupply: false),
              ],
            ),
    );
  }

  Widget _buildMarketList({required bool isSupply}) {
    if (_reserves.isEmpty && _failed) {
      return AppEmptyState(
        icon: Icons.cloud_off_outlined,
        title: S.of(context).g_key_5,
        message: S.of(context).g_iap_check_network,
        action: AppButton(
          label: S.of(context).g_key_retry,
          expand: false,
          onPressed: _loadReserves,
        ),
      );
    }

    if (_reserves.isEmpty) {
      return AppEmptyState(
        icon: Icons.info_outline,
        title: AaveService.isAvailable(widget.chainId)
            ? S.of(context).g_ui3_no_markets
            : S.of(context).g_ui3_aave_unavailable,
      );
    }

    return RefreshIndicator(
      onRefresh: _loadReserves,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
        itemCount: _reserves.length,
        itemBuilder: (context, index) {
          final reserve = _reserves[index];
          return _buildReserveCard(reserve, isSupply: isSupply);
        },
      ),
    );
  }

  Widget _buildReserveCard(AaveReserve reserve, {required bool isSupply}) {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    final note = AppTypography.footnote.copyWith(color: c.textSecondary);
    final apy = isSupply ? reserve.supplyApy : reserve.borrowApy;
    return InkWell(
      onTap: () async {
        final submitted = await Navigator.push<bool>(
          context,
          MaterialPageRoute(
            builder: (_) => AaveActionPage(
              reserve: reserve,
              chainId: widget.chainId,
              walletAddress: widget.walletAddress,
              isSupply: isSupply,
            ),
          ),
        );
        if (submitted == true) _loadReserves();
      },
      child: _row(
        leading: Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: c.brandSubtle,
            shape: BoxShape.circle,
          ),
          child: Text(
            reserve.symbol.characters.first,
            style: AppTypography.headline.copyWith(color: c.brandOnTint),
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              reserve.symbol,
              style: AppTypography.headline.copyWith(color: c.textPrimary),
            ),
            Text(reserve.name, style: note),
          ],
        ),
        trailing: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '${apy.toStringAsFixed(2)}%',
              style: AppTypography.headline.copyWith(
                color: isSupply
                    ? c.textOnTintOf(c.success, alpha: 0)
                    : c.textPrimary,
              ),
            ),
            Text(
              isSupply ? s.g_ui3_supply_apy : s.g_ui3_borrow_apr,
              style: note,
            ),
          ],
        ),
      ),
    );
  }

  Widget _row({
    required Widget leading,
    required Widget body,
    required Widget trailing,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space6,
      ),
      child: Row(
        children: [
          leading,
          SizedBox(width: AppSpacing.space6),
          Expanded(child: body),
          SizedBox(width: AppSpacing.space4),
          trailing,
        ],
      ),
    );
  }

  Widget _buildSkeleton() {
    final fill = AppColorTokens.of(context).disabledBg;
    Widget box(double width, double height) => Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: fill, borderRadius: AppRadius.brPill),
    );
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
      itemCount: 8,
      itemBuilder: (_, _) => _row(
        leading: box(40, 40),
        body: Align(alignment: Alignment.centerLeft, child: box(120, 16)),
        trailing: box(56, 16),
      ),
    );
  }
}
