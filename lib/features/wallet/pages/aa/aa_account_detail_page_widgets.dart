part of 'aa_account_detail_page.dart';

/// Widget builder mixin for [_AAAccountDetailPageState].
mixin _AAAccountDetailWidgetsMixin on State<AAAccountDetailPage> {
  // Provided by _AAAccountDetailPageState
  void copyAddress();

  Widget buildAccountCard() {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final account = widget.account;
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        children: [
          SectionIcon(smartAccountTypeIcon(account.type), size: 56),
          SizedBox(height: AppSpacing.space4),
          Text(
            account.displayName,
            textAlign: TextAlign.center,
            style: AppTypography.title.copyWith(
              fontWeight: FontWeight.w600,
              color: c.textPrimary,
            ),
          ),
          Text(
            account.type.displayName,
            textAlign: TextAlign.center,
            style: AppTypography.footnote.copyWith(color: c.textSecondary),
          ),
          SizedBox(height: AppSpacing.space4),
          DeploymentStatusIndicator(state: account.state),
          SizedBox(height: AppSpacing.space6),
          Row(
            children: [
              Expanded(
                child: Text(
                  account.address,
                  style: AppTypography.subheadline.copyWith(
                    color: c.textPrimary,
                  ),
                ),
              ),
              IconButton(
                tooltip: s.g_key_119,
                onPressed: copyAddress,
                icon: Icon(Icons.copy, size: 20, color: c.brandOnTint),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildQuickActions({
    required VoidCallback? onSend,
    required VoidCallback onReceive,
    required VoidCallback? onCheckStatus,
    required bool isDeploying,
  }) {
    final s = S.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: RoundAction(
            icon: Icons.arrow_upward_rounded,
            label: s.g_key_48,
            primary: true,
            onTap: onSend,
          ),
        ),
        Expanded(
          child: RoundAction(
            icon: Icons.arrow_downward_rounded,
            label: s.g_key_33,
            onTap: onReceive,
          ),
        ),
        Expanded(
          child: RoundAction(
            icon: Icons.radar,
            label: s.g_key_aa_check_status,
            loading: isDeploying,
            onTap: onCheckStatus,
          ),
        ),
      ],
    );
  }

  Widget buildDetailsSection() {
    final s = S.of(context);
    final account = widget.account;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(s.g_key_aa_account_details),
        SectionGroup(
          indent: AppSpacing.space8,
          children: [
            FactRow(
              label: s.g_key_aa_chain_id,
              value: account.chainId.toString(),
            ),
            FactRow(
              label: s.g_key_aa_factory,
              value: _shortenAddress(account.factoryAddress),
            ),
            FactRow(
              label: s.g_key_aa_owner,
              value: _shortenAddress(account.ownerAddress),
            ),
            FactRow(
              label: s.g_key_aa_created,
              value: _formatDate(account.createdAt),
            ),
            if (account.lastActivityAt != null)
              FactRow(
                label: s.g_key_aa_last_activity,
                value: _formatDate(account.lastActivityAt!),
              ),
          ],
        ),
      ],
    );
  }

  Widget buildTransactionHistory() {
    final s = S.of(context);
    final explorer = aaAccountExplorer(
      widget.account.chainId,
      widget.account.address,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(
          s.g_key_tran_1,
          trailing: explorer.isEmpty
              ? null
              : AppButton(
                  key: const ValueKey('aa_view_history'),
                  label: s.g_key_196,
                  onPressed: () => InAppBrowser.open(context, explorer),
                  variant: AppButtonVariant.text,
                  expand: false,
                ),
        ),
        SectionNote(s.g_audit_aa_history_external, icon: Icons.history),
      ],
    );
  }

  String _shortenAddress(String address) {
    if (address.length <= 16) return address;
    return '${address.substring(0, 8)}...${address.substring(address.length - 6)}';
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
