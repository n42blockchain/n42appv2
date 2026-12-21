part of 'ens_home_page.dart';

/// UI widget build methods for [_EnsHomePageState].
///
/// Depends on [_EnsHomeLogicMixin] for all shared state and business methods.
mixin _EnsHomeWidgetsMixin on _EnsHomeLogicMixin {
  /// Shorthand for theme color lookup to reduce repetitive boilerplate.
  Color _themeColor(String key) => AppColorTokens.resolve(context, key);

  Widget buildHeaderCard() {
    final c = AppColorTokens.of(context);
    return AppCard(
      child: Row(
        children: [
          Container(
            width: AppSpacing.space8,
            height: AppSpacing.space8,
            decoration: BoxDecoration(
              color: c.brandSubtle,
              borderRadius: AppRadius.brMd,
            ),
            child: Center(
              child: Text(
                'ENS',
                style: AppTypography.caption.copyWith(
                  fontWeight: FontWeight.w600,
                  color: c.brandOnTint,
                ),
              ),
            ),
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S.of(context).g_key_ens_service,
                  style: AppTypography.headline.copyWith(
                    fontWeight: FontWeight.w600,
                    color: c.textPrimary,
                  ),
                ),
                SizedBox(height: AppSpacing.space2),
                Text(
                  S.of(context).g_key_ens_description,
                  style: AppTypography.caption.copyWith(color: c.textSubtitle),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildQuickActions() {
    final canManageEns = _hasWalletAddress;
    final c = AppColorTokens.of(context);
    return Row(
      children: [
        Expanded(
          child: _buildActionCard(
            icon: Icons.search_rounded,
            title: S.of(context).g_key_ens_search,
            subtitle: S.of(context).g_key_ens_search_desc,
            color: c.brand,
            onTap: canManageEns ? navigateToSearch : _showUnsupportedSnack,
          ),
        ),
        SizedBox(width: AppSpacing.space4),
        Expanded(
          child: _buildActionCard(
            icon: Icons.autorenew_rounded,
            title: S.of(context).g_key_ens_renew,
            subtitle: S.of(context).g_key_ens_renew_desc,
            color: c.success,
            onTap: () {
              if (!canManageEns) {
                _showUnsupportedSnack();
                return;
              }
              openDashboard();
            },
          ),
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    final c = AppColorTokens.of(context);
    final iconColor = c.textOnTintOf(color, alpha: 0.12);
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: AppSpacing.space16,
            height: AppSpacing.space16,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: AppRadius.brMd,
            ),
            child: Icon(icon, size: 20, color: iconColor),
          ),
          SizedBox(height: AppSpacing.space4),
          Text(
            title,
            style: AppTypography.body.copyWith(
              fontWeight: FontWeight.w600,
              color: c.textPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.space2),
          Text(
            subtitle,
            style: AppTypography.caption.copyWith(color: c.textSubtitle),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget buildOwnedNamesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                S.of(context).g_key_ens_my_domains,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.body.copyWith(
                  fontWeight: FontWeight.w600,
                  color: _themeColor(AppThemeKeys.mainTextColor.name),
                ),
              ),
            ),
            if (ownedNames.isNotEmpty)
              Text(
                '${ownedNames.length}',
                style: AppTypography.bodySm.copyWith(
                  fontWeight: FontWeight.w600,
                  color: _themeColor(AppThemeKeys.mainBlueColor.name),
                ),
              ),
          ],
        ),
        SizedBox(height: AppSpacing.space4),
        if (isLoading)
          _buildLoadingState()
        else if (errorMessage != null)
          _buildErrorState()
        else if (ownedNames.isEmpty)
          _buildEmptyState()
        else
          _buildOwnedNamesList(),
      ],
    );
  }

  Widget _buildLoadingState() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space16),
      child: const Center(child: CircularProgressIndicator()),
    );
  }

  Widget _buildErrorState() {
    return AppCard(
      padding: EdgeInsets.zero,
      child: AppEmptyState(
        icon: Icons.error_outline,
        title: errorMessage!,
        action: AppButton(
          label: S.of(context).g_swap_key_6,
          variant: AppButtonVariant.text,
          expand: false,
          onPressed: loadOwnedNames,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    final canManageEns = _hasWalletAddress;
    return AppCard(
      padding: EdgeInsets.zero,
      child: AppEmptyState(
        icon: Icons.domain_rounded,
        title: S.of(context).g_key_ens_no_domains,
        message: canManageEns
            ? S.of(context).g_key_ens_get_started
            : S.of(context).g_key_bridge_chain_not_supported,
        action: AppButton(
          label: S.of(context).g_key_ens_search_register,
          icon: Icons.search,
          expand: false,
          onPressed: canManageEns ? navigateToSearch : _showUnsupportedSnack,
        ),
      ),
    );
  }

  Widget _buildOwnedNamesList() {
    return Column(
      children: ownedNames.map((ens) {
        return Padding(
          padding: EdgeInsets.only(bottom: 6.0),
          child: EnsOwnedListItem(
            ownedEns: ens,
            onTap: () => navigateToManagement(ens),
          ),
        );
      }).toList(),
    );
  }
}
