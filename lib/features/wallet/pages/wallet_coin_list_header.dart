import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_page_helpers.dart';
import 'package:n42_wallet/features/wallet/provider/wallet_action_provider.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

double _headerControlHeight(BuildContext context) =>
    math.max(44, MediaQuery.textScalerOf(context).scale(17) * 22 / 17 + 16);

bool _stackHeaderControls(BuildContext context) =>
    MediaQuery.sizeOf(context).width < 384 ||
    MediaQuery.textScalerOf(context).scale(17) > 24;

double _searchFieldHeight(BuildContext context) =>
    math.max(44, MediaQuery.textScalerOf(context).scale(17) * 22 / 17 + 24);

/// 固定在顶部的代币列表标题栏：包含网络选择、排序、小额过滤。
class WalletCoinListHeader extends StatefulWidget {
  const WalletCoinListHeader({
    super.key,
    required this.waValue,
    required this.smallAssetsThreshold,
    required this.onAddToken,
    required this.onChangeNetwork,
    required this.onThresholdChanged,
    required this.searchController,
    required this.searchFocusNode,
    required this.isSearchVisible,
    required this.onSearchVisibilityChanged,
    required this.onSearchChanged,
    required this.onRefresh,
    required this.onMarketTap,
    required this.onPortfolioTap,
  });

  final WalletActionProvider waValue;
  final double smallAssetsThreshold;
  final VoidCallback onAddToken;
  final VoidCallback onChangeNetwork;
  final ValueChanged<double> onThresholdChanged;
  final TextEditingController searchController;
  final FocusNode searchFocusNode;
  final bool isSearchVisible;
  final ValueChanged<bool> onSearchVisibilityChanged;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onRefresh;
  final VoidCallback onMarketTap;
  final VoidCallback onPortfolioTap;

  @override
  State<WalletCoinListHeader> createState() => _WalletCoinListHeaderState();
}

class _WalletCoinListHeaderState extends State<WalletCoinListHeader>
    with SingleTickerProviderStateMixin {
  // 搜索展开时额外显示一行输入框；收起时保持两行紧凑布局。头部是 pinned 的，
  // 两个高度间必须插值，否则展开/收起时列表整体会突跳一段。

  late final AnimationController _searchAnimController = AnimationController(
    vsync: this,
    duration: AppMotion.base,
    value: widget.isSearchVisible ? 1.0 : 0.0,
  );
  late final CurvedAnimation _searchAnim = CurvedAnimation(
    parent: _searchAnimController,
    curve: AppMotion.curveStandard,
  );

  @override
  void didUpdateWidget(covariant WalletCoinListHeader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSearchVisible != oldWidget.isSearchVisible) {
      if (widget.isSearchVisible) {
        _searchAnimController.forward();
      } else {
        _searchAnimController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _searchAnim.dispose();
    _searchAnimController.dispose();
    super.dispose();
  }

  String _networkLabel(BuildContext context) {
    final waValue = widget.waValue;
    if (waValue.walletInfo.networkIndex == -1) {
      return S.of(context).g_token_m_key_4;
    }
    return waValue.coinModels[waValue.walletInfo.networkIndex].config.name;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _searchAnim,
      builder: (context, _) {
        final t = _searchAnim.value.clamp(0.0, 1.0);
        final extent =
            _headerControlHeight(context) *
                (_stackHeaderControls(context) ? 3 : 2) +
            AppSpacing.space2 * (_stackHeaderControls(context) ? 3 : 2) +
            (_searchFieldHeight(context) + AppSpacing.space2) * t;
        return SliverPersistentHeader(
          pinned: true,
          floating: true,
          delegate: WalletSliverAppBarDelegate(
            minHeight: extent,
            maxHeight: extent,
            child: _buildHeaderBody(context, t),
          ),
        );
      },
    );
  }

  Widget _buildHeaderBody(BuildContext context, double t) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space6,
        vertical: AppSpacing.space2,
      ),
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).bgBase,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(AppRadius.xl),
          topLeft: Radius.circular(AppRadius.xl),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColorTokens.shadow.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        children: [
          _TopRow(
            networkLabel: _networkLabel(context),
            onAddToken: widget.onAddToken,
            onChangeNetwork: widget.onChangeNetwork,
            isSearchVisible: widget.isSearchVisible,
            onSearchVisibilityChanged: widget.onSearchVisibilityChanged,
            onMarketTap: widget.onMarketTap,
            onPortfolioTap: widget.onPortfolioTap,
          ),
          // 输入框随高度一起长出/收起：Align 的 heightFactor 让它占位始终
          // 不超过头部已插值出的高度，收到 0 时整段卸载。
          if (t > 0)
            ClipRect(
              child: Align(
                alignment: Alignment.topCenter,
                heightFactor: t,
                child: Opacity(
                  opacity: t,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: AppSpacing.space2),
                      _TokenSearchField(
                        controller: widget.searchController,
                        focusNode: widget.searchFocusNode,
                        onChanged: widget.onSearchChanged,
                        onClose: () => widget.onSearchVisibilityChanged(false),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          const Spacer(),
          _BottomRow(
            waValue: widget.waValue,
            smallAssetsThreshold: widget.smallAssetsThreshold,
            onThresholdChanged: widget.onThresholdChanged,
            onRefresh: widget.onRefresh,
          ),
        ],
      ),
    );
  }
}

