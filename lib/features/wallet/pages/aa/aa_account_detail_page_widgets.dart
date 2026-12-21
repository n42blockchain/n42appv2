part of 'aa_account_detail_page.dart';

/// Widget builder mixin for [_AAAccountDetailPageState].
///
/// Builds all UI sections: account card, quick actions, details, and
/// transaction history. Applied after the State base so that [widget],
/// [context], and state fields are accessible.
mixin _AAAccountDetailWidgetsMixin on State<AAAccountDetailPage> {
  // Provided by _AAAccountDetailPageState
  void copyAddress();

  // ─── Theme helpers ──────────────────────────────────────────────────

  Color _themeColor(String key) => AppColorTokens.resolve(context, key);

  Color get _mainText => _themeColor(AppThemeKeys.mainTextColor.name);
  Color get _subText => _themeColor(AppThemeKeys.itemSubtitleTextColor.name);

  // ─── Account Card ─────────────────────────────────────────────────────

  Widget buildAccountCard() {
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space6),
      child: Column(
        children: [
          Row(
            children: [
              _buildAccountIcon(),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.account.displayName,
                      style: AppTypography.headline.copyWith(
                        fontWeight: FontWeight.w600,
                        color: _mainText,
                      ),
                    ),
                    SizedBox(height: AppSpacing.space2),
                    Text(
                      widget.account.type.displayName,
                      style: AppTypography.caption.copyWith(color: _subText),
                    ),
                  ],
                ),
              ),
              DeploymentStatusIndicator(state: widget.account.state),
            ],
          ),
          SizedBox(height: AppSpacing.space4),
          Container(
            padding: EdgeInsets.all(AppSpacing.space4),
            decoration: BoxDecoration(
              color: AppColorTokens.of(context).bgBase,
              borderRadius: AppRadius.brMd,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        S.of(context).g_key_155,
                        style: AppTypography.captionSm.copyWith(
                          color: _subText,
                        ),
                      ),
                      SizedBox(height: AppSpacing.space2),
                      Text(
                        widget.account.address,
                        style: AppTypography.caption.copyWith(
                          fontFamily: 'monospace',
                          color: _mainText,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: S.of(context).g_key_119,
                  onPressed: copyAddress,
                  icon: Icon(
                    Icons.copy,
                    size: AppSpacing.space6,
                    color: AppColorTokens.of(context).brandOnTint,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountIcon() {
    final typeColor = _getAccountTypeColor();

    return Container(
      width: AppSpacing.space16,
      height: AppSpacing.space16,
      decoration: BoxDecoration(
        color: typeColor.withAlpha(30),
        borderRadius: AppRadius.brMd,
      ),
      child: Center(
        child: Icon(_getAccountTypeIcon(), size: 18.0, color: typeColor),
      ),
    );
  }

  // ─── Quick Actions ────────────────────────────────────────────────────

  Widget buildQuickActions({
    required VoidCallback? onSend,
    required VoidCallback onReceive,
    required VoidCallback? onCheckStatus,
    required bool isDeploying,
  }) {
    final c = AppColorTokens.of(context);
    return Row(
      children: [
        Expanded(
          child: _buildActionButton(
            icon: Icons.send,
            label: S.of(context).g_key_48,
            color: c.info,
            onTap: onSend,
          ),
        ),
        SizedBox(width: AppSpacing.space4),
        Expanded(
          child: _buildActionButton(
            icon: Icons.qr_code,
            label: S.of(context).g_key_33,
            color: c.success,
            onTap: onReceive,
          ),
        ),
        SizedBox(width: AppSpacing.space4),
        Expanded(
          child: _buildActionButton(
            icon: Icons.radar,
            label: S.of(context).g_key_aa_check_status,
            color: c.warning,
            onTap: isDeploying ? null : onCheckStatus,
            isLoading: isDeploying,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    VoidCallback? onTap,
    bool isLoading = false,
  }) {
    final isDisabled = onTap == null && !isLoading;
    final effectiveColor = isDisabled
        ? AppColorTokens.of(context).textTertiary
        : color;

    final card = AppCard(
      onTap: isLoading ? null : onTap,
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
      child: Column(
        children: [
          if (isLoading)
            SizedBox(
              width: 14.0,
              height: 14.0,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation(color),
              ),
            )
          else
            Icon(icon, size: AppSpacing.space6, color: effectiveColor),
          SizedBox(height: AppSpacing.space2),
          Text(
            label,
            style: AppTypography.caption.copyWith(
              fontWeight: FontWeight.w500,
              color: isDisabled
                  ? AppColorTokens.of(context).textTertiary
                  : _mainText,
            ),
          ),
        ],
      ),
    );
    return isDisabled ? GestureDetector(onTap: null, child: card) : card;
  }

  // ─── Details Section ──────────────────────────────────────────────────

  Widget buildDetailsSection() {
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_key_aa_account_details,
            style: AppTypography.body.copyWith(
              fontWeight: FontWeight.w600,
              color: _mainText,
            ),
          ),
          SizedBox(height: AppSpacing.space4),
          _buildDetailRow(
            S.of(context).g_key_aa_chain_id,
            widget.account.chainId.toString(),
          ),
          _buildDetailRow(
            S.of(context).g_key_aa_factory,
            _shortenAddress(widget.account.factoryAddress),
          ),
          _buildDetailRow(
            S.of(context).g_key_aa_owner,
            _shortenAddress(widget.account.ownerAddress),
          ),
          _buildDetailRow(
            S.of(context).g_key_aa_created,
            _formatDate(widget.account.createdAt),
          ),
          if (widget.account.lastActivityAt != null)
            _buildDetailRow(
              S.of(context).g_key_aa_last_activity,
              _formatDate(widget.account.lastActivityAt!),
            ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTypography.caption.copyWith(color: _subText)),
          Text(
            value,
            style: AppTypography.caption.copyWith(
              fontWeight: FontWeight.w500,
              color: _mainText,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Transaction History ──────────────────────────────────────────────

  Widget buildTransactionHistory() {
    final explorer = aaAccountExplorer(
      widget.account.chainId,
      widget.account.address,
    );
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  S.of(context).g_key_tran_1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.body.copyWith(
                    fontWeight: FontWeight.w600,
                    color: _mainText,
                  ),
                ),
              ),
              if (explorer.isNotEmpty)
                AppButton(
                  key: const ValueKey('aa_view_history'),
                  label: S.of(context).g_key_196,
                  onPressed: () => InAppBrowser.open(context, explorer),
                  variant: AppButtonVariant.text,
                  expand: false,
                ),
            ],
          ),
          SizedBox(height: AppSpacing.space4),
          AppEmptyState(
            icon: Icons.history,
            title: S.of(context).g_audit_aa_history_external,
          ),
        ],
      ),
    );
  }

  // ─── Helpers ──────────────────────────────────────────────────────────

  Color _getAccountTypeColor() {
    final c = AppColorTokens.of(context);
    return switch (widget.account.type) {
      SmartAccountType.simpleAccount => c.info,
      SmartAccountType.simple7702Account => c.brand,
      SmartAccountType.safe => c.success,
      SmartAccountType.kernel => c.warning,
      SmartAccountType.biconomy => c.danger,
      SmartAccountType.custom => c.textTertiary,
    };
  }

  IconData _getAccountTypeIcon() {
    return switch (widget.account.type) {
      SmartAccountType.simpleAccount => Icons.account_balance_wallet,
      SmartAccountType.simple7702Account => Icons.flash_on,
      SmartAccountType.safe => Icons.security,
      SmartAccountType.kernel => Icons.memory,
      SmartAccountType.biconomy => Icons.auto_awesome,
      SmartAccountType.custom => Icons.code,
    };
  }

  String _shortenAddress(String address) {
    if (address.length <= 16) return address;
    return '${address.substring(0, 8)}...${address.substring(address.length - 6)}';
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
