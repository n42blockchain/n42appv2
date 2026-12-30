// Copyright 2021-2026 N42 Inc. All rights reserved.
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

import 'session_key_models.dart';

/// Displays the three permission preset cards for [CreateSessionKeySheet].
///
/// Each card shows the preset's icon, title, risk badge and capability bullets.
/// Tapping a card calls [onChanged] and resets the risk confirmation state.
class SessionKeyPresetCards extends StatelessWidget {
  final SessionKeyPermission selected;
  final void Function(SessionKeyPermission) onChanged;

  const SessionKeyPresetCards({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  static ({String label, Color riskColor}) _presetInfo(
    BuildContext context,
    SessionKeyPermission preset,
  ) => switch (preset) {
    SessionKeyPermission.transfer => (
      label: S.of(context).g_key_aa_session_preset_transfer,
      riskColor: AppColorTokens.of(context).success,
    ),
    SessionKeyPermission.contractCall => (
      label: S.of(context).g_key_aa_session_preset_contract,
      riskColor: AppColorTokens.of(context).warning,
    ),
    SessionKeyPermission.full => (
      label: S.of(context).g_key_aa_session_preset_full,
      riskColor: AppColorTokens.of(context).danger,
    ),
    SessionKeyPermission.approve => (
      label: S.of(context).g_key_aa_approve,
      riskColor: AppColorTokens.of(context).warning,
    ),
  };

  @override
  Widget build(BuildContext context) {
    final gap = SizedBox(height: AppSpacing.space4);
    final s = S.of(context);

    return Column(
      children: [
        _PresetCard(
          preset: SessionKeyPermission.transfer,
          selected: selected,
          onChanged: onChanged,
          riskLabel: s.g_key_aa_session_risk_low,
          can: [s.g_key_aa_session_transfer_can],
          cannot: [s.g_key_aa_session_preset_contract],
          presetInfo: _presetInfo(context, SessionKeyPermission.transfer),
        ),
        gap,
        _PresetCard(
          preset: SessionKeyPermission.contractCall,
          selected: selected,
          onChanged: onChanged,
          riskLabel: s.g_key_aa_session_risk_medium,
          can: [s.g_key_aa_session_contract_can],
          cannot: [s.g_key_aa_session_transfer_can],
          presetInfo: _presetInfo(context, SessionKeyPermission.contractCall),
        ),
        gap,
        _PresetCard(
          preset: SessionKeyPermission.full,
          selected: selected,
          onChanged: onChanged,
          riskLabel: s.g_key_aa_session_risk_high,
          can: [s.g_key_aa_session_full_warning],
          cannot: const [],
          isHighRisk: true,
          presetInfo: _presetInfo(context, SessionKeyPermission.full),
        ),
      ],
    );
  }
}

class _PresetCard extends StatelessWidget {
  final SessionKeyPermission preset;
  final SessionKeyPermission selected;
  final void Function(SessionKeyPermission) onChanged;
  final String riskLabel;
  final List<String> can;
  final List<String> cannot;
  final bool isHighRisk;
  final ({String label, Color riskColor}) presetInfo;

  const _PresetCard({
    required this.preset,
    required this.selected,
    required this.onChanged,
    required this.riskLabel,
    required this.can,
    required this.cannot,
    required this.presetInfo,
    this.isHighRisk = false,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = selected == preset;

    return AppCard(
      onTap: () => onChanged(preset),
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context, isSelected),
          SizedBox(height: AppSpacing.space4),
          ...can.map(
            (c) => _bullet(
              context,
              c,
              Icons.check_circle_outline,
              AppColorTokens.of(context).success,
            ),
          ),
          ...cannot.map(
            (c) => _bullet(
              context,
              c,
              Icons.remove_circle_outline,
              AppColorTokens.of(context).danger,
            ),
          ),
          if (isHighRisk) _buildHighRiskWarning(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isSelected) {
    return Row(
      children: [
        SectionIcon(
          sessionKeyPermissionIcon(preset),
          tone: isHighRisk ? AppColorTokens.of(context).danger : null,
        ),
        SizedBox(width: AppSpacing.space4),
        Expanded(
          child: Text(
            presetInfo.label,
            style: AppTypography.headline.copyWith(
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
        ),
        AppBadge(
          label: riskLabel,
          tone: switch (preset) {
            SessionKeyPermission.transfer => AppBadgeTone.success,
            SessionKeyPermission.contractCall ||
            SessionKeyPermission.approve => AppBadgeTone.warning,
            SessionKeyPermission.full => AppBadgeTone.danger,
          },
        ),
        SizedBox(width: AppSpacing.space2),
        SizedBox.square(
          dimension: 24,
          child: isSelected
              ? Icon(
                  Icons.check_circle,
                  color: AppColorTokens.of(context).brandOnTint,
                )
              : null,
        ),
      ],
    );
  }

  Widget _buildHighRiskWarning(BuildContext context) => Padding(
    padding: EdgeInsets.only(top: AppSpacing.space4),
    child: SectionNote(
      S.of(context).g_key_aa_session_risk_warning,
      tone: AppColorTokens.of(context).danger,
      icon: Icons.warning_amber,
    ),
  );

  Widget _bullet(
    BuildContext context,
    String text,
    IconData icon,
    Color color,
  ) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: color),
          SizedBox(width: AppSpacing.space2),
          Expanded(
            child: Text(
              text,
              style: AppTypography.footnote.copyWith(
                color: AppColorTokens.of(context).textSubtitle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
