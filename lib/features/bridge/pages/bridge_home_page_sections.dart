// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/bridge/models/bridge_models.dart';
import 'package:n42_wallet/features/bridge/provider/bridge_provider.dart';
import 'package:n42_wallet/features/bridge/pages/bridge_home_page.dart';
import 'package:n42_wallet/features/bridge/pages/bridge_home_page_logic.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 路由展示区 + 底部操作按钮 mixin
mixin BridgeHomeSectionsMixin
    on ConsumerState<BridgeHomePage>, BridgeHomeLogicMixin {
  // ─── 路由对比区（全部路由）──────────────────────────────────────────────────

  Widget buildAllRoutesSection(BuildContext context, BridgeProvider provider) {
    final response = provider.quoteResponse!;

    if (!response.hasRoutes) {
      return AppCard(
        child: AppEmptyState(
          icon: Icons.route_outlined,
          title: S.of(context).g_key_bridge_no_routes,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).g_key_bridge_route,
          style: AppTypography.headline.copyWith(
            color: AppColorTokens.of(context).textPrimary,
          ),
        ),
        SizedBox(height: AppSpacing.space6),
        ...response.routes.map((r) => _buildRouteCard(context, provider, r)),
      ],
    );
  }

  /// 单个路由卡片（支持选中高亮）
  Widget _buildRouteCard(
    BuildContext context,
    BridgeProvider provider,
    BridgeRoute route,
  ) {
    final isSelected = provider.selectedRoute?.id == route.id;
    final c = AppColorTokens.of(context);

    // 标签优先级：RECOMMENDED > FASTEST > CHEAPEST
    AppBadgeTone? tagTone;
    String? tagLabel;
    if (route.isRecommended) {
      tagLabel = S.of(context).g_key_bridge_recommended;
      tagTone = AppBadgeTone.success;
    } else if (route.isFastest) {
      tagLabel = S.of(context).g_key_bridge_fastest;
      tagTone = AppBadgeTone.warning;
    } else if (route.isCheapest) {
      tagLabel = S.of(context).g_key_bridge_cheapest;
      tagTone = AppBadgeTone.info;
    }

    // 路由使用的协议名称（step 聚合）
    final protocols = route.steps.map((s) => s.toolName).toSet().join(' + ');

    final toDecimals = provider.toToken?.decimals ?? 18;
    final receiveAmt = formatAmount(route.toAmount, toDecimals);
    final minReceive = formatAmount(route.toAmountMin, toDecimals);
    final gasCost = route.gasCostUSD > 0
        ? '\$${route.gasCostUSD.toStringAsFixed(2)}'
        : '—';
    final minutes = (route.estimatedSeconds / 60).ceil();

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      child: AppCard(
        onTap: () => provider.selectRoute(route),
        padding: EdgeInsets.zero,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.all(AppSpacing.space8),
          decoration: BoxDecoration(
            borderRadius: AppRadius.brXl,
            color: isSelected ? c.brandSubtle : Colors.transparent,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  if (route.steps.isNotEmpty &&
                      route.steps.first.toolLogoUri.isNotEmpty)
                    ClipRRect(
                      borderRadius: AppRadius.brSm,
                      child: Image.network(
                        route.steps.first.toolLogoUri,
                        width: 20,
                        height: 20,
                        cacheWidth: 60,
                        errorBuilder: (ctx, err, stack) =>
                            Icon(Icons.link, size: 20, color: c.textSecondary),
                      ),
                    )
                  else
                    Icon(Icons.link, size: 20, color: c.textSecondary),
                  SizedBox(width: AppSpacing.space4),
                  Expanded(
                    child: Text(
                      protocols.isNotEmpty ? protocols : route.id,
                      style: AppTypography.bodySm.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColorTokens.of(context).textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (tagLabel != null && tagTone != null)
                    AppBadge(label: tagLabel, tone: tagTone),
                  if (isSelected)
                    Padding(
                      padding: EdgeInsets.only(left: AppSpacing.space4),
                      child: Icon(
                        Icons.check_circle,
                        color: c.brandOnTint,
                        size: 20,
                      ),
                    ),
                ],
              ),

              SizedBox(height: AppSpacing.space6),

              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          S.of(context).g_key_bridge_estimated_receive,
                          style: AppTypography.footnote.copyWith(
                            color: c.textSecondary,
                          ),
                        ),
                        SizedBox(height: AppSpacing.space2),
                        Text(
                          '$receiveAmt ${provider.toToken?.symbol ?? ''}',
                          style: AppTypography.titleLg.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppColorTokens.of(context).textPrimary,
                          ),
                        ),
                        Text(
                          '${S.of(context).g_key_dex_min_received} '
                          '$minReceive ${provider.toToken?.symbol ?? ''}',
                          style: AppTypography.footnote.copyWith(
                            color: c.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _infoChip(
                        context,
                        Icons.local_gas_station_outlined,
                        gasCost,
                      ),
                      SizedBox(height: AppSpacing.space2),
                      _infoChip(
                        context,
                        Icons.access_time,
                        minutes > 0
                            ? '~${S.of(context).g_pred_minutes(minutes)}'
                            : '—',
                      ),
                    ],
                  ),
                ],
              ),

              if (route.steps.length > 1) ...[
                SizedBox(height: AppSpacing.space4),
                Wrap(
                  spacing: AppSpacing.space2,
                  runSpacing: 2.0,
                  children: route.steps.map((step) {
                    return Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.space2,
                        vertical: AppSpacing.space2,
                      ),
                      decoration: BoxDecoration(
                        color: c.disabledBg,
                        borderRadius: AppRadius.brPill,
                      ),
                      child: Text(
                        '${step.fromToken.symbol} → ${step.toToken.symbol} via ${step.toolName}',
                        style: AppTypography.footnote.copyWith(
                          color: c.textSecondary,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoChip(BuildContext context, IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColorTokens.of(context).textSecondary),
        SizedBox(width: AppSpacing.space2),
        Text(
          text,
          style: AppTypography.footnote.copyWith(
            color: AppColorTokens.of(context).textSecondary,
          ),
        ),
      ],
    );
  }

  // ─── 错误信息 ────────────────────────────────────────────────────────────────

  /// An empty route list explains itself in the routes section.
  bool hasVisibleError(BridgeProvider provider) =>
      provider.errorMessage != null &&
      provider.quoteResponse?.hasRoutes != false;

  /// Provider messages are fixed English text; show the localized meaning.
  String _errorText(BuildContext context, BridgeProvider provider) {
    final s = S.of(context);
    final message = provider.errorMessage!;
    return switch (message) {
      'Failed to get quote' => s.g_key_dex_quote_failed,
      'Invalid amount' || 'Invalid amount format' => s.g_ui3_invalid_amount,
      'Bridge selection changed' => s.g_audit_quote_changed,
      _ when provider.quoteResponse == null =>
        '${s.g_key_dex_quote_failed} · $message',
      _ => message,
    };
  }

  Widget buildErrorMessage(BuildContext context, BridgeProvider provider) {
    final c = AppColorTokens.of(context);
    final color = c.textOnTintOf(c.danger);
    return Container(
      padding: EdgeInsets.all(AppSpacing.space6),
      decoration: BoxDecoration(
        color: c.dangerBg,
        borderRadius: AppRadius.brLg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.error_outline, color: color, size: 18),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              _errorText(context, provider),
              style: AppTypography.bodySm.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }

  /// Before the chain list arrives there is nothing to fill in.
  Widget buildChainsPlaceholder(BuildContext context, BridgeProvider provider) {
    if (provider.state == BridgeState.error) {
      return Padding(
        padding: EdgeInsets.only(top: AppSpacing.space16),
        child: AppEmptyState(
          icon: Icons.cloud_off_outlined,
          title: S.of(context).g_key_5,
          message: S.of(context).g_iap_check_network,
          action: AppButton(
            label: S.of(context).g_key_retry,
            expand: false,
            onPressed: provider.loadChains,
          ),
        ),
      );
    }
    return Semantics(
      label: S.of(context).g_key_106,
      child: AppCard(
        padding: EdgeInsets.all(AppSpacing.space8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < 2; i++) ...[
              _skeletonBar(context, 130, 28),
              SizedBox(height: AppSpacing.space6),
              _skeletonBar(context, 180, 32),
              if (i == 0) SizedBox(height: AppSpacing.space16),
            ],
          ],
        ),
      ),
    );
  }

  Widget buildRouteSkeleton(BuildContext context) => Semantics(
    label: S.of(context).g_key_106,
    child: AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _skeletonBar(context, 90, 16),
          SizedBox(height: AppSpacing.space6),
          _skeletonBar(context, 170, 26),
          SizedBox(height: AppSpacing.space4),
          _skeletonBar(context, 130, 14),
        ],
      ),
    ),
  );

  Widget _skeletonBar(BuildContext context, double width, double height) =>
      Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColorTokens.of(context).disabledBg,
          borderRadius: AppRadius.brSm,
        ),
      );

  // ─── 底部按钮 ────────────────────────────────────────────────────────────────

  Widget buildBottomButton(BuildContext context, BridgeProvider provider) {
    final isLoading =
        provider.state == BridgeState.loadingQuotes ||
        provider.state == BridgeState.approving ||
        provider.state == BridgeState.loadingTransaction ||
        provider.state == BridgeState.executing;

    final canGetQuote =
        provider.fromChain != null &&
        provider.toChain != null &&
        provider.fromToken != null &&
        provider.toToken != null &&
        provider.fromAmount.isNotEmpty;

    final canExecute = provider.selectedRoute != null;

    if (provider.chains.isEmpty) return const SizedBox.shrink();

    final c = AppColorTokens.of(context);
    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space4,
      ),
      color: c.bgBase,
      child: AppButton(
        label: isLoading
            ? '${S.of(context).g_key_106}...'
            : canExecute
            ? S.of(context).g_key_bridge_title
            : S.of(context).g_key_bridge_get_quote,
        loading: isLoading,
        onPressed: isLoading || !canGetQuote
            ? null
            : () => onButtonPressed(context, provider, canGetQuote, canExecute),
      ),
    );
  }
}
