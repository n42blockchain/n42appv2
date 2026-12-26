// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/features/staking/models/staking_models.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

/// Stateless UI helpers shared across staking home page views.

Widget stakingDefaultLogo(BuildContext context, StakingProtocol protocol) {
  return Container(
    width: 40.0,
    height: 40.0,
    decoration: BoxDecoration(
      color: AppColorTokens.of(context).brandSubtle,
      shape: BoxShape.circle,
    ),
    child: Center(
      child: Text(
        protocol.chainSymbol.substring(0, 1),
        style: AppTypography.bodyStrong.copyWith(
          color: AppColorTokens.of(context).brandOnTint,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}

/// Protocol logo decoded at display size, with a letter as the fallback.
Widget stakingLogo(BuildContext context, StakingProtocol protocol) {
  if (protocol.logoUri.isEmpty) return stakingDefaultLogo(context, protocol);
  return ClipOval(
    child: Image.network(
      protocol.logoUri,
      width: 40,
      height: 40,
      cacheWidth: (40 * MediaQuery.devicePixelRatioOf(context)).round(),
      errorBuilder: (_, _, _) => stakingDefaultLogo(context, protocol),
    ),
  );
}

/// Capsule selector that follows [controller] on taps and swipes.
Widget stakingTabBar(
  BuildContext context,
  TabController controller,
  List<String> labels,
) {
  final c = AppColorTokens.of(context);
  return Padding(
    padding: EdgeInsets.symmetric(
      horizontal: AppSpacing.space8,
      vertical: AppSpacing.space4,
    ),
    child: SizedBox(
      width: double.infinity,
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) => SegmentedButton<int>(
          segments: [
            for (final (i, label) in labels.indexed)
              ButtonSegment(value: i, label: Text(label)),
          ],
          selected: {controller.index},
          showSelectedIcon: false,
          onSelectionChanged: (s) => controller.animateTo(s.first),
          style: ButtonStyle(
            minimumSize: const WidgetStatePropertyAll(Size(0, 44)),
            backgroundColor: WidgetStateProperty.resolveWith(
              (states) => states.contains(WidgetState.selected)
                  ? c.brandSubtle
                  : c.disabledBg,
            ),
            foregroundColor: WidgetStateProperty.resolveWith(
              (states) => states.contains(WidgetState.selected)
                  ? c.brandOnTint
                  : c.textSecondary,
            ),
            textStyle: WidgetStatePropertyAll(
              AppTypography.subheadline.copyWith(fontWeight: FontWeight.w600),
            ),
            side: const WidgetStatePropertyAll(BorderSide.none),
          ),
        ),
      ),
    ),
  );
}

Widget stakingTag({
  required BuildContext context,
  required String label,
  AppBadgeTone tone = AppBadgeTone.neutral,
}) {
  return AppBadge(label: label, tone: tone);
}

Widget stakingStatsCard(BuildContext context, int positions, double? apy) {
  final c = AppColorTokens.of(context);
  Widget item(String label, String value) => Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.footnote.copyWith(color: c.textSecondary),
        ),
        Text(value, style: AppTypography.title.copyWith(color: c.textPrimary)),
      ],
    ),
  );
  return AppCard(
    padding: EdgeInsets.all(AppSpacing.space8),
    child: Row(
      children: [
        item(S.of(context).g_key_stake_active_positions, '$positions'),
        SizedBox(width: AppSpacing.space8),
        item(
          S.of(context).g_key_stake_avg_apy,
          apy == null ? '—' : '${apy.toStringAsFixed(1)}%',
        ),
      ],
    ),
  );
}

Widget stakingEmptyPositions(
  BuildContext context, {
  required VoidCallback onStartStaking,
}) {
  return AppEmptyState(
    icon: Icons.savings_outlined,
    title: S.of(context).g_key_stake_no_positions_yet,
    action: AppButton(
      label: S.of(context).g_key_stake_start_staking,
      onPressed: onStartStaking,
      expand: false,
    ),
  );
}

Widget stakingSectionHeader(BuildContext context, String title) {
  return Padding(
    padding: EdgeInsets.only(bottom: AppSpacing.space4),
    child: Semantics(
      header: true,
      child: Text(
        title,
        style: AppTypography.headline.copyWith(
          color: AppColorTokens.of(context).textPrimary,
        ),
      ),
    ),
  );
}

/// Rows on one card, separated by hairlines that start at the text column.
class StakingGroup extends StatelessWidget {
  const StakingGroup({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final line = Divider(
      height: 1,
      indent: 68,
      color: AppColorTokens.of(context).border,
    );
    return AppCard(
      padding: EdgeInsets.zero,
      // The rows' ink needs a Material above the card's fill.
      child: Material(
        type: MaterialType.transparency,
        clipBehavior: Clip.antiAlias,
        borderRadius: AppRadius.brXl,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final (i, child) in children.indexed) ...[
              if (i > 0) line,
              child,
            ],
          ],
        ),
      ),
    );
  }
}

/// Icon, title, optional note and trailing value; at least 64pt tall.
class StakingRow extends StatelessWidget {
  const StakingRow({
    super.key,
    this.icon,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  final IconData? icon;
  final Widget? leading;
  final String title;
  final Widget? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 64),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.space8,
            vertical: AppSpacing.space6,
          ),
          child: Row(
            children: [
              leading ??
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: c.brandSubtle,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, size: 20, color: c.brandOnTint),
                  ),
              SizedBox(width: AppSpacing.space6),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTypography.headline.copyWith(
                        color: c.textPrimary,
                      ),
                    ),
                    ?subtitle,
                  ],
                ),
              ),
              if (trailing != null) ...[
                SizedBox(width: AppSpacing.space4),
                trailing!,
              ],
              if (onTap != null)
                Icon(Icons.chevron_right, size: 20, color: c.textTertiary),
            ],
          ),
        ),
      ),
    );
  }
}

/// Placeholder rows with the size of [StakingRow].
class StakingSkeleton extends StatelessWidget {
  const StakingSkeleton({super.key, this.rows = 2});

  final int rows;

  @override
  Widget build(BuildContext context) {
    final fill = AppColorTokens.of(context).disabledBg;
    Widget bar(double width) => Container(
      width: width,
      height: 12,
      decoration: BoxDecoration(color: fill, borderRadius: AppRadius.brSm),
    );
    return Semantics(
      label: S.of(context).g_key_stake_updating,
      child: StakingGroup(
        children: [
          for (var i = 0; i < rows; i++)
            Padding(
              padding: EdgeInsets.all(AppSpacing.space6),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: fill,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: AppSpacing.space6),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        bar(120),
                        SizedBox(height: AppSpacing.space4),
                        bar(80),
                      ],
                    ),
                  ),
                  bar(56),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
