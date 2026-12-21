part of 'aa_home_page.dart';

/// UI builder widgets for [_AAHomePageState].
///
/// Extracted from the main file to keep each file under 500 lines.
/// All methods here are private extensions of [_AAHomePageState].
extension _AAHomePageWidgets on _AAHomePageState {
  Color _mainTextColor() => AppColorTokens.of(context).textPrimary;

  Color _subtitleTextColor() => AppColorTokens.of(context).textSubtitle;

  Widget buildHeaderCard() {
    final c = AppColorTokens.of(context);
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _iconBox(
                c.brand,
                Icon(
                  Icons.account_balance_wallet,
                  size: AppSpacing.space8,
                  color: c.brand,
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      S.of(context).g_key_aa_smart_accounts,
                      style: AppTypography.headline.copyWith(
                        fontWeight: FontWeight.w600,
                        color: _mainTextColor(),
                      ),
                    ),
                    SizedBox(height: AppSpacing.space2),
                    Text(
                      S.of(context).g_key_aa_description,
                      style: AppTypography.caption.copyWith(
                        color: _subtitleTextColor(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space4),
          buildBenefitCard(
            Icons.local_gas_station_outlined,
            S.of(context).g_key_aa_benefit_gas_title,
            S.of(context).g_key_aa_benefit_gas_desc,
            c.info,
          ),
          buildBenefitCard(
            Icons.layers_outlined,
            S.of(context).g_key_aa_benefit_batch_title,
            S.of(context).g_key_aa_benefit_batch_desc,
            c.warning,
          ),
          buildBenefitCard(
            Icons.people_outline,
            S.of(context).g_key_aa_benefit_recovery_title,
            S.of(context).g_key_aa_benefit_recovery_desc,
            c.success,
          ),
        ],
      ),
    );
  }

