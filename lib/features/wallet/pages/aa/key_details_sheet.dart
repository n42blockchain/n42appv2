// Copyright 2021-2026 N42 Inc. All rights reserved.
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

import 'session_key_models.dart';

/// Read-only bottom sheet that displays all fields of a [SessionKeyData].
class KeyDetailsSheet extends StatelessWidget {
  final SessionKeyData keyData;

  const KeyDetailsSheet({super.key, required this.keyData});

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Padding(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionTitle(s.g_key_aa_session_details),
          SectionGroup(
            indent: AppSpacing.space8,
            children: [
              FactRow(label: s.g_key_aa_label, value: keyData.label),
              FactRow(
                label: s.g_key_aa_permission,
                value: _permLabel(context, keyData.permission),
              ),
              FactRow(
                label: s.g_key_aa_created,
                value: _date(keyData.createdAt),
              ),
              FactRow(
                label: s.g_key_aa_expires,
                value: _date(keyData.expiresAt),
              ),
              FactRow(
                label: s.g_key_aa_transactions,
                value: '${keyData.transactionCount ?? 0}',
              ),
              if (keyData.spendingToken != null &&
                  keyData.spendingLimit != null)
                FactRow(
                  label: s.g_key_aa_spending_limit,
                  value:
                      '${_formatBigInt(keyData.spendingLimit!, 18)} ${keyData.spendingToken}',
                ),
            ],
          ),
        ],
      ),
    );
  }

  String _permLabel(BuildContext context, SessionKeyPermission p) =>
      switch (p) {
        SessionKeyPermission.transfer =>
          S.of(context).g_key_aa_session_preset_transfer,
        SessionKeyPermission.approve => S.of(context).g_key_aa_approve,
        SessionKeyPermission.contractCall =>
          S.of(context).g_key_aa_session_preset_contract,
        SessionKeyPermission.full => S.of(context).g_key_aa_session_preset_full,
      };

  static String _date(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  static final _trailingZeros = RegExp(r'0+$');

  static String _formatBigInt(BigInt value, int decimals) {
    if (value == BigInt.zero) return '0';
    final pow = BigInt.from(10).pow(decimals);
    final whole = value ~/ pow;
    final frac = (value % pow).toString().padLeft(decimals, '0');
    final trimmed = frac.replaceAll(_trailingZeros, '');
    return trimmed.isEmpty ? whole.toString() : '$whole.$trimmed';
  }
}
