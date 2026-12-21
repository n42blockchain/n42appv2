import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_security_verification.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Show the spending permission before opening the existing authentication flow.
Future<bool> confirmDexApproval(
  BuildContext context, {
  required String tokenSymbol,
  required String tokenAddress,
  required String spender,
  required String chain,
  required String amountLabel,
}) async {
  final s = S.of(context);
  final c = AppColorTokens.of(context);
  final consent = await showDialog<bool>(
    context: context,
    builder: (context) => AppDialog(
      title: s.g_key_dex_approve_required(tokenSymbol),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$amountLabel $tokenSymbol · $chain',
              style: AppTypography.body.copyWith(color: c.textPrimary),
            ),
            SizedBox(height: AppSpacing.space8),
            Text(
              s.g_audit_approval_token,
              style: AppTypography.bodySm.copyWith(color: c.textSubtitle),
            ),
            SelectableText(
              tokenAddress,
              style: AppTypography.bodySm.copyWith(color: c.textPrimary),
            ),
            SizedBox(height: AppSpacing.space8),
            Text(
              s.g_audit_approval_spender,
              style: AppTypography.bodySm.copyWith(color: c.textSubtitle),
            ),
            SelectableText(
              spender,
              style: AppTypography.bodySm.copyWith(color: c.textPrimary),
            ),
          ],
        ),
      ),
      confirmText: s.g_key_78,
      cancelText: s.g_key_79,
      onConfirm: () => Navigator.pop(context, true),
      onCancel: () => Navigator.pop(context, false),
    ),
  );
  if (!context.mounted || consent != true) return false;
  return await Navigator.push<bool>(
        context,
        MaterialPageRoute(builder: (_) => WalletSecurityVerification()),
      ) ==
      true;
}
