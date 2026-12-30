// Copyright 2021-2026 N42 Inc. All rights reserved.
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

import 'session_key_models.dart';

// ── Step 4: Spending limit ─────────────────────────────────────────────────

/// Amount input + token selector for the spending limit step.
///
/// Rendered only when the transfer preset is selected.
class SessionKeyAmountLimit extends StatelessWidget {
  final TextEditingController amountCtrl;
  final String selectedToken;
  final bool noLimit;
  final void Function(bool?) onNoLimitChanged;
  final void Function(String) onTokenChanged;

  const SessionKeyAmountLimit({
    super.key,
    required this.amountCtrl,
    required this.selectedToken,
    required this.noLimit,
    required this.onNoLimitChanged,
    required this.onTokenChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextField(
          controller: amountCtrl,
          enabled: !noLimit,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          hint: S.of(context).g_key_aa_session_amount_hint,
        ),
        SizedBox(height: AppSpacing.space4),
        _TokenChips(selected: selectedToken, onChanged: onTokenChanged),
        SizedBox(height: AppSpacing.space2),
        Row(
          children: [
            Checkbox(value: noLimit, onChanged: onNoLimitChanged),
            Expanded(
              child: Text(
                S.of(context).g_ui3_approvals_unlimited,
                style: AppTypography.subheadline.copyWith(
                  color: AppColorTokens.of(context).textPrimary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _TokenChips extends StatelessWidget {
  final String selected;
  final void Function(String) onChanged;

  const _TokenChips({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    const tokens = ['ETH', 'USDC', 'USDT'];
    return Wrap(
      spacing: AppSpacing.space4,
      runSpacing: AppSpacing.space4,
      children: [
        for (final t in tokens)
          AppFilterChip(
            label: t,
            selected: selected == t,
            onSelected: (_) => onChanged(t),
          ),
      ],
    );
  }
}

// ── Step 5: Risk summary ───────────────────────────────────────────────────

/// Summarises the current session key configuration before creation.
///
/// Shows DApp name, expiry, permission label, optional spending limit,
/// and a high-risk warning banner when the full preset is selected.
class SessionKeyRiskSummary extends StatelessWidget {
  final SessionKeyPermission preset;
  final String dappLabel;
  final String expiryLabel;
  final String permissionLabel;
  final Color riskColor;
  final String? spendingLimitLine; // null = not shown

  const SessionKeyRiskSummary({
    super.key,
    required this.preset,
    required this.dappLabel,
    required this.expiryLabel,
    required this.permissionLabel,
    required this.riskColor,
    this.spendingLimitLine,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(s.g_key_aa_permission),
        SectionGroup(
          indent: AppSpacing.space8,
          children: [
            FactRow(label: s.g_key_aa_session_dapp_label, value: dappLabel),
            FactRow(label: s.g_key_aa_session_expiry, value: expiryLabel),
            FactRow(
              label: s.g_key_aa_permission,
              value: permissionLabel,
              valueColor: AppColorTokens.of(context).textOnTintOf(riskColor),
            ),
            if (spendingLimitLine != null)
              FactRow(
                label: s.g_key_aa_session_amount_limit,
                value: spendingLimitLine!,
              ),
          ],
        ),
        if (preset == SessionKeyPermission.full) ...[
          SizedBox(height: AppSpacing.space6),
          SectionNote(
            s.g_key_aa_session_risk_warning,
            tone: AppColorTokens.of(context).danger,
            icon: Icons.warning_amber,
          ),
        ],
      ],
    );
  }
}

// ── Risk confirm checkbox ──────────────────────────────────────────────────

/// Checkbox row that the user must tick before creating the session key.
class SessionKeyConfirmCheckbox extends StatelessWidget {
  final bool value;
  final void Function(bool?) onChanged;

  const SessionKeyConfirmCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Checkbox(
          value: value,
          onChanged: onChanged,
          activeColor: AppColorTokens.of(context).brand,
        ),
        Expanded(
          // The label toggles the checkbox; keep it 44pt+ with visible ink.
          child: InkWell(
            onTap: () => onChanged(!value),
            borderRadius: AppRadius.brSm,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: AppTouch.minTarget),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.space6),
                child: Text(
                  S.of(context).g_key_aa_session_confirm_risk,
                  style: AppTypography.subheadline.copyWith(
                    color: AppColorTokens.of(context).textPrimary,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
