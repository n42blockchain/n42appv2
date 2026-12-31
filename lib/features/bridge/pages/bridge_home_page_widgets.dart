// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/bridge/models/bridge_models.dart';
import 'package:n42_wallet/features/bridge/pages/bridge_select_chain_page.dart';
import 'package:n42_wallet/features/bridge/provider/bridge_provider.dart';
import 'package:n42_wallet/features/bridge/pages/bridge_home_page.dart';
import 'package:n42_wallet/features/bridge/pages/bridge_home_page_logic.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// UI 组件 mixin：兑换卡、链/代币选择器、滑点选择器
mixin BridgeHomeWidgetsMixin
    on ConsumerState<BridgeHomePage>, BridgeHomeLogicMixin {
  // ─── From / To 共用兑换卡（与 DEX Swap / Swap to N 同款）──────────────────────

  Widget buildExchangeCard(BuildContext context, BridgeProvider provider) {
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAmountSection(context, provider, isFrom: true),
          _buildDirectionDivider(context, provider),
          _buildAmountSection(context, provider, isFrom: false),
        ],
      ),
    );
  }

  Widget _buildAmountSection(
    BuildContext context,
    BridgeProvider provider, {
    required bool isFrom,
  }) {
    final c = AppColorTokens.of(context);
    final chain = isFrom ? provider.fromChain : provider.toChain;
    final token = isFrom ? provider.fromToken : provider.toToken;
    final route = provider.selectedRoute;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 标签 + 链选择器
        Row(
          children: [
            Flexible(
              child: Text(
                isFrom ? S.of(context).g_key_75 : S.of(context).g_key_38,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.bodySm.copyWith(color: c.textSecondary),
              ),
            ),
            SizedBox(width: AppSpacing.space4),
            _buildChainPicker(context, provider, chain, isFrom),
          ],
        ),

        SizedBox(height: AppSpacing.space4),

        // 金额 + 代币选择器
        Row(
          children: [
            Expanded(
              child: isFrom
                  ? TextField(
                      controller: amountController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      style: _amountStyle.copyWith(color: c.textPrimary),
                      decoration: _amountDecoration(context),
                      onChanged: provider.setFromAmount,
                    )
                  // Shrinks instead of cutting digits off a long amount.
                  : FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: AlignmentDirectional.centerStart,
                      child: Text(
                        route == null
                            ? '—'
                            : formatAmount(
                                route.toAmount,
                                provider.toToken?.decimals ?? 18,
                              ),
                        style: _amountStyle.copyWith(
                          color: route == null ? c.textTertiary : c.textPrimary,
                        ),
                      ),
                    ),
            ),
            SizedBox(width: AppSpacing.space4),
            _buildTokenPicker(context, provider, chain, token, isFrom),
          ],
        ),
      ],
    );
  }

  static final _amountStyle = AppTypography.displayLg.copyWith(
    fontWeight: FontWeight.w600,
    fontFeatures: const [FontFeature.tabularFigures()],
  );

  /// 无边框金额输入：清除全局主题注入的各种下划线/描边状态。
  InputDecoration _amountDecoration(BuildContext context) {
    final c = AppColorTokens.of(context);
    return InputDecoration(
      hintText: '0.0',
      hintStyle: _amountStyle.copyWith(color: c.textTertiary),
      border: InputBorder.none,
      enabledBorder: InputBorder.none,
      focusedBorder: InputBorder.none,
      disabledBorder: InputBorder.none,
      errorBorder: InputBorder.none,
      focusedErrorBorder: InputBorder.none,
      isCollapsed: true,
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget _buildDirectionDivider(BuildContext context, BridgeProvider provider) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
      child: Row(
        children: [
          Expanded(
            child: Divider(height: 1, color: c.brandSubtle, thickness: 0.5),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
            child: AppTapArea(
              onTap:
                  provider.state == BridgeState.idle ||
                      provider.state == BridgeState.error
                  ? () {
                      provider.swapChains();
                      amountController.clear();
                      // The provider must not quote an amount nobody sees.
                      provider.setFromAmount('');
                    }
                  : null,
              tooltip: S.of(context).g_a11y_swap_direction,
              customBorder: const CircleBorder(),
              child: Container(
                padding: EdgeInsets.all(AppSpacing.space4),
                decoration: BoxDecoration(
                  color: c.brandSubtle,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.swap_vert, color: c.brandOnTint, size: 20.0),
              ),
            ),
          ),
          Expanded(
            child: Divider(height: 1, color: c.brandSubtle, thickness: 0.5),
          ),
        ],
      ),
    );
  }

  // ─── 无描边填色胶囊：链 / 代币选择器 ─────────────────────────────────────────

  Widget _buildChainPicker(
    BuildContext context,
    BridgeProvider provider,
    BridgeChain? chain,
    bool isFrom,
  ) {
    final c = AppColorTokens.of(context);
    return AppTapArea(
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
        if (selected != null && mounted) {
          if (isFrom) {
            provider.setFromChain(selected);
          } else {
            provider.setToChain(selected);
          }
        }
      },
      borderRadius: AppRadius.brPill,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space2,
        ),
        decoration: BoxDecoration(
          color: c.disabledBg,
          borderRadius: AppRadius.brPill,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (chain?.logoUri.isNotEmpty == true)
              ClipRRect(
                borderRadius: AppRadius.brPill,
                child: Image.network(
                  chain!.logoUri,
                  width: 20.0,
                  height: 20.0,
                  cacheWidth: 60,
                  errorBuilder: (ctx, err, stack) =>
                      Icon(Icons.circle, size: 18.0, color: c.textTertiary),
                ),
              ),
            SizedBox(width: AppSpacing.space2),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 120.0),
              child: Text(
                chain?.name ?? S.of(context).g_key_17,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.bodySm.copyWith(
                  fontWeight: FontWeight.w600,
                  color: c.textPrimary,
                ),
              ),
            ),
            SizedBox(width: AppSpacing.space2),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 18.0,
              color: c.textSubtitle,
            ),
          ],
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
    final c = AppColorTokens.of(context);
    final loadStatus = chain == null
        ? BridgeTokenLoadStatus.idle
        : provider.tokenLoadStatus(chain.chainId);
    return AppTapArea(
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
      borderRadius: AppRadius.brPill,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space2,
        ),
        decoration: BoxDecoration(
          color: c.disabledBg,
          borderRadius: AppRadius.brPill,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (token?.logoUri.isNotEmpty == true)
              ClipRRect(
                borderRadius: AppRadius.brPill,
                child: Image.network(
                  token!.logoUri,
                  width: 20.0,
                  height: 20.0,
                  cacheWidth: 60,
                  errorBuilder: (ctx, err, stack) =>
                      Icon(Icons.token, size: 18.0, color: c.textTertiary),
                ),
              ),
            SizedBox(width: AppSpacing.space2),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 110.0),
              child: Text(
                token?.symbol ?? _tokenPickerLabel(context, loadStatus),
                overflow: TextOverflow.ellipsis,
                style: AppTypography.bodySm.copyWith(
                  fontWeight: FontWeight.w600,
                  color: loadStatus == BridgeTokenLoadStatus.error
                      ? c.danger
                      : c.textPrimary,
                ),
              ),
            ),
            SizedBox(width: AppSpacing.space2),
            if (loadStatus == BridgeTokenLoadStatus.loading)
              SizedBox(
                width: 14.0,
                height: 14.0,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: c.brand,
                ),
              )
            else
              Icon(
                loadStatus == BridgeTokenLoadStatus.error
                    ? Icons.refresh
                    : Icons.keyboard_arrow_down_rounded,
                size: 18.0,
                color: loadStatus == BridgeTokenLoadStatus.error
                    ? c.danger
                    : c.textSubtitle,
              ),
          ],
        ),
      ),
    );
  }

  // ─── 滑点选择器（紧凑无描边胶囊，与 DEX Slippage 行一致）─────────────────────

  Widget buildSlippageSelector(BuildContext context, BridgeProvider provider) {
    final c = AppColorTokens.of(context);
    return AppCard(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      // Wraps below its label when large text leaves no room on one line.
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            S.of(context).g_key_bridge_slippage,
            style: AppTypography.bodySm.copyWith(color: c.textSecondary),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final pct in BridgeHomeLogicMixin.slippageOptions)
                _buildSlippageOption(context, provider, pct),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSlippageOption(
    BuildContext context,
    BridgeProvider provider,
    double pct,
  ) {
    final c = AppColorTokens.of(context);
    final selected = (provider.slippage - pct).abs() < 0.001;
    return AppTapArea(
      onTap: () => provider.setSlippage(pct),
      minSize: AppTouch.minTarget,
      borderRadius: AppRadius.brPill,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space2,
        ),
        decoration: BoxDecoration(
          color: selected ? c.brandSubtle : null,
          borderRadius: AppRadius.brPill,
        ),
        child: Text(
          '$pct%',
          style: AppTypography.footnote.copyWith(
            color: selected ? c.brandOnTint : c.textSecondary,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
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