class _TopRow extends StatelessWidget {
  const _TopRow({
    required this.networkLabel,
    required this.onAddToken,
    required this.onChangeNetwork,
    required this.isSearchVisible,
    required this.onSearchVisibilityChanged,
    required this.onMarketTap,
    required this.onPortfolioTap,
  });

  final String networkLabel;
  final VoidCallback onAddToken;
  final VoidCallback onChangeNetwork;
  final bool isSearchVisible;
  final ValueChanged<bool> onSearchVisibilityChanged;
  final VoidCallback onMarketTap;
  final VoidCallback onPortfolioTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColorTokens.of(context);
    final tools = Row(
      children: [
        Expanded(
          child: Text(
            S.of(context).g_token_m_key_11,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.headline.copyWith(color: colors.textPrimary),
          ),
        ),
        _HeaderIconButton(
          icon: isSearchVisible
              ? Icons.search_off_rounded
              : Icons.search_rounded,
          tooltip: S.of(context).g_token_m_key_12,
          onTap: () => onSearchVisibilityChanged(!isSearchVisible),
        ),
        _HeaderIconButton(
          icon: Icons.add_rounded,
          tooltip: S.of(context).g_token_m_key_3,
          onTap: onAddToken,
        ),
        _MoreMenu(onMarketTap: onMarketTap, onPortfolioTap: onPortfolioTap),
      ],
    );
    final network = TextButton(
      onPressed: onChangeNetwork,
      style: TextButton.styleFrom(
        backgroundColor: colors.brandSubtle,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.brMd),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              networkLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.bodySm.copyWith(color: colors.brandOnTint),
            ),
          ),
          Icon(
            Icons.keyboard_arrow_down_rounded,
            color: colors.brandOnTint,
            size: 20,
          ),
        ],
      ),
    );
    if (_stackHeaderControls(context)) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: _headerControlHeight(context), child: tools),
          SizedBox(height: AppSpacing.space2),
          SizedBox(
            height: _headerControlHeight(context),
            width: double.infinity,
            child: network,
          ),
        ],
      );
    }
    return SizedBox(
      height: _headerControlHeight(context),
      child: Row(
        children: [
          Expanded(child: tools),
          SizedBox(width: AppSpacing.space4),
          SizedBox(width: 112, child: network),
        ],
      ),
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.brMd,
          child: SizedBox(
            width: 44,
            height: _headerControlHeight(context),
            child: Icon(
              icon,
              size: 20.0,
              color: AppColorTokens.of(context).brand,
            ),
          ),
        ),
      ),
    );
  }
}

class _MoreMenu extends StatelessWidget {
  const _MoreMenu({required this.onMarketTap, required this.onPortfolioTap});

  final VoidCallback onMarketTap;
  final VoidCallback onPortfolioTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44,
      height: _headerControlHeight(context),
      child: PopupMenuButton<int>(
        tooltip: S.of(context).g_key_m_7,
        icon: Icon(
          Icons.more_horiz_rounded,
          size: 20.0,
          color: AppColorTokens.of(context).brand,
        ),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.brMd),
        color: AppColorTokens.of(context).bgSurface,
        onSelected: (value) {
          if (value == 0) {
            onMarketTap();
          } else {
            onPortfolioTap();
          }
        },
        itemBuilder: (context) => [
          PopupMenuItem(
            value: 0,
            child: ListTile(
              leading: const Icon(Icons.insights_rounded),
              title: Text(S.of(context).g_home_market),
            ),
          ),
          PopupMenuItem(
            value: 1,
            child: ListTile(
              leading: const Icon(Icons.donut_large_rounded),
              title: Text(S.of(context).g_portfolio_title),
            ),
          ),
        ],
      ),
    );
  }
}

