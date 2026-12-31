// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:n42_wallet/features/wallet/services/ens_registration_service.dart';
import 'package:n42_wallet/features/wallet/widgets/ens/ens_price_card.dart';

/// ENS 搜索结果区域
///
/// 根据搜索状态展示：初始引导、搜索中、错误、可用、不可用
class EnsSearchResultView extends StatelessWidget {
  final String searchQuery;
  final bool isSearching;
  final bool isLoadingPrice;
  final EnsAvailabilityResult? availabilityResult;
  final EnsPrice? priceInfo;
  final int selectedYears;
  final ValueChanged<int> onYearsChanged;
  final ValueChanged<String> onSuggestionTap;
  final VoidCallback onRetry;
  final VoidCallback? onRegisterTap;

  const EnsSearchResultView({
    super.key,
    required this.searchQuery,
    required this.isSearching,
    required this.isLoadingPrice,
    required this.availabilityResult,
    required this.priceInfo,
    required this.selectedYears,
    required this.onYearsChanged,
    required this.onSuggestionTap,
    required this.onRetry,
    required this.onRegisterTap,
  });

  /// Shorthand for theme color lookup to reduce repetitive boilerplate.
  Color _themeColor(BuildContext context, String key) =>
      AppColorTokens.resolve(context, key);

  @override
  Widget build(BuildContext context) {
    if (searchQuery.isEmpty || searchQuery.length < 3) {
      return _buildInitialState(context);
    }
    if (isSearching) {
      return _buildSearchingState(context);
    }
    if (availabilityResult == null) {
      return _buildInitialState(context);
    }
    if (availabilityResult!.error != null) {
      return _buildErrorState(context);
    }
    if (availabilityResult!.isAvailable) {
      return _buildAvailableState(context);
    }
    return _buildUnavailableState(context);
  }

  Widget _buildInitialState(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        children: [
          SizedBox(height: AppSpacing.space16),
          AppEmptyState(
            icon: Icons.search_rounded,
            title: S.of(context).g_key_ens_search_prompt,
            message: S.of(context).g_key_ens_min_length,
          ),
          SizedBox(height: AppSpacing.space12),
          _buildSuggestions(context),
        ],
      ),
    );
  }

  Widget _buildSuggestions(BuildContext context) {
    // Web3 / N42 ecosystem oriented suggestions as search starters
    final suggestions = [
      'n42user',
      'web3',
      'builder',
      'trader',
      'hodler',
      'degen',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).g_key_ens_suggestions,
          style: AppTypography.bodySm.copyWith(
            fontWeight: FontWeight.w600,
            color: _themeColor(context, AppThemeKeys.mainTextColor.name),
          ),
        ),
        SizedBox(height: AppSpacing.space4),
        Wrap(
          spacing: AppSpacing.space2,
          runSpacing: AppSpacing.space2,
          children: suggestions.map((name) {
            return AppFilterChip(
              label: '$name.eth',
              selected: false,
              onSelected: (_) => onSuggestionTap(name),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildSearchingState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          SizedBox(height: AppSpacing.space6),
          Text(
            S.of(context).g_key_ens_checking,
            style: AppTypography.bodySm.copyWith(
              color: _themeColor(
                context,
                AppThemeKeys.itemSubtitleTextColor.name,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context) {
    return AppEmptyState(
      icon: Icons.error_outline,
      title: S.of(context).g_key_error_14,
      action: AppButton(
        label: S.of(context).g_swap_key_6,
        variant: AppButtonVariant.text,
        expand: false,
        onPressed: onRetry,
      ),
    );
  }

  Widget _buildAvailableState(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(AppSpacing.space8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildAvailabilityCard(context, isAvailable: true),
                SizedBox(height: AppSpacing.space12),
                _buildYearsSelector(context),
                SizedBox(height: AppSpacing.space12),
                if (isLoadingPrice)
                  AppCard(
                    padding: EdgeInsets.symmetric(vertical: 64),
                    child: const Center(child: CircularProgressIndicator()),
                  )
                else if (priceInfo != null)
                  EnsPriceCard(price: priceInfo!)
                else
                  AppCard(
                    padding: EdgeInsets.zero,
                    child: AppEmptyState(
                      icon: Icons.cloud_off_outlined,
                      title: S.of(context).g_key_error_14,
                      action: AppButton(
                        label: S.of(context).g_swap_key_6,
                        icon: Icons.refresh,
                        variant: AppButtonVariant.secondary,
                        expand: false,
                        onPressed: onRetry,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        PageActionBar(
          child: AppButton(
            label: S.of(context).g_key_ens_register_now,
            onPressed: onRegisterTap,
          ),
        ),
      ],
    );
  }

  Widget _buildUnavailableState(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildAvailabilityCard(context, isAvailable: false),
          SizedBox(height: AppSpacing.space6),
          if (availabilityResult!.ownerAddress != null ||
              availabilityResult!.expiresAt != null)
            _buildUnavailableDetails(context),
          SizedBox(height: AppSpacing.space6),
          Text(
            S.of(context).g_key_ens_try_another,
            style: AppTypography.bodySm.copyWith(
              color: _themeColor(
                context,
                AppThemeKeys.itemSubtitleTextColor.name,
              ),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildAvailabilityCard(
    BuildContext context, {
    required bool isAvailable,
  }) {
    final c = AppColorTokens.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$searchQuery.eth',
          style: AppTypography.displayLg.copyWith(color: c.textPrimary),
        ),
        SizedBox(height: AppSpacing.space4),
        AppBadge(
          label: isAvailable
              ? S.of(context).g_key_ens_available
              : S.of(context).g_key_ens_unavailable,
          tone: isAvailable ? AppBadgeTone.success : AppBadgeTone.danger,
          icon: isAvailable ? Icons.check_circle : Icons.cancel,
        ),
      ],
    );
  }

  Widget _buildUnavailableDetails(BuildContext context) {
    return SectionGroup(
      indent: AppSpacing.space8,
      children: [
        if (availabilityResult!.ownerAddress != null)
          FactRow(
            label: S.of(context).g_key_ens_owner,
            value: _shortenAddress(availabilityResult!.ownerAddress!),
          ),
        if (availabilityResult!.expiresAt != null)
          FactRow(
            label: S.of(context).g_key_ens_expires,
            value: _formatDate(availabilityResult!.expiresAt!),
          ),
      ],
    );
  }

  Widget _buildYearsSelector(BuildContext context) {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(s.g_key_ens_registration_period),
        Wrap(
          spacing: AppSpacing.space4,
          runSpacing: AppSpacing.space4,
          children: [
            for (final years in const [1, 2, 3, 5])
              AppFilterChip(
                label:
                    '$years ${years == 1 ? s.g_key_ens_year : s.g_key_ens_years}',
                selected: selectedYears == years,
                onSelected: (_) => onYearsChanged(years),
              ),
          ],
        ),
      ],
    );
  }

  String _shortenAddress(String address) {
    if (address.length <= 12) return address;
    return '${address.substring(0, 6)}...${address.substring(address.length - 4)}';
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
