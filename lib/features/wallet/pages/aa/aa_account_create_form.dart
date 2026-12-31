part of 'aa_account_create_page.dart';

/// Form state and UI widgets mixin for [_AAAccountCreatePageState].
///
/// Holds all mutable form state fields and builds the individual
/// form sections: label input, chain selector, type selector,
/// preview address, info banner, and create button.
///
/// Requires [_AAAccountCreateHelpersMixin] to be applied first so that
/// _getTypeDescription
/// is accessible within widget builders.
mixin _AAAccountCreateFormMixin on _AAAccountCreateHelpersMixin {
  final TextEditingController labelController = TextEditingController();

  SmartAccountType selectedType = SmartAccountType.simpleAccount;
  String selectedChain = 'ETH';
  String? previewAddress;
  bool isCalculating = false;
  bool isCreating = false;
  String? addressError;

  // ── Section builders ───────────────────────────────────────────────────────

  Widget _buildLabelInput() {
    return AppTextField(
      controller: labelController,
      label: S.of(context).g_key_aa_account_name,
      hint: S.of(context).g_key_aa_account_name_hint,
    );
  }

  Widget _buildChainSelector() {
    final chains = AAConfig.supportedChains.toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(S.of(context).g_key_aa_select_chain),
        Wrap(
          spacing: AppSpacing.space4,
          runSpacing: AppSpacing.space4,
          children: chains.map((chain) {
            return AppFilterChip(
              label: chain,
              selected: selectedChain == chain,
              onSelected: (_) =>
                  (this as _AAAccountCreatePageState)._onChainChanged(chain),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildTypeSelector() {
    const types = [
      SmartAccountType.simpleAccount,
      SmartAccountType.simple7702Account,
      SmartAccountType.safe,
      SmartAccountType.biconomy,
      SmartAccountType.kernel,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(S.of(context).g_key_aa_account_type),
        SectionGroup(children: types.map(_buildTypeOption).toList()),
      ],
    );
  }

  Widget _buildTypeOption(SmartAccountType type) {
    final isSelected = selectedType == type;
    final isAvailable =
        type == SmartAccountType.simpleAccount ||
        type == SmartAccountType.simple7702Account ||
        type == SmartAccountType.safe ||
        type == SmartAccountType.biconomy;
    final s = S.of(context);
    return Semantics(
      selected: isSelected,
      child: SectionRow(
        icon: smartAccountTypeIcon(type),
        title: type.displayName,
        subtitle: _getTypeDescription(type),
        enabled: isAvailable,
        onTap: isAvailable
            ? () => (this as _AAAccountCreatePageState)._onTypeChanged(type)
            : null,
        trailing: isAvailable
            ? SizedBox.square(
                dimension: 24,
                child: isSelected
                    ? Icon(
                        Icons.check_circle,
                        color: AppColorTokens.of(context).brandOnTint,
                      )
                    : null,
              )
            : AppBadge(
                label: s.g_key_aa_coming_soon,
                tone: AppBadgeTone.neutral,
              ),
      ),
    );
  }

  Widget _buildPreviewSection() {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(s.g_key_aa_preview_address),
        AppCard(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPreviewAddressContent(),
              SizedBox(height: AppSpacing.space4),
              Text(
                selectedType.isEIP7702
                    ? s.g_key_aa_eip7702_desc
                    : s.g_key_aa_counterfactual_note,
                style: AppTypography.footnote.copyWith(
                  color: AppColorTokens.of(context).textSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPreviewAddressContent() {
    final subtitleColor = AppColorTokens.of(context).textSecondary;
    final accentColor = AppColorTokens.of(context).brandOnTint;

    if (isCalculating) {
      return Row(
        children: [
          SizedBox(
            width: 20,
            height: 20,
            child: const CircularProgressIndicator(strokeWidth: 2),
          ),
          SizedBox(width: AppSpacing.space4),
          Flexible(
            child: Text(
              S.of(context).g_key_aa_address_calculating,
              style: AppTypography.subheadline.copyWith(color: subtitleColor),
            ),
          ),
        ],
      );
    }

    if (addressError != null) {
      return Row(
        children: [
          Icon(
            Icons.error_outline,
            size: 20,
            color: AppColorTokens.of(context).danger,
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              addressError!,
              style: AppTypography.subheadline.copyWith(
                color: AppColorTokens.of(context).danger,
              ),
            ),
          ),
          AppButton(
            label: S.of(context).g_key_aa_retry,
            onPressed:
                (this as _AAAccountCreatePageState)._calculatePreviewAddress,
            variant: AppButtonVariant.text,
            expand: false,
          ),
        ],
      );
    }

    if (previewAddress != null) {
      return Row(
        children: [
          Expanded(
            child: Text(
              previewAddress!,
              style: AppTypography.subheadline.copyWith(
                color: AppColorTokens.of(context).textPrimary,
              ),
            ),
          ),
          IconButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: previewAddress!));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(S.of(context).g_key_119),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            tooltip: S.of(context).g_key_119,
            icon: Icon(Icons.copy, size: 20, color: accentColor),
          ),
        ],
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildInfoSection() => SectionNote(
    selectedType.isEIP7702
        ? S.of(context).g_key_aa_eip7702_desc
        : S.of(context).g_key_aa_deployment_note,
  );

  Widget _buildCreateButton() {
    final canCreate = previewAddress != null && !isCalculating;
    return AppButton(
      label: S.of(context).g_key_aa_create_account,
      onPressed: (isCreating || !canCreate)
          ? null
          : (this as _AAAccountCreatePageState)._createAccount,
      loading: isCreating,
    );
  }
}