class _TokenSearchField extends StatelessWidget {
  const _TokenSearchField({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.onClose,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final colors = AppColorTokens.of(context);
    return SizedBox(
      height: _searchFieldHeight(context),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        onChanged: onChanged,
        textInputAction: TextInputAction.search,
        style: AppTypography.body.copyWith(color: colors.textPrimary),
        decoration: InputDecoration(
          hintText: S.of(context).g_token_m_key_12,
          hintStyle: AppTypography.body.copyWith(color: colors.textSubtitle),
          prefixIcon: Icon(Icons.search_rounded, color: colors.brand),
          suffixIcon: IconButton(
            tooltip: S.of(context).g_key_79,
            onPressed: onClose,
            icon: Icon(Icons.close_rounded, color: colors.brand),
          ),
          filled: true,
          fillColor: colors.bgSurface,
          contentPadding: EdgeInsets.zero,
          border: OutlineInputBorder(
            borderRadius: AppRadius.brMd,
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: AppRadius.brMd,
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: AppRadius.brMd,
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}

class _BottomRow extends StatelessWidget {
  const _BottomRow({
    required this.waValue,
    required this.smallAssetsThreshold,
    required this.onThresholdChanged,
    required this.onRefresh,
  });

  final WalletActionProvider waValue;
  final double smallAssetsThreshold;
  final ValueChanged<double> onThresholdChanged;
  final VoidCallback onRefresh;

  static const List<double> _thresholdCycle = [0.0, 1.0, 5.0, 10.0, 50.0];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _SortButton(
            label: S.of(context).g_key_198,
            sortValue: waValue.walletInfo.coinSort['assets'] ?? -1,
            onTap: () => waValue.setCoinSortAssets('assets'),
          ),
          SizedBox(width: AppSpacing.space4),
          _SortButton(
            label: '24h%',
            sortValue: waValue.walletInfo.coinSort['change'] ?? -1,
            onTap: () => waValue.setCoinSortAssets('change'),
          ),
          SizedBox(width: AppSpacing.space4),
          _RefreshButton(
            isRefreshing: waValue.load == Load.refresh,
            onTap: onRefresh,
          ),
          _ThresholdButton(
            threshold: smallAssetsThreshold,
            thresholdCycle: _thresholdCycle,
            onChanged: onThresholdChanged,
          ),
        ],
      ),
    );
  }
}

class _RefreshButton extends StatelessWidget {
  const _RefreshButton({required this.isRefreshing, required this.onTap});

