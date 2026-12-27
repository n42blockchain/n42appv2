// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/staking/models/staking_models.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';

/// 验证者排序方式
enum ValidatorSortBy { apy, commission, totalStaked, name }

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

  // ── Theme color helpers ───────────────────────────────────────────────
  Color _itemBgColor() => AppColorTokens.of(context).bgSurface;
  Color _mainTextColor() => AppColorTokens.of(context).textPrimary;
  Color _subtitleColor() => AppColorTokens.of(context).textSubtitle;
  Color _blueColor() => AppColorTokens.of(context).brand;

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
                          index + 1,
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
    return Container(
      margin: EdgeInsets.all(AppSpacing.space8),
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
      decoration: BoxDecoration(
        color: _itemBgColor(),
        borderRadius: AppRadius.brMd,
      ),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: S.of(context).g_key_stake_search_validator,
          hintStyle: TextStyle(
            color: AppThemeUtils.getColorByKey(
              context,
              AppThemeKeys.textFieldHintColor.name,
            ),
          ),
          border: InputBorder.none,
          prefixIcon: Icon(Icons.search, color: _subtitleColor()),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  tooltip: S.of(context).g_a11y_clear_search,
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    _filterValidators('');
                  },
                )
              : null,
        ),
        onChanged: _filterValidators,
      ),
    );
  }

  Widget _buildSortBar(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      child: Wrap(
        spacing: ScreenUtil().setWidth(8),
        runSpacing: ScreenUtil().setWidth(8),
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(
            S.of(context).g_key_stake_sort_by,
            style: AppTypography.caption.copyWith(color: _subtitleColor()),
          ),
          _buildSortChip(
            context,
            S.of(context).g_key_stake_apy,
            ValidatorSortBy.apy,
          ),
          _buildSortChip(
            context,
            S.of(context).g_key_stake_commission,
            ValidatorSortBy.commission,
          ),
          _buildSortChip(
            context,
            S.of(context).g_key_stake_staked,
            ValidatorSortBy.totalStaked,
          ),
        ],
      ),
    );
  }

  Widget _buildSortChip(
    BuildContext context,
    String label,
    ValidatorSortBy sortBy,
  ) {
    final isSelected = _sortBy == sortBy;

    // 44pt hit area (with ripple) around the unchanged ~24pt chip.
    return AppTapArea(
      onTap: () => _changeSortBy(sortBy),
      borderRadius: AppRadius.brMd,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space2,
        ),
        decoration: BoxDecoration(
          // brandFill keeps the white label at >= 4.5:1.
          color: isSelected
              ? AppColorTokens.of(context).brandFill
              : _itemBgColor(),
          borderRadius: AppRadius.brMd,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: AppTypography.caption.copyWith(
                color: isSelected ? Colors.white : _mainTextColor(),
              ),
            ),
            if (isSelected) ...[
              SizedBox(width: AppSpacing.space2),
              Icon(
                _sortAscending ? Icons.arrow_upward : Icons.arrow_downward,
                size: ScreenUtil().setWidth(20),
                color: Colors.white,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final color = _subtitleColor();
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off, size: ScreenUtil().setWidth(80), color: color),
          SizedBox(height: AppSpacing.space4),
          Text(
            S.of(context).g_key_stake_no_validators,
            style: AppTypography.body.copyWith(color: color),
          ),
        ],
      ),
    );
  }

  Widget _buildValidatorItem(
    BuildContext context,
    Validator validator,
    bool isSelected,
    int rank,
  ) {
    final blue = _blueColor();
    final textColor = _mainTextColor();
    final logoSize = ScreenUtil().setWidth(48);

    return Padding(
      padding: EdgeInsets.only(bottom: ScreenUtil().setWidth(12)),
      child: InkWell(
        onTap: () => Navigator.pop(context, validator),
        borderRadius: AppRadius.brMd,
        // Ink paints the fill on the Material so the ripple stays visible.
        child: Ink(
          padding: EdgeInsets.all(AppSpacing.space4),
          decoration: BoxDecoration(
            color: _itemBgColor(),
            borderRadius: AppRadius.brMd,
            border: isSelected ? Border.all(color: blue, width: 2) : null,
          ),
          child: Row(
            children: [
              // 排名
              Container(
                width: ScreenUtil().setWidth(40),
                height: ScreenUtil().setWidth(40),
                decoration: BoxDecoration(
                  color: rank <= 3 ? _getRankColor(rank) : blue.withAlpha(50),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '$rank',
                    style: AppTypography.caption.copyWith(
                      fontWeight: FontWeight.w600,
                      color: rank <= 3 ? Colors.white : textColor,
                    ),
                  ),
                ),
              ),

              SizedBox(width: AppSpacing.space4),

              // 验证者 Logo
              ClipRRect(
                borderRadius: AppRadius.brLg,
                child: validator.logoUri.isNotEmpty
                    ? Image.network(
                        validator.logoUri,
                        width: logoSize,
                        height: logoSize,
                        // Decode at display size, not the full-resolution logo.
                        cacheWidth:
                            (logoSize * MediaQuery.devicePixelRatioOf(context))
                                .round(),
                        cacheHeight:
                            (logoSize * MediaQuery.devicePixelRatioOf(context))
                                .round(),
                        errorBuilder: (_, _, _) =>
                            _buildDefaultValidatorLogo(context, validator),
                      )
                    : _buildDefaultValidatorLogo(context, validator),
              ),

              SizedBox(width: AppSpacing.space4),

              // 验证者信息
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            validator.name,
                            style: AppTypography.body.copyWith(
                              fontWeight: FontWeight.w600,
                              color: textColor,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (validator.isActive)
                          Container(
                            width: ScreenUtil().setWidth(12),
                            height: ScreenUtil().setWidth(12),
                            decoration: BoxDecoration(
                              color: AppColorTokens.of(context).success,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.space2),
                    Text(
                      shortenStakingAddress(validator.address),
                      style: AppTypography.caption.copyWith(
                        color: _subtitleColor(),
                      ),
                    ),
                    SizedBox(height: AppSpacing.space2),
                    Row(
                      children: [
                        _buildInfoChip(
                          context,
                          'APY',
                          '${validator.apy.toStringAsFixed(1)}%',
                          AppColorTokens.of(context).success,
                        ),
                        SizedBox(width: AppSpacing.space2),
                        _buildInfoChip(
                          context,
                          'Fee',
                          '${validator.commission.toStringAsFixed(1)}%',
                          AppColorTokens.of(context).warning,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // 选中标记
              if (isSelected)
                Icon(
                  Icons.check_circle,
                  color: blue,
                  size: ScreenUtil().setWidth(36),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDefaultValidatorLogo(BuildContext context, Validator validator) {
    final size = ScreenUtil().setWidth(48);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: _blueColor(), shape: BoxShape.circle),
      child: Center(
        child: Text(
          validator.name.substring(0, 1).toUpperCase(),
          style: AppTypography.caption.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(
    BuildContext context,
    String label,
    String value,
    Color color,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space2,
        vertical: AppSpacing.space2,
      ),
      decoration: BoxDecoration(
        color: color.withAlpha(20),
        borderRadius: AppRadius.brSm,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: AppTypography.captionSm.copyWith(
              fontWeight: FontWeight.w400,
              color: _subtitleColor(),
            ),
          ),
          SizedBox(width: AppSpacing.space2),
          Text(
            value,
            style: AppTypography.captionSm.copyWith(
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  static const _rankColors = {
    1: Color(0xFFFFD700), // Gold
    2: Color(0xFFBEBEBE), // Silver
    3: Color(0xFFCD7F32), // Bronze
  };

  Color _getRankColor(int rank) =>
      _rankColors[rank] ?? AppColorTokens.of(context).textTertiary;
}
