part of 'personal_setting.dart';

extension on _PersonalSettingState {
  Widget buildAvatar() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space12),
      child: ClipOval(
        child: SizedBox.square(
          dimension: 80,
          child: ImageNetWork(
            imageUrl: userInfo?.image ?? "",
            placeholder: "assets/img/person_def_1.png",
          ),
        ),
      ),
    );
  }

  /// Label above the value: addresses and ids need the full row width.
  Widget _buildField(
    String label,
    String? value, {
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    final c = AppColorTokens.of(context);
    final row = Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space6,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTypography.footnote.copyWith(
                    color: c.textSecondary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  (value ?? '').isEmpty ? '—' : value!,
                  style: AppTypography.body.copyWith(color: c.textPrimary),
                ),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
    if (onTap == null) return row;
    return Material(
      type: MaterialType.transparency,
      child: InkWell(onTap: onTap, borderRadius: AppRadius.brXl, child: row),
    );
  }

  Widget buildInviteCodeRow() {
    final c = AppColorTokens.of(context);
    return _buildField(
      S.of(context).g_referral_invite_code,
      userInfo?.inviteCode,
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const SettingShare()),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // No compact density: it shrank the hit area to 40pt.
          IconButton(
            tooltip: S.of(context).g_key_119,
            onPressed: () {
              Clipboard.setData(
                ClipboardData(text: userInfo?.inviteCode ?? ''),
              );
              ToastUtils.showSuccess(S.of(context).copy);
            },
            icon: Icon(Icons.copy, color: c.brand, size: 18.0),
          ),
          Icon(Icons.chevron_right_rounded, color: c.textTertiary, size: 20.0),
        ],
      ),
    );
  }

  Widget buildEnsRow() {
    return _buildField(
      S.of(context).g_key_ens_name,
      _ensName,
      trailing: _ensLoading
          ? const SizedBox.square(
              dimension: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : null,
    );
  }
}
