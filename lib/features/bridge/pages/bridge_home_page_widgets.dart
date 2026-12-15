// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/bridge/models/bridge_models.dart';
import 'package:n42_wallet/features/bridge/pages/bridge_select_chain_page.dart';
import 'package:n42_wallet/features/bridge/provider/bridge_provider.dart';
import 'package:n42_wallet/features/bridge/pages/bridge_home_page.dart';
import 'package:n42_wallet/features/bridge/pages/bridge_home_page_logic.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// UI 组件 mixin：链卡片、交换按钮、滑点选择器
mixin BridgeHomeWidgetsMixin
    on ConsumerState<BridgeHomePage>, BridgeHomeLogicMixin {
  // ─── 源/目标链卡片 ──────────────────────────────────────────────────────────

  Widget buildChainCard(
    BuildContext context,
    BridgeProvider provider, {
    required bool isFrom,
  }) {
    final chain = isFrom ? provider.fromChain : provider.toChain;
    final token = isFrom ? provider.fromToken : provider.toToken;

    return Container(
      padding: EdgeInsets.all(AppSpacing.space8),
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).bgSurface,
        borderRadius: AppRadius.brMd,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 标签 + 链选择器
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  isFrom ? S.of(context).g_key_75 : S.of(context).g_key_38,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodySm.copyWith(
                    color: AppColorTokens.of(context).textSubtitle,
                  ),
                ),
              ),
              _buildChainPicker(context, provider, chain, isFrom),
            ],
          ),

          SizedBox(height: AppSpacing.space4),

          // 代币选择 + 金额
          Row(
            children: [
              _buildTokenPicker(context, provider, chain, token, isFrom),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: isFrom
                    ? TextField(
                        controller: amountController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        textAlign: TextAlign.right,
                        style: AppTypography.titleLg.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColorTokens.of(context).textPrimary,
                        ),
                        decoration: InputDecoration(
                          hintText: '0.0',
                          hintStyle: AppTypography.titleLg.copyWith(
                            color: AppThemeUtils.getColorByKey(
                              context,
                              AppThemeKeys.textFieldHintColor.name,
                            ),
                          ),
                          border: InputBorder.none,
                        ),
                        onChanged: provider.setFromAmount,
                      )
                    : Text(
                        provider.selectedRoute != null
                            ? formatAmount(
                                provider.selectedRoute!.toAmount,
                                provider.toToken?.decimals ?? 18,
                              )
                            : '0.0',
                        textAlign: TextAlign.right,
                        style: AppTypography.titleLg.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColorTokens.of(context).textPrimary,
                        ),
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChainPicker(
    BuildContext context,
    BridgeProvider provider,
    BridgeChain? chain,
    bool isFrom,
  ) {
    return Material(
      // Fill on the Material so the ripple is not hidden under it.
      color: AppColorTokens.of(context).bgBase,
      borderRadius: AppRadius.brMd,
      child: InkWell(
        borderRadius: AppRadius.brMd,
        onTap: () async {
          final selected = await Navigator.push<BridgeChain>(
            context,
            MaterialPageRoute(
              builder: (_) => BridgeSelectChainPage(
                chains: provider.chains,
                selectedChain: chain,
                excludeChain: isFrom ? provider.toChain : provider.fromChain,
              ),
            ),
          );
          if (selected != null) {
            if (isFrom) {
              provider.setFromChain(selected);
            } else {
              provider.setToChain(selected);
            }
          }
        },
        child: Container(
          // Pill grows from ~30 to 44pt so the picker is a full target.
          constraints: BoxConstraints(minHeight: AppTouch.target),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.space4,
            vertical: AppSpacing.space2,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (chain?.logoUri.isNotEmpty == true)
                ClipRRect(
                  borderRadius: AppRadius.brMd,
                  child: Image.network(
                    chain!.logoUri,
                    width: ScreenUtil().setWidth(32),
                    height: ScreenUtil().setWidth(32),
                    errorBuilder: (ctx, err, stack) =>
                        Icon(Icons.circle, size: ScreenUtil().setWidth(32)),
                  ),
                ),
              SizedBox(width: AppSpacing.space2),
              Flexible(
                child: Text(
                  chain?.name ?? S.of(context).g_key_17,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.body.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColorTokens.of(context).textPrimary,
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.space2),
              Icon(
                Icons.keyboard_arrow_down,
                size: ScreenUtil().setWidth(32),
                color: AppColorTokens.of(context).textPrimary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTokenPicker(
    BuildContext context,
    BridgeProvider provider,
    BridgeChain? chain,
    BridgeToken? token,
    bool isFrom,
  ) {
    final loadStatus = chain == null
        ? BridgeTokenLoadStatus.idle
        : provider.tokenLoadStatus(chain.chainId);
    return Material(
      // Fill on the Material so the ripple is not hidden under it.
      color: AppColorTokens.of(context).bgBase,
      borderRadius: AppRadius.brMd,
      child: InkWell(
        borderRadius: AppRadius.brMd,
        onTap: () async {
          if (chain == null) return;
          final chainId = chain.chainId;
          var tokens = provider.getTokensForChain(chainId);

          // 列表为空时不再静默返回：主动加载/重试，并给出可见反馈。
          if (tokens.isEmpty) {
            final status = provider.tokenLoadStatus(chainId);
            if (status == BridgeTokenLoadStatus.loading) {
              _showBridgeSnack(context, S.of(context).g_key_106);
              return;
            }
            await provider.reloadTokens(chainId);
            if (!context.mounted) return;
            tokens = provider.getTokensForChain(chainId);
            if (tokens.isEmpty) {
              final reason = provider.tokenLoadError(chainId);
              _showBridgeSnack(
                context,
                reason ?? S.of(context).g_key_5,
                actionLabel: S.of(context).g_key_retry,
                onAction: () => provider.reloadTokens(chainId),
              );
              return;
            }
          }

          final selected = await showTokenSelector(context, tokens, token);
          if (selected != null && context.mounted) {
            if (isFrom) {
              provider.setFromToken(selected);
            } else {
              provider.setToToken(selected);
            }
          }
        },
        child: Container(
          constraints: BoxConstraints(minHeight: AppTouch.target),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.space4,
            vertical: AppSpacing.space4,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (token?.logoUri.isNotEmpty == true)
                ClipRRect(
                  borderRadius: AppRadius.brMd,
                  child: Image.network(
                    token!.logoUri,
                    width: ScreenUtil().setWidth(40),
                    height: ScreenUtil().setWidth(40),
                    errorBuilder: (ctx, err, stack) =>
                        Icon(Icons.token, size: ScreenUtil().setWidth(40)),
                  ),
                ),
              SizedBox(width: AppSpacing.space2),
              Flexible(
                child: Text(
                  token?.symbol ?? _tokenPickerLabel(context, loadStatus),
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.body.copyWith(
                    fontWeight: FontWeight.w600,
                    color: loadStatus == BridgeTokenLoadStatus.error
                        ? AppColorTokens.of(context).danger
                        : AppColorTokens.of(context).textPrimary,
                  ),
                ),
              ),
              if (loadStatus == BridgeTokenLoadStatus.loading)
                SizedBox(
                  width: ScreenUtil().setWidth(28),
                  height: ScreenUtil().setWidth(28),
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColorTokens.of(context).brand,
                  ),
                )
              else
                Icon(
                  loadStatus == BridgeTokenLoadStatus.error
                      ? Icons.refresh
                      : Icons.keyboard_arrow_down,
                  size: ScreenUtil().setWidth(28),
                  color: loadStatus == BridgeTokenLoadStatus.error
                      ? AppColorTokens.of(context).danger
                      : AppColorTokens.of(context).textPrimary,
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── 交换方向按钮 ────────────────────────────────────────────────────────────

  Widget buildSwapButton(BuildContext context, BridgeProvider provider) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
        child: IconButton(
          tooltip: S.of(context).g_a11y_swap_direction,
          onPressed: provider.state == BridgeState.idle
              ? () {
                  provider.swapChains();
                  amountController.clear();
                }
              : null,
          icon: Container(
            padding: EdgeInsets.all(AppSpacing.space4),
            decoration: BoxDecoration(
              color: AppColorTokens.of(context).brandFill,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.swap_vert,
              color: Colors.white,
              size: ScreenUtil().setWidth(40),
            ),
          ),
        ),
      ),
    );
  }

  // ─── 滑点选择器 ──────────────────────────────────────────────────────────────

  Widget buildSlippageSelector(BuildContext context, BridgeProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).g_key_bridge_slippage,
          style: AppTypography.bodySm.copyWith(
            color: AppColorTokens.of(context).textSubtitle,
          ),
        ),
        SizedBox(height: AppSpacing.space4),
        Row(
          children: BridgeHomeLogicMixin.slippageOptions.map((pct) {
            final selected = (provider.slippage - pct).abs() < 0.001;
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(right: ScreenUtil().setWidth(10)),
                child: InkWell(
                  onTap: () => provider.setSlippage(pct),
                  borderRadius: AppRadius.brSm,
                  child: Container(
                    // Chip grows from ~36 to 44pt so it is a full target.
                    constraints: BoxConstraints(minHeight: AppTouch.target),
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColorTokens.of(context).brandFill
                          : AppColorTokens.of(context).bgSurface,
                      borderRadius: AppRadius.brSm,
                      border: Border.all(
                        color: selected
                            ? AppColorTokens.of(context).brandFill
                            : AppColorTokens.of(context).border,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '$pct%',
                      style: AppTypography.bodySm.copyWith(
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.normal,
                        color: selected
                            ? AppThemeUtils.getColorByKey(
                                context,
                                AppThemeKeys.mainButtonTextColor.name,
                              )
                            : AppColorTokens.of(context).textPrimary,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  /// 代币选择按钮文案：加载中/失败时给出明确提示，替代永远的 "Select"。
  String _tokenPickerLabel(BuildContext context, BridgeTokenLoadStatus status) {
    return switch (status) {
      BridgeTokenLoadStatus.loading => '${S.of(context).g_key_106}...',
      BridgeTokenLoadStatus.error => S.of(context).g_key_retry,
      _ => S.of(context).g_key_bridge_select,
    };
  }

  /// 轻量 SnackBar 反馈，可附带一个操作（如失败后重试）。
  void _showBridgeSnack(
    BuildContext context,
    String message, {
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        action: actionLabel != null && onAction != null
            ? SnackBarAction(label: actionLabel, onPressed: onAction)
            : null,
      ),
    );
  }
}
