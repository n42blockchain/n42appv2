// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/bridge/models/bridge_models.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';

/// 跨链桥链选择页面
class BridgeSelectChainPage extends StatefulWidget {
  final List<BridgeChain> chains;
  final BridgeChain? selectedChain;
  final BridgeChain? excludeChain;

  const BridgeSelectChainPage({
    super.key,
    required this.chains,
    this.selectedChain,
    this.excludeChain,
  });

  @override
  State<BridgeSelectChainPage> createState() => _BridgeSelectChainPageState();
}

class _BridgeSelectChainPageState extends State<BridgeSelectChainPage> {
  final TextEditingController _searchController = TextEditingController();
  List<BridgeChain> _filteredChains = [];

  @override
  void initState() {
    super.initState();
    _filteredChains = _getAvailableChains();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<BridgeChain> _getAvailableChains() {
    return widget.chains
        .where((c) => c.chainId != widget.excludeChain?.chainId)
        .toList();
  }

  void _filterChains(String query) {
    final available = _getAvailableChains();
    final lowerQuery = query.toLowerCase();
    setState(() {
      _filteredChains = query.isEmpty
          ? available
          : available
                .where(
                  (chain) =>
                      chain.name.toLowerCase().contains(lowerQuery) ||
                      chain.nativeToken.toLowerCase().contains(lowerQuery),
                )
                .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        text: S.of(context).g_key_17, // Select Chain
      ),
      body: SafeArea(
        child: Column(
          children: [
            // 搜索框（V3 统一输入框）
            Padding(
              padding: EdgeInsets.all(AppSpacing.space8),
              child: AppTextField(
                controller: _searchController,
                hint: S.of(context).g_key_bridge_search_chain,
                onChanged: _filterChains,
                suffix: _searchController.text.isNotEmpty
                    ? AppTapArea(
                        onTap: () {
                          _searchController.clear();
                          _filterChains('');
                        },
                        tooltip: S.of(context).g_a11y_clear_search,
                        minSize: AppTouch.target,
                        child: Icon(
                          Icons.clear,
                          color: AppColorTokens.of(context).textSubtitle,
                        ),
                      )
                    : null,
              ),
            ),

            // 链列表
            Expanded(
              child: _filteredChains.isEmpty
                  ? AppEmptyState(
                      icon: Icons.search_off_outlined,
                      title: S.of(context).g_key_132,
                    )
                  : ListView.separated(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.space8,
                      ),
                      itemCount: _filteredChains.length,
                      separatorBuilder: (_, _) => Divider(
                        height: 0.5,
                        indent: 36 + AppSpacing.space6,
                        color: AppColorTokens.of(context).border,
                      ),
                      itemBuilder: (context, index) {
                        final chain = _filteredChains[index];
                        final isSelected =
                            chain.chainId == widget.selectedChain?.chainId;

                        return _buildChainItem(context, chain, isSelected);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChainInitial(BuildContext context, BridgeChain chain) {
    final c = AppColorTokens.of(context);
    return Container(
      width: 36,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: c.brandSubtle, shape: BoxShape.circle),
      child: Text(
        chain.name.isEmpty ? '?' : chain.name.substring(0, 1).toUpperCase(),
        style: AppTypography.bodySm.copyWith(
          color: c.brandOnTint,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildChainItem(
    BuildContext context,
    BridgeChain chain,
    bool isSelected,
  ) {
    final c = AppColorTokens.of(context);
    return InkWell(
      onTap: () => Navigator.pop(context, chain),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 64),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: AppRadius.brPill,
              child: chain.logoUri.isNotEmpty
                  ? Image.network(
                      chain.logoUri,
                      width: 36,
                      height: 36,
                      // Decode at display width, not full source resolution.
                      cacheWidth: (36 * MediaQuery.devicePixelRatioOf(context))
                          .round(),
                      errorBuilder: (ctx, err, stack) =>
                          _buildChainInitial(context, chain),
                    )
                  : _buildChainInitial(context, chain),
            ),

            SizedBox(width: AppSpacing.space6),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chain.name,
                    style: AppTypography.body.copyWith(
                      fontWeight: FontWeight.w600,
                      color: c.textPrimary,
                    ),
                  ),
                  Text(
                    chain.nativeToken,
                    style: AppTypography.footnote.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            // 选中标记
            if (isSelected)
              Icon(
                Icons.check_circle_rounded,
                color: c.brandOnTint,
                size: 20.0,
              ),
          ],
        ),
      ),
    );
  }
}
