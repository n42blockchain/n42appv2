// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/staking/models/staking_models.dart';
import 'package:n42_wallet/features/staking/pages/staking_ui_helpers.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';

/// 验证者排序方式
enum ValidatorSortBy { apy, commission, totalStaked, name }

/// "—" when the rate is unknown (0 is how an unknown rate is stored).
String formatValidatorApy(Validator v) =>
    v.apy > 0 ? '${v.apy.toStringAsFixed(1)}%' : '—';

/// 验证者列表页面
///
/// 用于选择质押的验证者
class ValidatorListPage extends StatefulWidget {
  final StakingProtocol protocol;
  final List<Validator> validators;
  final Validator? selectedValidator;

  const ValidatorListPage({
    super.key,
    required this.protocol,
    required this.validators,
    this.selectedValidator,
  });

  @override
  State<ValidatorListPage> createState() => _ValidatorListPageState();
}

class _ValidatorListPageState extends State<ValidatorListPage> {
  final TextEditingController _searchController = TextEditingController();
  List<Validator> _filteredValidators = [];
  ValidatorSortBy _sortBy = ValidatorSortBy.apy;
  bool _sortAscending = false;

  @override
  void initState() {
    super.initState();
    _filteredValidators = List.from(widget.validators);
    _sortValidators();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterValidators(String query) {
    setState(() {
      final lowerQuery = query.toLowerCase();
      _filteredValidators = query.isEmpty
          ? List.from(widget.validators)
          : widget.validators
                .where(
                  (v) =>
                      v.name.toLowerCase().contains(lowerQuery) ||
                      v.address.toLowerCase().contains(lowerQuery),
                )
                .toList();
      _sortValidators();
    });
  }

  void _sortValidators() {
    _filteredValidators.sort((a, b) {
      final comparison = switch (_sortBy) {
        ValidatorSortBy.apy => a.apy.compareTo(b.apy),
        ValidatorSortBy.commission => a.commission.compareTo(b.commission),
        ValidatorSortBy.totalStaked => a.totalStaked.compareTo(b.totalStaked),
        ValidatorSortBy.name => a.name.compareTo(b.name),
      };
      return _sortAscending ? comparison : -comparison;
    });
  }

  void _changeSortBy(ValidatorSortBy sortBy) {
    setState(() {
      if (_sortBy == sortBy) {
        _sortAscending = !_sortAscending;
      } else {
        _sortBy = sortBy;
        _sortAscending = false;
      }
      _sortValidators();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_stake_select_validator),
      body: SafeArea(
        child: Column(
          children: [
            // 搜索框
            _buildSearchBar(context),

            // 排序栏
            _buildSortBar(context),

            // 验证者列表
            Expanded(
              child: _filteredValidators.isEmpty
                  ? _buildEmptyState(context)
                  : ListView.builder(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.space8,
                      ),
                      itemCount: _filteredValidators.length,
                      itemBuilder: (context, index) {
                        final validator = _filteredValidators[index];
                        final isSelected =
                            validator.address ==
                            widget.selectedValidator?.address;
                        return _buildValidatorItem(
                          context,
                          validator,
                          isSelected,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: AppTextField(
        controller: _searchController,
        hint: S.of(context).g_key_stake_search_validator,
        prefix: const Icon(Icons.search),
        suffix: _searchController.text.isNotEmpty
            ? IconButton(
                tooltip: S.of(context).g_a11y_clear_search,
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                  _filterValidators('');
                },
              )
            : null,
        onChanged: _filterValidators,
      ),
    );
  }

  Widget _buildSortBar(BuildContext context) {
    final s = S.of(context);
    Widget chip(String label, ValidatorSortBy by) => Padding(
      padding: EdgeInsets.only(right: AppSpacing.space4),
      child: Row(
        children: [
          AppFilterChip(
            label: label,
            selected: _sortBy == by,
            onSelected: (_) => _changeSortBy(by),
          ),
          if (_sortBy == by)
            Icon(
              _sortAscending ? Icons.arrow_upward : Icons.arrow_downward,
              size: 16,
              color: AppColorTokens.of(context).textSecondary,
            ),
        ],
      ),
    );
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        0,
        AppSpacing.space4,
        AppSpacing.space4,
      ),
      child: Row(
        children: [
          chip(s.g_key_stake_apy, ValidatorSortBy.apy),
          chip(s.g_key_stake_commission, ValidatorSortBy.commission),
          chip(s.g_key_stake_staked, ValidatorSortBy.totalStaked),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return AppEmptyState(
      icon: Icons.search_off,
      title: S.of(context).g_key_stake_no_validators,
    );
  }

  Widget _buildValidatorItem(
    BuildContext context,
    Validator validator,
    bool isSelected,
  ) {
    final c = AppColorTokens.of(context);
    final note = AppTypography.footnote.copyWith(color: c.textSecondary);
    return Material(
      color: isSelected ? c.brandSubtle : Colors.transparent,
      borderRadius: AppRadius.brXl,
      clipBehavior: Clip.antiAlias,
      child: StakingRow(
        leading: _buildValidatorLogo(context, validator),
        title: validator.name.isEmpty
            ? shortenStakingAddress(validator.address)
            : validator.name,
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(shortenStakingAddress(validator.address), style: note),
            Text(
              '${S.of(context).g_key_stake_commission} ${validator.commission.toStringAsFixed(1)}%',
              style: note,
            ),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  formatValidatorApy(validator),
                  style: AppTypography.headline.copyWith(
                    color: validator.apy > 0
                        ? c.textOnTintOf(c.success, alpha: 0)
                        : c.textSecondary,
                  ),
                ),
                Text(S.of(context).g_key_stake_apy, style: note),
              ],
            ),
            if (isSelected) ...[
              SizedBox(width: AppSpacing.space4),
              Icon(Icons.check_circle, color: c.brandOnTint, size: 20),
            ],
          ],
        ),
        onTap: () => Navigator.pop(context, validator),
      ),
    );
  }

  Widget _buildValidatorLogo(BuildContext context, Validator validator) {
    final c = AppColorTokens.of(context);
    final letter = Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: c.brandSubtle, shape: BoxShape.circle),
      child: Text(
        validator.name.isEmpty
            ? '?'
            : validator.name.characters.first.toUpperCase(),
        style: AppTypography.headline.copyWith(color: c.brandOnTint),
      ),
    );
    if (validator.logoUri.isEmpty) return letter;
    return ClipOval(
      child: Image.network(
        validator.logoUri,
        width: 40,
        height: 40,
        // Decode at display size, not the full-resolution logo.
        cacheWidth: (40 * MediaQuery.devicePixelRatioOf(context)).round(),
        errorBuilder: (_, _, _) => letter,
      ),
    );
  }
}