  Widget buildBenefitCard(
    IconData icon,
    String title,
    String desc,
    Color color,
  ) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _iconBox(color, Icon(icon, size: AppSpacing.space6, color: color)),
          SizedBox(width: AppSpacing.space2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.caption.copyWith(
                    fontWeight: FontWeight.w600,
                    color: _mainTextColor(),
                  ),
                ),
                SizedBox(height: 1.0),
                Text(
                  desc,
                  style: AppTypography.caption.copyWith(
                    color: _subtitleTextColor(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildFeatureCards() {
    final canUseAa = _hasOwnerAddress;
    final c = AppColorTokens.of(context);

    return Row(
      children: [
        Expanded(
          child: buildFeatureCard(
            icon: Icons.send,
            title: S.of(context).g_key_48,
            subtitle: S.of(context).g_key_aa_send_desc,
            color: c.info,
            onTap: canUseAa && accounts.isNotEmpty
                ? () => navigateToSend(accounts.first)
                : null,
            disabledHint: canUseAa
                ? S.of(context).g_key_aa_create_first
                : S.of(context).g_key_bridge_chain_not_supported,
          ),
        ),
        SizedBox(width: AppSpacing.space4),
        Expanded(
          child: buildFeatureCard(
            icon: Icons.layers,
            title: S.of(context).g_key_aa_batch,
            subtitle: S.of(context).g_key_aa_batch_desc,
            color: c.warning,
            onTap: canUseAa && accounts.isNotEmpty
                ? () => navigateToBatchTransaction(accounts.first)
                : null,
            disabledHint: canUseAa
                ? S.of(context).g_key_aa_create_first
                : S.of(context).g_key_bridge_chain_not_supported,
          ),
        ),
      ],
    );
  }

  Widget buildAdvancedFeatures() {
    final canUseAa = _hasOwnerAddress;
    final c = AppColorTokens.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).g_key_advanced_features,
          style: AppTypography.bodySm.copyWith(
            fontWeight: FontWeight.w600,
            color: _mainTextColor(),
          ),
        ),
        SizedBox(height: AppSpacing.space4),
        buildFeatureCard(
          icon: Icons.key,
          title: S.of(context).g_key_aa_session_keys,
          subtitle: S.of(context).g_key_aa_session_keys_desc,
          color: c.brand,
          onTap: canUseAa && accounts.isNotEmpty
              ? () => navigateToSessionKeys(accounts.first)
              : null,
          disabledHint: canUseAa
              ? S.of(context).g_key_aa_create_first
              : S.of(context).g_key_bridge_chain_not_supported,
        ),
      ],
    );
  }

  Widget buildFeatureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    VoidCallback? onTap,
    String? disabledHint,
  }) {
    final isDisabled = onTap == null;

    return AppCard(
      onTap: () {
        if (!isDisabled) {
          onTap();
          return;
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(disabledHint ?? S.of(context).g_key_aa_create_first),
          ),
        );
      },
      padding: EdgeInsets.all(AppSpacing.space4),
      child: Opacity(
        opacity: isDisabled ? 0.5 : 1.0,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _iconBox(color, Icon(icon, size: AppSpacing.space6, color: color)),
            SizedBox(height: AppSpacing.space4),
            Text(
              title,
              style: AppTypography.bodyStrong.copyWith(color: _mainTextColor()),
            ),
            SizedBox(height: AppSpacing.space2),
            Text(
              subtitle,
              style: AppTypography.caption.copyWith(
                color: _subtitleTextColor(),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildAccountsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                S.of(context).g_key_aa_my_accounts,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.headline.copyWith(
                  fontWeight: FontWeight.w600,
                  color: _mainTextColor(),
                ),
              ),
            ),
            if (accounts.isNotEmpty)
              AppButton(
                label: S.of(context).g_key_aa_view_all,
                onPressed: navigateToAccountList,
                variant: AppButtonVariant.text,
                expand: false,
              ),
          ],
        ),
        SizedBox(height: AppSpacing.space4),
        if (!_hasOwnerAddress)
          buildUnsupportedState()
        else if (accounts.isEmpty)
          buildEmptyState()
        else
          buildAccountsList(),
      ],
    );
  }

  Widget buildUnsupportedState() {
    final c = AppColorTokens.of(context);
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space6),
      child: Row(
        children: [
          _iconBox(
            c.warning,
            Icon(Icons.info_outline, size: AppSpacing.space6, color: c.warning),
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              S.of(context).g_key_bridge_chain_not_supported,
              style: AppTypography.caption.copyWith(
                color: _subtitleTextColor(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildEmptyState() {
    final steps = [
      S.of(context).g_key_aa_onboard_step1,
      S.of(context).g_key_aa_onboard_step2,
      S.of(context).g_key_aa_onboard_step3,
    ];

    final c = AppColorTokens.of(context);
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_key_aa_no_accounts,
            style: AppTypography.bodyStrong.copyWith(color: _mainTextColor()),
          ),
          SizedBox(height: AppSpacing.space4),
          for (var i = 0; i < steps.length; i++)
            Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.space2),
              child: Row(
                children: [
                  Container(
                    width: AppSpacing.space6,
                    height: AppSpacing.space6,
                    decoration: BoxDecoration(
                      color: c.brand.withAlpha(30),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${i + 1}',
                        style: AppTypography.captionSm.copyWith(
                          fontWeight: FontWeight.w600,
                          color: c.brandOnTintAt(0.12),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: AppSpacing.space4),
                  Expanded(
                    child: Text(
                      steps[i],
                      style: AppTypography.caption.copyWith(
                        color: _subtitleTextColor(),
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

  Widget buildAccountsList() {
    final displayAccounts = accounts.take(3).toList();

    return Column(
      children: [
        for (final account in displayAccounts)
          Padding(
            padding: EdgeInsets.only(bottom: AppSpacing.space2),
            child: SmartAccountCard(
              account: account,
              onTap: () => navigateToAccountDetail(account),
            ),
          ),
      ],
    );
  }

  /// Builds a rounded tinted icon tile used in benefit cards and feature cards.
  Widget _iconBox(Color color, Widget child) {
    return Container(
      width: AppSpacing.space6,
      height: AppSpacing.space6,
      decoration: BoxDecoration(
        color: color.withAlpha(25),
        borderRadius: AppRadius.brMd,
      ),
      child: Center(child: child),
    );
  }
}
