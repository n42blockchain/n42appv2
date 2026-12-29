// ignore_for_file: invalid_use_of_protected_member
part of 'security_setting.dart';

// ── Security setting widget components ───────────────────────────────────────

extension on _SecuritySettingState {
  Widget buildSectionTitle(String title, {IconData? icon}) {
    final colors = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.only(
        top: AppSpacing.space4,
        bottom: AppSpacing.space2,
      ),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 18, color: colors.brand),
            SizedBox(width: AppSpacing.space2),
          ],
          Expanded(
            child: Text(
              title,
              style: AppTypography.headline.copyWith(color: colors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tileDivider() => Divider(
    height: 1,
    thickness: 1,
    indent: AppSpacing.space8,
    endIndent: AppSpacing.space8,
    color: AppColorTokens.of(context).border,
  );

  Widget _statusBadge(bool active) {
    final colors = AppColorTokens.of(context);
    final s = S.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space2, vertical: 2),
      decoration: BoxDecoration(
        color: active
            ? colors.brandSubtle
            : colors.disabledBg.withValues(alpha: 0.5),
        borderRadius: AppRadius.brPill,
      ),
      child: Text(
        active ? s.g_security_status_on : s.g_security_status_off,
        style: AppTypography.captionSm.copyWith(
          color: active ? colors.brandOnTint : colors.textSubtitle,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  /// A leading-icon tile with a theme-aware switch, status badge and an
  /// explicit explanation whenever the switch is unavailable.
  Widget buildSettingTile({
    required IconData icon,
    required String title,
    String? subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    bool enabled = true,
    String? hint,
    VoidCallback? hintAction,
    bool showStatus = true,
    Key? switchKey,
    Widget? extra,
  }) {
    final colors = AppColorTokens.of(context);
    final titleColor = enabled ? colors.textPrimary : colors.textSubtitle;
    final iconColor = value && enabled
        ? colors.brandOnTint
        : colors.textSubtitle;

    return MergeSemantics(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space2,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: value && enabled
                        ? colors.brandSubtle
                        : colors.disabledBg.withValues(alpha: 0.4),
                    borderRadius: AppRadius.brMd,
                  ),
                  child: Icon(icon, size: 20, color: iconColor),
                ),
                SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTypography.bodyStrong.copyWith(
                          color: titleColor,
                        ),
                      ),
                      if (subtitle != null) ...[
                        SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: AppTypography.caption.copyWith(
                            color: colors.textSubtitle,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (showStatus) ...[
                  SizedBox(width: AppSpacing.space2),
                  _statusBadge(value),
                  SizedBox(width: AppSpacing.space2),
                ],
                Switch.adaptive(
                  key: switchKey,
                  activeTrackColor: colors.brandFill,
                  value: value,
                  onChanged: enabled ? onChanged : null,
                ),
              ],
            ),
            if (hint != null)
              Padding(
                padding: EdgeInsets.only(
                  left: 56,
                  right: AppSpacing.space2,
                  top: AppSpacing.space2,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        hint,
                        style: AppTypography.caption.copyWith(
                          color: colors.danger,
                        ),
                      ),
                    ),
                    if (hintAction != null)
                      AppButton(
                        label: S.of(context).g_face_5,
                        variant: AppButtonVariant.text,
                        expand: false,
                        onPressed: hintAction,
                      ),
                  ],
                ),
              ),
            if (extra != null)
              Padding(
                padding: EdgeInsets.only(
                  left: 56,
                  right: AppSpacing.space2,
                  top: AppSpacing.space2,
                ),
                child: extra,
              ),
          ],
        ),
      ),
    );
  }

  Widget buildNavigationWidget({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final colors = AppColorTokens.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: AppRadius.brMd,
        onTap: onTap,
        child: Padding(
          padding: AppSpacing.cardInset,
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: colors.brandSubtle,
                  borderRadius: AppRadius.brMd,
                ),
                child: Icon(icon, size: 20, color: colors.brand),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.bodyStrong.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.caption.copyWith(
                        color: colors.textSubtitle,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Icon(
                Icons.chevron_right_rounded,
                color: colors.textSubtitle,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Compact overview of active protections with per-item status chips.
  Widget buildProtectionOverview() {
    final colors = AppColorTokens.of(context);
    final s = S.of(context);
    final items = <(String, bool)>[
      (s.g_lock_key1, securityMap['face'] == true),
      (s.g_lock_key16, securityMap['gesture'] == true),
      (s.g_google_auth_key1, securityMap['google'] == true),
      (s.g_security_phishing_title, _phishingEnabled),
      (s.g_security_auto_lock_setting_title, _autoLockEnabled),
    ];
    final activeCount = items.where((item) => item.$2).length;

    return AppCard(
      padding: AppSpacing.cardInset,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: activeCount == items.length
                      ? colors.brandSubtle
                      : colors.warning.withValues(alpha: 0.12),
                  borderRadius: AppRadius.brPill,
                ),
                child: Icon(
                  activeCount == items.length
                      ? Icons.verified_user_outlined
                      : Icons.shield_outlined,
                  size: 22,
                  color: activeCount == items.length
                      ? colors.brand
                      : colors.warning,
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$activeCount / ${items.length}',
                      style: AppTypography.headline.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      s.g_security_overview_title,
                      style: AppTypography.caption.copyWith(
                        color: colors.textSubtitle,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space4),
          Wrap(
            spacing: AppSpacing.space2,
            runSpacing: AppSpacing.space2,
            children: items
                .map(
                  (item) => Semantics(
                    label:
                        '${item.$1}: ${item.$2 ? s.g_security_status_on : s.g_security_status_off}',
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.space2,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: item.$2
                            ? colors.brandSubtle
                            : colors.disabledBg.withValues(alpha: 0.35),
                        borderRadius: AppRadius.brSm,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            item.$2
                                ? Icons.check_circle_rounded
                                : Icons.radio_button_unchecked_rounded,
                            size: 12,
                            color: item.$2
                                ? colors.brandOnTint
                                : colors.textSubtitle,
                          ),
                          SizedBox(width: 4),
                          Text(
                            item.$1,
                            style: AppTypography.caption.copyWith(
                              color: item.$2
                                  ? colors.brandOnTint
                                  : colors.textSubtitle,
                              fontWeight: item.$2
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
