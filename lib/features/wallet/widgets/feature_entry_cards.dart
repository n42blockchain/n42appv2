import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';

part 'feature_entry_cards_items.dart';

// ============================================
// Feature Entry Section (vertical layout)
// ============================================

/// 功能入口区域组件
class FeatureEntrySection extends StatelessWidget {
  final String? ensName;
  final String? ensAvatar;
  final bool hasSmartAccount;
  final String? smartAccountAddress;
  final bool isSmartAccountDeployed;
  final VoidCallback onEnsTap;
  final VoidCallback onEnsRegisterTap;
  final VoidCallback onSmartAccountTap;
  final VoidCallback onSmartAccountCreateTap;

  const FeatureEntrySection({
    super.key,
    this.ensName,
    this.ensAvatar,
    this.hasSmartAccount = false,
    this.smartAccountAddress,
    this.isSmartAccountDeployed = false,
    required this.onEnsTap,
    required this.onEnsRegisterTap,
    required this.onSmartAccountTap,
    required this.onSmartAccountCreateTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Padding(
            padding: EdgeInsets.only(
              left: AppSpacing.space2,
              bottom: AppSpacing.space4,
            ),
            child: Row(
              children: [
                Container(
                  width: 3,
                  height: 20,
                  decoration: BoxDecoration(
                    color: AppColorTokens.of(context).brand,
                    borderRadius: AppRadius.brSm,
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                Flexible(
                  child: Text(
                    S.of(context).g_key_advanced_features,
                    style: AppTypography.body.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColorTokens.of(context).textPrimary,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ],
            ),
          ),
          // ENS Card
          EnsEntryCard(
            ensName: ensName,
            avatarUrl: ensAvatar,
            onTap: onEnsTap,
            onRegisterTap: onEnsRegisterTap,
          ),
          SizedBox(height: AppSpacing.space4),
          // Smart Account Card
          SmartAccountEntryCard(
            hasSmartAccount: hasSmartAccount,
            accountAddress: smartAccountAddress,
            isDeployed: isSmartAccountDeployed,
            onTap: onSmartAccountTap,
            onCreateTap: onSmartAccountCreateTap,
          ),
        ],
      ),
    );
  }
}

// ============================================
// Feature Entry Horizontal (compact scroll)
// ============================================

/// 横向滚动的功能入口（更紧凑的设计）
class FeatureEntryHorizontal extends StatelessWidget {
  final String? ensName;
  final bool hasSmartAccount;
  final bool isSmartAccountDeployed;
  final bool ensEnabled;
  final bool smartAccountEnabled;
  final VoidCallback onEnsTap;
  final VoidCallback onSmartAccountTap;

  const FeatureEntryHorizontal({
    super.key,
    this.ensName,
    this.hasSmartAccount = false,
    this.isSmartAccountDeployed = false,
    this.ensEnabled = true,
    this.smartAccountEnabled = true,
    required this.onEnsTap,
    required this.onSmartAccountTap,
  });

  @override
  Widget build(BuildContext context) {
    double lineHeight(TextStyle style) {
      final painter = TextPainter(
        text: TextSpan(text: 'Ag', style: style),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
        maxLines: 1,
      )..layout();
      final height = painter.height.ceilToDouble();
      painter.dispose();
      return height;
    }

    // 平板横屏下左侧 NavigationRail 占据 88dp，卡片宽度必须基于钱包内容区
    // 而不是整屏宽度，否则双卡合计会溢出侧边栏宽度并产生横向滚动。
    return LayoutBuilder(
      builder: (context, constraints) {
        final contentWidth = constraints.hasBoundedWidth
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;
        return Container(
          // 66pt 容纳 40pt 图标盒 + 8pt 上下内距 + 暗色 1px 卡片描边。
          height: math.max(
            66,
            lineHeight(
                  AppTypography.footnote.copyWith(fontWeight: FontWeight.w600),
                ) +
                lineHeight(AppTypography.captionSm) +
                34,
          ),
          padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
            children: [
              // ENS 小卡片
              _buildMiniCard(
                automationKey: const ValueKey<String>('wallet_feature_ens'),
                context: context,
                availableWidth: contentWidth,
                icon: Icons.alternate_email_rounded,
                title: ensName ?? 'ENS',
                subtitle: ensName != null
                    ? S.of(context).g_key_ens_your_identity
                    : S.of(context).g_key_ens_register_now,
                onTap: onEnsTap,
                enabled: ensEnabled,
                showBadge: ensName != null,
              ),
              SizedBox(width: AppSpacing.space6),
              // AA 小卡片
              _buildMiniCard(
                automationKey: const ValueKey<String>(
                  'wallet_feature_smart_account',
                ),
                context: context,
                availableWidth: contentWidth,
                icon: Icons.account_balance_wallet_outlined,
                title: S.of(context).g_key_aa_smart_wallet,
                subtitle: hasSmartAccount
                    ? (isSmartAccountDeployed
                          ? S.of(context).g_key_aa_ready
                          : S.of(context).g_key_aa_pending)
                    : S.of(context).g_key_aa_gasless,
                onTap: onSmartAccountTap,
                enabled: smartAccountEnabled,
                showBadge: hasSmartAccount,
                badgeColor: isSmartAccountDeployed
                    ? AppColorTokens.of(context).success
                    : AppColorTokens.of(context).warning,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMiniCard({
    Key? automationKey,
    required BuildContext context,
    required double availableWidth,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool enabled = true,
    bool showBadge = false,
    Color? badgeColor,
  }) {
    final c = AppColorTokens.of(context);
    // 等宽双卡填满一行；大字体下退化为整行单卡，保持内容不挤压。
    final cardWidth = MediaQuery.textScalerOf(context).scale(12) > 18
        ? (availableWidth - AppSpacing.space8 * 2).clamp(160.0, 420.0)
        : (availableWidth - AppSpacing.space8 * 2 - AppSpacing.space6) / 2;
    return SizedBox(
      width: cardWidth,
      child: AppCard(
        key: automationKey,
        onTap: onTap,
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space6,
          vertical: AppSpacing.space4,
        ),
        child: Opacity(
          opacity: enabled ? 1 : 0.55,
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: c.brandSubtle,
                  borderRadius: AppRadius.brLg,
                ),
                child: Icon(icon, color: c.brand, size: 20),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.footnote.copyWith(
                              fontWeight: FontWeight.w600,
                              color: c.textPrimary,
                            ),
                          ),
                        ),
                        if (showBadge) ...[
                          SizedBox(width: AppSpacing.space2),
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: badgeColor ?? c.success,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ],
                    ),
                    SizedBox(height: AppSpacing.space2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.captionSm.copyWith(
                        color: c.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: c.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
