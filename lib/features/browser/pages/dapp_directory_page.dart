import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/browser/data/recommended_dapps.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';

/// DApp discovery page showing categorized recommended DApps.
///
/// Returns the selected DApp URL via `Navigator.pop(context, url)`.
class DAppDirectoryPage extends StatefulWidget {
  const DAppDirectoryPage({super.key});

  @override
  State<DAppDirectoryPage> createState() => _DAppDirectoryPageState();
}

class _DAppDirectoryPageState extends State<DAppDirectoryPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: DAppCategory.all.length,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  String _categoryLabel(DAppCategory cat) {
    final s = S.of(context);
    return switch (cat.key) {
      'popular' => s.g_browser_key25,
      'dex' => s.g_browser_key26,
      'defi' => s.g_browser_key27,
      'nft' => s.g_browser_key28,
      'bridge' => s.g_browser_key29,
      'tools' => s.g_browser_key30,
      _ => cat.labelEn,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_browser_key24),
      body: SafeArea(
        child: Column(
          children: [
            _buildTabBar(),
            Expanded(child: _buildTabBarView()),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    final c = AppColorTokens.of(context);
    return TabBar(
      controller: _tabController,
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      labelColor: c.brandOnTint,
      unselectedLabelColor: c.textSecondary,
      labelStyle: AppTypography.subheadline.copyWith(
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: AppTypography.subheadline,
      indicatorColor: c.brand,
      dividerHeight: 0,
      tabs: DAppCategory.all
          .map((cat) => Tab(text: _categoryLabel(cat)))
          .toList(),
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: _tabController,
      children: DAppCategory.all.map((cat) {
        final dapps = RecommendedDApps.byCategory(cat);
        return _buildDAppList(dapps);
      }).toList(),
    );
  }

  Widget _buildDAppList(List<RecommendedDApp> dapps) {
    if (dapps.isEmpty) {
      return AppEmptyState(
        icon: Icons.explore_outlined,
        title: S.of(context).g_ui_no_dapps,
      );
    }
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
      itemCount: dapps.length,
      itemBuilder: (context, index) => _buildDAppItem(dapps[index]),
    );
  }

  Widget _buildDAppItem(RecommendedDApp dapp) {
    final c = AppColorTokens.of(context);
    final note = AppTypography.footnote.copyWith(color: c.textSecondary);
    final host = Uri.tryParse(dapp.url)?.host ?? dapp.url;
    return InkWell(
      onTap: () => Navigator.pop(context, dapp.url),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space8,
          vertical: AppSpacing.space6,
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: c.brandSubtle,
                shape: BoxShape.circle,
              ),
              child: Text(
                dapp.name.isNotEmpty ? dapp.name[0].toUpperCase() : '?',
                style: AppTypography.headline.copyWith(color: c.brandOnTint),
              ),
            ),
            SizedBox(width: AppSpacing.space6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dapp.name,
                    style: AppTypography.headline.copyWith(
                      color: c.textPrimary,
                    ),
                  ),
                  Text(dapp.description, style: note),
                  // The address is what tells a real site from a copy.
                  Text(host, style: note.copyWith(color: c.brandOnTint)),
                ],
              ),
            ),
            Icon(Icons.chevron_right, size: 20, color: c.textTertiary),
          ],
        ),
      ),
    );
  }
}