  final bool isRefreshing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = AppColorTokens.of(context).textSubtitle;
    return Tooltip(
      message: S.of(context).g_key_bridge_refresh,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppRadius.brMd,
          child: SizedBox(
            width: 44,
            height: _headerControlHeight(context),
            child: Center(
              child: isRefreshing
                  ? SizedBox(
                      width: AppSpacing.space8,
                      height: AppSpacing.space8,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColorTokens.of(context).brand,
                      ),
                    )
                  : Icon(
                      Icons.refresh_rounded,
                      size: AppSpacing.space8,
                      color: color,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SortButton extends StatelessWidget {
  const _SortButton({
    required this.label,
    required this.sortValue,
    required this.onTap,
  });

  /// -1 = 未排序，1 = 升序（↑ 高亮），0 = 降序（↓ 高亮）
  final String label;
  final int sortValue;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColorTokens.of(context);
    final active = sortValue != -1;
    final direction = switch (sortValue) {
      1 => S.of(context).g_wallet_sort_ascending,
      0 => S.of(context).g_wallet_sort_descending,
      _ => S.of(context).g_wallet_sort_none,
    };
    final activeColor = colors.brandOnTint;
    final idleColor = colors.textSubtitle;

    return Tooltip(
      message: '$label · $direction',
      child: Semantics(
        label: '$label · $direction',
        button: true,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: AppRadius.brMd,
            child: AnimatedContainer(
              duration: AppMotion.fast,
              curve: AppMotion.curveStandard,
              // >=44.0 命中高（44dp 触控红线）
              constraints: BoxConstraints(
                minHeight: _headerControlHeight(context),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: active ? AppSpacing.space4 : AppSpacing.space2,
              ),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: active ? colors.brandSubtle : Colors.transparent,
                borderRadius: AppRadius.brMd,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: AppTypography.caption.copyWith(
                      color: active ? activeColor : idleColor,
                      fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                    ),
                  ),
                  SizedBox(width: AppSpacing.space2),
                  _SortArrows(
                    sortValue: sortValue,
                    activeColor: activeColor,
                    dimColor: idleColor.withValues(alpha: 0.35),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 双三角排序箭头：当前生效方向用主题强调色高亮，另一侧压暗。
/// 取代原先写死蓝/灰且被统一染色的 assets-1/0/1.png。
class _SortArrows extends StatelessWidget {
  const _SortArrows({
    required this.sortValue,
    required this.activeColor,
    required this.dimColor,
  });

  final int sortValue;
  final Color activeColor;
  final Color dimColor;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: SizedBox(
        width: 10,
        height: 14,
        child: CustomPaint(
          painter: SortArrowPainter(
            upColor: sortValue == 1 ? activeColor : dimColor,
            downColor: sortValue == 0 ? activeColor : dimColor,
          ),
        ),
      ),
    );
  }
}

/// 双三角的上下指针，颜色由调用方按当前排序方向与主题注入。
class SortArrowPainter extends CustomPainter {
  const SortArrowPainter({required this.upColor, required this.downColor});

  final Color upColor;
  final Color downColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final mid = size.height / 2;
    const gap = 2.0;

    canvas.drawPath(
      Path()
        ..moveTo(w / 2, 0)
        ..lineTo(w, mid - gap)
        ..lineTo(0, mid - gap)
        ..close(),
      Paint()..color = upColor,
    );
    canvas.drawPath(
      Path()
        ..moveTo(0, mid + gap)
        ..lineTo(w, mid + gap)
        ..lineTo(w / 2, size.height)
        ..close(),
      Paint()..color = downColor,
    );
  }

  @override
  bool shouldRepaint(covariant SortArrowPainter oldDelegate) =>
      oldDelegate.upColor != upColor || oldDelegate.downColor != downColor;
}

class _ThresholdButton extends StatelessWidget {
  const _ThresholdButton({
    required this.threshold,
    required this.thresholdCycle,
    required this.onChanged,
  });

  final double threshold;
  final List<double> thresholdCycle;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final active = threshold > 0;
    final label = active ? '< \$${threshold.toInt()}' : S.of(context).g_key_9;
    final blueColor = AppColorTokens.of(context).brand;
    final subColor = AppColorTokens.of(context).textSubtitle;

    return PopupMenuButton<double>(
      tooltip: S.of(context).g_key_9,
      onSelected: onChanged,
      shape: RoundedRectangleBorder(borderRadius: AppRadius.brMd),
      color: AppColorTokens.of(context).bgSurface,
      itemBuilder: (context) => thresholdCycle
          .map(
            (value) => CheckedPopupMenuItem<double>(
              value: value,
              checked: value == threshold,
              child: Text(
                value == 0 ? S.of(context).g_key_9 : '< \$${value.toInt()}',
              ),
            ),
          )
          .toList(),
      child: Container(
        constraints: BoxConstraints(minHeight: _headerControlHeight(context)),
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space2,
        ),
        decoration: BoxDecoration(
          color: active
              ? blueColor.withValues(alpha: 0.12)
              : Colors.transparent,
          borderRadius: AppRadius.brMd,
          border: active
              ? Border.all(color: blueColor.withValues(alpha: 0.25), width: 1)
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              active
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              size: AppSpacing.space6,
              color: active ? AppColorTokens.of(context).brandOnTint : subColor,
            ),
            SizedBox(width: AppSpacing.space2),
            Text(
              label,
              style: AppTypography.caption.copyWith(
                color: active
                    ? AppColorTokens.of(context).brandOnTint
                    : subColor,
                fontWeight: active ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 10.0,
              color: active ? blueColor : subColor,
            ),
          ],
        ),
      ),
    );
  }
}
