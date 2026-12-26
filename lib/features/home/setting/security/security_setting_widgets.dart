// ignore_for_file: invalid_use_of_protected_member
part of 'security_setting.dart';

// ── Security setting widget components ───────────────────────────────────────

extension on _SecuritySettingState {
  Widget buildSectionTitle(String title) => Padding(
    padding: EdgeInsets.fromLTRB(
      AppSpacing.space8,
      0,
      AppSpacing.space8,
      AppSpacing.space4,
    ),
    child: Text(
      title,
      style: AppTypography.footnote.copyWith(
        color: AppColorTokens.of(context).textSecondary,
      ),
    ),
  );

  Widget buildDivider() => Divider(
    height: 1,
    thickness: 0.5,
    indent: AppSpacing.space8,
    endIndent: AppSpacing.space8,
    color: AppColorTokens.of(context).border,
  );

  Widget _icon(IconData icon) {
    final c = AppColorTokens.of(context);
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(color: c.brandSubtle, shape: BoxShape.circle),
      child: Icon(icon, size: 20, color: c.brandOnTint),
    );
  }

  Widget _texts(String title, String subtitle, {bool enabled = true}) {
    final c = AppColorTokens.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTypography.body.copyWith(
            color: enabled ? c.textPrimary : c.textSecondary,
          ),
        ),
        Text(
          subtitle,
          style: AppTypography.footnote.copyWith(color: c.textSecondary),
        ),
      ],
    );
  }

  Widget buildNavigationWidget({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        borderRadius: AppRadius.brXl,
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: Row(
            spacing: AppSpacing.space6,
            children: [
              _icon(icon),
              Expanded(child: _texts(title, subtitle)),
              Icon(
                Icons.chevron_right_rounded,
                color: AppColorTokens.of(context).textTertiary,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildOpenWidget(
    String title,
    String subtitle,
    bool value,
    Function valueChange, {
    required IconData icon,
    bool enabled = true,
    Key? switchKey,
  }) {
    return Padding(
      padding: EdgeInsets.all(AppSpacing.space8),
      // Merge so screen readers announce the title with the switch state.
      child: MergeSemantics(
        child: Row(
          spacing: AppSpacing.space6,
          children: [
            _icon(icon),
            Expanded(child: _texts(title, subtitle, enabled: enabled)),
            Switch.adaptive(
              key: switchKey,
              activeTrackColor: AppColorTokens.of(context).brandFill,
              value: value,
              onChanged: enabled ? (v) => valueChange(v) : null,
            ),
          ],
        ),
      ),
    );
  }

  /// A follow-up action for the setting above it, with the reason if any.
  Widget buildFollowUp({
    String? message,
    required String label,
    required VoidCallback onPressed,
  }) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        0,
        AppSpacing.space4,
        AppSpacing.space4,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (message != null)
            Text(
              message,
              style: AppTypography.footnote.copyWith(
                color: c.textOnTintOf(c.danger),
              ),
            ),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: AppButton(
              label: label,
              variant: AppButtonVariant.text,
              expand: false,
              onPressed: onPressed,
            ),
          ),
        ],
      ),
    );
  }

  /// Same card layout as the page, without any of its values.
  Widget buildSkeleton() {
    final color = AppColorTokens.of(context).disabledBg;
    Widget bar(double width) => Container(
      width: width,
      height: 12,
      decoration: BoxDecoration(color: color, borderRadius: AppRadius.brSm),
    );
    Widget card(int rows) => AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          for (var i = 0; i < rows; i++)
            Padding(
              padding: EdgeInsets.all(AppSpacing.space8),
              child: Row(
                spacing: AppSpacing.space6,
                children: [
                  CircleAvatar(radius: 20, backgroundColor: color),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: AppSpacing.space4,
                    children: [bar(120), bar(200)],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
    return Semantics(
      label: S.of(context).g_key_106,
      child: Column(spacing: AppSpacing.space12, children: [card(1), card(3)]),
    );
  }
}
