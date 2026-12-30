part of 'aa_home_page.dart';

/// UI builder widgets for [_AAHomePageState].
extension _AAHomePageWidgets on _AAHomePageState {
  /// Benefits first: what a smart account gives you, before any term.
  Widget buildBenefits() {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(s.g_key_aa_smart_accounts),
        SectionGroup(
          children: [
            SectionRow(
              icon: Icons.local_gas_station_outlined,
              title: s.g_key_aa_benefit_gas_title,
              subtitle: s.g_key_aa_benefit_gas_desc,
            ),
            SectionRow(
              icon: Icons.layers_outlined,
              title: s.g_key_aa_benefit_batch_title,
              subtitle: s.g_key_aa_benefit_batch_desc,
            ),
            SectionRow(
              icon: Icons.people_outline,
              title: s.g_key_aa_benefit_recovery_title,
              subtitle: s.g_key_aa_benefit_recovery_desc,
            ),
          ],
        ),
      ],
    );
  }

  Widget buildActions() {
    final s = S.of(context);
    return SectionGroup(
      children: [
        _buildActionRow(
          icon: Icons.arrow_upward_rounded,
          title: s.g_key_48,
          subtitle: s.g_key_aa_send_desc,
          open: navigateToSend,
        ),
        _buildActionRow(
          icon: Icons.layers_outlined,
          title: s.g_key_aa_batch,
          subtitle: s.g_key_aa_batch_desc,
          open: navigateToBatchTransaction,
        ),
        _buildActionRow(
          icon: Icons.key_outlined,
          title: s.g_key_aa_session_keys,
          subtitle: s.g_key_aa_session_keys_desc,
          open: navigateToSessionKeys,
        ),
      ],
    );
  }

  Widget _buildActionRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required void Function(SmartAccount account) open,
  }) {
    final enabled = _hasOwnerAddress && accounts.isNotEmpty;
    return SectionRow(
      icon: icon,
      title: title,
      subtitle: subtitle,
      enabled: enabled,
      onTap: enabled
          ? () => open(accounts.first)
          : () => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  _hasOwnerAddress
                      ? S.of(context).g_key_aa_create_first
                      : S.of(context).g_key_bridge_chain_not_supported,
                ),
              ),
            ),
    );
  }

  Widget buildAccountsSection() {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          s.g_key_aa_my_accounts,
          trailing: accounts.isEmpty
              ? null
              : AppButton(
                  label: s.g_key_aa_view_all,
                  onPressed: navigateToAccountList,
                  variant: AppButtonVariant.text,
                  expand: false,
                ),
        ),
        if (!_hasOwnerAddress)
          SectionNote(s.g_key_bridge_chain_not_supported)
        else if (accounts.isEmpty)
          buildEmptyState()
        else
          SectionGroup(
            children: [
              for (final account in accounts.take(3))
                SmartAccountCard(
                  account: account,
                  onTap: () => navigateToAccountDetail(account),
                ),
            ],
          ),
      ],
    );
  }

  Widget buildEmptyState() {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final steps = [
      s.g_key_aa_onboard_step1,
      s.g_key_aa_onboard_step2,
      s.g_key_aa_onboard_step3,
    ];
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            s.g_key_aa_no_accounts,
            style: AppTypography.headline.copyWith(color: c.textPrimary),
          ),
          for (final (i, step) in steps.indexed)
            Padding(
              padding: EdgeInsets.only(top: AppSpacing.space4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${i + 1}',
                    style: AppTypography.subheadline.copyWith(
                      fontWeight: FontWeight.w600,
                      color: c.brandOnTint,
                    ),
                  ),
                  SizedBox(width: AppSpacing.space6),
                  Expanded(
                    child: Text(
                      step,
                      style: AppTypography.subheadline.copyWith(
                        color: c.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
