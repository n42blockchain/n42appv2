// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import 'session_key_models.dart';
import 'session_key_sheets.dart';

// ════════════════════════════════════════════════════════════════════════════
// Session key card widget
// ════════════════════════════════════════════════════════════════════════════

/// A card that renders a single [SessionKeyData] entry.
///
/// Pass [showActions] = true (Active tab) to reveal Details / Revoke buttons.
/// [onRevoke] fires when the user confirms the revoke action from the dialog.
class SessionKeyCard extends StatelessWidget {
  final SessionKeyData keyData;
  final bool showActions;
  final VoidCallback? onRevoke;

  const SessionKeyCard({
    super.key,
    required this.keyData,
    required this.showActions,
    this.onRevoke,
  });

  // ── Public build ──────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final permColor = sessionKeyPermissionColor(context, keyData.permission);

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      child: AppCard(
        padding: EdgeInsets.all(AppSpacing.space4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context, permColor),
            SizedBox(height: AppSpacing.space4),
            _buildAddressRow(context),
            SizedBox(height: AppSpacing.space4),
            _buildChipsRow(context, permColor),
            if (keyData.spendingLimit != null && keyData.isActive) ...[
              SizedBox(height: AppSpacing.space4),
              _buildSpendingProgress(context),
            ],
            if (showActions && keyData.isActive) ...[
              SizedBox(height: AppSpacing.space4),
              _buildActionButtons(context),
            ],
          ],
        ),
      ),
    );
  }

  // ── Private section builders ──────────────────────────────────────────────

  Widget _buildHeader(BuildContext context, Color permColor) {
    return Row(
      children: [
        _buildDappIcon(permColor),
        SizedBox(width: AppSpacing.space4),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                keyData.label,
                style: AppTypography.body.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColorTokens.of(context).textPrimary,
                ),
              ),
              if (keyData.dappName != null)
                Text(
                  keyData.dappName!,
                  style: AppTypography.caption.copyWith(
                    color: AppColorTokens.of(context).textSubtitle,
                  ),
                ),
            ],
          ),
        ),
        _buildStatusChip(context),
      ],
    );
  }

  Widget _buildDappIcon(Color permColor) {
    return Container(
      width: AppSpacing.space12,
      height: AppSpacing.space12,
      decoration: BoxDecoration(
        color: permColor.withAlpha(25),
        borderRadius: AppRadius.brMd,
      ),
      child: keyData.dappIcon != null
          ? ClipRRect(
              borderRadius: AppRadius.brMd,
              child: Image.network(
                keyData.dappIcon!,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Icon(
                  sessionKeyPermissionIcon(keyData.permission),
                  size: 14.0,
                  color: permColor,
                ),
              ),
            )
          : Icon(
              sessionKeyPermissionIcon(keyData.permission),
              size: 14.0,
              color: permColor,
            ),
    );
  }

  Widget _buildStatusChip(BuildContext context) {
    return AppBadge(
      label: sessionKeyStatusLabel(context, keyData.status),
      tone: switch (keyData.status) {
        SessionKeyStatus.active => AppBadgeTone.success,
        SessionKeyStatus.expired => AppBadgeTone.warning,
        SessionKeyStatus.revoked => AppBadgeTone.danger,
      },
    );
  }

  Widget _buildAddressRow(BuildContext context) {
    final subtitleColor = AppColorTokens.of(context).textSubtitle;
    return AppTapArea(
      borderRadius: AppRadius.brSm,
      onTap: () {
        Clipboard.setData(ClipboardData(text: keyData.keyAddress));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(S.of(context).copy),
            duration: const Duration(seconds: 1),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space2,
        ),
        decoration: BoxDecoration(
          color: AppColorTokens.of(context).bgBase,
          borderRadius: AppRadius.brSm,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.key, size: AppSpacing.space4, color: subtitleColor),
            SizedBox(width: AppSpacing.space2),
            Text(
              keyData.shortAddress,
              style: AppTypography.caption.copyWith(
                fontFamily: 'monospace',
                color: AppColorTokens.of(context).textPrimary,
              ),
            ),
            SizedBox(width: AppSpacing.space2),
            Icon(Icons.copy, size: AppSpacing.space4, color: subtitleColor),
          ],
        ),
      ),
    );
  }

  Widget _buildChipsRow(BuildContext context, Color permColor) {
    return Wrap(
      spacing: AppSpacing.space2,
      runSpacing: AppSpacing.space2,
      children: [
        _buildChip(
          context,
          Icons.security,
          sessionKeyPermissionLabel(context, keyData.permission),
          permColor,
        ),
        _buildChip(
          context,
          Icons.swap_horiz,
          '${keyData.transactionCount ?? 0} txns',
          null,
        ),
        if (keyData.isActive)
          _buildChip(
            context,
            Icons.timer,
            sessionKeyFormatRemainingTime(keyData.remainingTime),
            keyData.remainingTime.inDays < 3
                ? AppColorTokens.of(context).warning
                : null,
          ),
        if (keyData.spendingLimit != null && keyData.spendingToken != null)
          _buildChip(
            context,
            Icons.account_balance_wallet,
            '≤ ${sessionKeyFormatBigInt(keyData.spendingLimit!, 18)} ${keyData.spendingToken}',
            null,
          ),
      ],
    );
  }

  Widget _buildChip(
    BuildContext context,
    IconData icon,
    String label,
    Color? color,
  ) {
    final c = AppColorTokens.of(context);
    final chipColor = color ?? c.textSubtitle;
    final foreground = color == null
        ? chipColor
        : c.textOnTintOf(chipColor, alpha: 0.12);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space2,
        vertical: AppSpacing.space2,
      ),
      decoration: BoxDecoration(
        color: chipColor.withValues(alpha: 0.12),
        borderRadius: AppRadius.brPill,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: AppSpacing.space4, color: foreground),
          SizedBox(width: AppSpacing.space2),
          Text(
            label,
            style: AppTypography.captionSm.copyWith(color: foreground),
          ),
        ],
      ),
    );
  }

  Widget _buildSpendingProgress(BuildContext context) {
    final pct = keyData.usagePercentage;
    final c = AppColorTokens.of(context);
    final color = pct > 0.8 ? c.warning : c.success;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                S.of(context).g_key_aa_spending_limit,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.caption.copyWith(
                  color: AppColorTokens.of(context).textSubtitle,
                ),
              ),
            ),
            Text(
              '${(pct * 100).toStringAsFixed(1)}%',
              style: AppTypography.caption.copyWith(
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.space2),
        ClipRRect(
          borderRadius: AppRadius.brSm,
          child: LinearProgressIndicator(
            value: pct,
            backgroundColor: c.textTertiary.withAlpha(30),
            valueColor: AlwaysStoppedAnimation(color),
            minHeight: AppSpacing.space2,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    final s = S.of(context);
    return Row(
      children: [
        Expanded(
          child: AppButton(
            label: s.g_key_aa_details,
            icon: Icons.info_outline,
            variant: AppButtonVariant.text,
            onPressed: () => showAppSheet(
              context,
              builder: (_) => KeyDetailsSheet(keyData: keyData),
            ),
          ),
        ),
        SizedBox(width: AppSpacing.space4),
        Expanded(
          child: AppButton(
            label: s.g_key_aa_revoke,
            icon: Icons.block,
            variant: AppButtonVariant.danger,
            onPressed: () => _confirmRevoke(context),
          ),
        ),
      ],
    );
  }

  Future<void> _confirmRevoke(BuildContext context) async {
    final s = S.of(context);
    final confirmed = await AppDialog.confirm(
      context,
      title: s.g_key_aa_revoke_session,
      message: s.g_key_aa_revoke_confirm,
      confirmText: s.g_key_aa_revoke,
      cancelText: s.g_key_79,
      danger: true,
    );
    if (confirmed) onRevoke?.call();
  }
}

// ════════════════════════════════════════════════════════════════════════════
// Shared helper functions (used by card and page)
// ════════════════════════════════════════════════════════════════════════════

/// Maps [SessionKeyStatus] to a display colour.
Color sessionKeyStatusColor(BuildContext context, SessionKeyStatus status) {
  final c = AppColorTokens.of(context);
  return switch (status) {
    SessionKeyStatus.active => c.success,
    SessionKeyStatus.expired => c.warning,
    SessionKeyStatus.revoked => c.danger,
  };
}

/// Returns a localised label for [status].
String sessionKeyStatusLabel(BuildContext context, SessionKeyStatus status) =>
    switch (status) {
      SessionKeyStatus.active => S.of(context).g_key_aa_active,
      SessionKeyStatus.expired => S.of(context).g_key_aa_expired,
      SessionKeyStatus.revoked => S.of(context).g_key_aa_revoked_status,
    };

/// Returns a localised label for [permission].
String sessionKeyPermissionLabel(
  BuildContext context,
  SessionKeyPermission permission,
) => switch (permission) {
  SessionKeyPermission.transfer =>
    S.of(context).g_key_aa_session_preset_transfer,
  SessionKeyPermission.approve => S.of(context).g_key_aa_approve,
  SessionKeyPermission.contractCall =>
    S.of(context).g_key_aa_session_preset_contract,
  SessionKeyPermission.full => S.of(context).g_key_aa_session_preset_full,
};

/// Returns a compact human-readable string for [d] (e.g. "3d", "5h", "12m").
String sessionKeyFormatRemainingTime(Duration d) {
  if (d.inDays > 0) return '${d.inDays}d';
  if (d.inHours > 0) return '${d.inHours}h';
  if (d.inMinutes > 0) return '${d.inMinutes}m';
  return 'expired';
}

/// Formats a [BigInt] wei amount with [decimals] precision into a
/// human-readable string (e.g. "1.5", "100").
final _trailingZeros = RegExp(r'0+$');

String sessionKeyFormatBigInt(BigInt value, int decimals) {
  if (value == BigInt.zero) return '0';
  final pow = BigInt.from(10).pow(decimals);
  final whole = value ~/ pow;
  final frac = (value % pow).toString().padLeft(decimals, '0');
  final trimmed = frac.replaceAll(_trailingZeros, '');
  return trimmed.isEmpty ? whole.toString() : '$whole.$trimmed';
}
