part of 'ens_home_page.dart';

/// UI widget build methods for [_EnsHomePageState].
///
/// Depends on [_EnsHomeLogicMixin] for all shared state and business methods.
mixin _EnsHomeWidgetsMixin on _EnsHomeLogicMixin {
  Widget buildHeader() {
    final c = AppColorTokens.of(context);
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: c.brandSubtle,
            borderRadius: AppRadius.brLg,
          ),
          child: FittedBox(
            child: Text(
              'ENS',
              style: AppTypography.subheadline.copyWith(
                fontWeight: FontWeight.w600,
                color: c.brandOnTint,
              ),
            ),
          ),
        ),
        SizedBox(width: AppSpacing.space6),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                S.of(context).g_key_ens_service,
                style: AppTypography.headline.copyWith(color: c.textPrimary),
              ),
              Text(
                S.of(context).g_key_ens_description,
                style: AppTypography.subheadline.copyWith(
                  color: c.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildQuickActions() {
    return SectionGroup(
      children: [
        SectionRow(
          icon: Icons.autorenew_rounded,
          title: S.of(context).g_key_ens_renew,
          subtitle: S.of(context).g_key_ens_renew_desc,
          onTap: _hasWalletAddress ? openDashboard : _showUnsupportedSnack,
        ),
        SectionRow(
          icon: Icons.language,
          title: 'Ethereum · .eth',
          subtitle: 'app.ens.domains',
          trailing: Icon(
            Icons.open_in_new,
            size: 20,
            color: AppColorTokens.of(context).textTertiary,
          ),
          onTap: openDashboard,
        ),
      ],
    );
  }

  Widget buildOwnedNamesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          S.of(context).g_key_ens_my_domains,
          trailing: ownedNames.isEmpty
              ? null
              : Text(
                  '${ownedNames.length}',
                  style: AppTypography.subheadline.copyWith(
                    color: AppColorTokens.of(context).textSecondary,
                  ),
                ),
        ),
        // A refresh keeps the names already on screen.
        if (isLoading && ownedNames.isEmpty)
          const SectionSkeleton()
        else if (errorMessage != null)
          _buildErrorState()
        else if (ownedNames.isEmpty)
          _buildEmptyState()
        else
          _buildOwnedNamesList(),
      ],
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
          variant: AppButtonVariant.secondary,
          expand: false,
          onPressed: canManageEns ? navigateToSearch : _showUnsupportedSnack,
        ),
      ),
    );
  }

  Widget _buildOwnedNamesList() => SectionGroup(
    children: [
      for (final ens in ownedNames)
        EnsOwnedListItem(ownedEns: ens, onTap: () => navigateToManagement(ens)),
    ],
  );
}
