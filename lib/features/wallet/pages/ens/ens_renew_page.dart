// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:n42_wallet/features/wallet/services/ens_expiry_reminder_service.dart';
import 'package:n42_wallet/features/wallet/services/ens_registration_service.dart';
import 'package:n42_wallet/features/wallet/widgets/ens/ens_price_card.dart';
import 'package:n42_wallet/features/wallet/widgets/ens/ens_renew_success_card.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';

/// ENS 续费页面
class EnsRenewPage extends StatefulWidget {
  /// 已拥有的 ENS 信息
  final OwnedEns ownedEns;

  /// 钱包地址
  final String walletAddress;

  const EnsRenewPage({
    super.key,
    required this.ownedEns,
    required this.walletAddress,
  });

  @override
  State<EnsRenewPage> createState() => _EnsRenewPageState();
}

class _EnsRenewPageState extends State<EnsRenewPage> {
  final EnsRegistrationService _ensService =
      EnsRegistrationServiceProvider.instance;

  Color _color(AppThemeKeys key) => AppColorTokens.resolve(context, key.name);

  int _selectedYears = 1;
  EnsPrice? _priceInfo;
  bool _isLoadingPrice = false;
  bool _isRenewing = false;
  RenewResult? _renewResult;

  @override
  void initState() {
    super.initState();
    _loadPrice();
  }

  Future<void> _loadPrice() async {
    setState(() => _isLoadingPrice = true);
    try {
      final result = await _ensService.getPrice(
        widget.ownedEns.name,
        _selectedYears,
      );

      if (mounted) {
        setState(() {
          _isLoadingPrice = false;
          if (!result.error) {
            _priceInfo = result.data;
          }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoadingPrice = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(S.of(context).g_ui_ens_price_failed),
            backgroundColor: AppColorTokens.of(context).danger,
          ),
        );
      }
    }
  }

  void _onYearsChanged(int years) {
    setState(() => _selectedYears = years);
    _loadPrice();
  }

  Future<void> _executeRenew() async {
    setState(() {
      _isRenewing = true;
      _renewResult = null;
    });
    try {
      final result = await _ensService.renew(
        widget.ownedEns.name,
        _selectedYears,
      );
      if (!mounted) return;

      setState(() {
        _isRenewing = false;
        _renewResult = result.data;
      });

      final data = result.data;
      if (result.error || data == null || !data.success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(data?.error ?? S.of(context).g_key_error_3),
            backgroundColor: AppColorTokens.of(context).danger,
          ),
        );
      } else if (data.newExpiresAt != null) {
        await EnsExpiryReminderService.setReminder(
          widget.ownedEns.name,
          data.newExpiresAt!,
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _isRenewing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(S.of(context).g_ui_ens_renew_failed),
          backgroundColor: AppColorTokens.of(context).danger,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_ens_renew),
      // Keep the whole body clear of display cutouts (iPhone Duo right inset).
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSpacing.space6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 域名信息卡片
              _buildDomainCard(),
              SizedBox(height: AppSpacing.space6),

              // 续费成功后显示结果
              if (_renewResult?.success == true) ...[
                EnsRenewSuccessCard(
                  ensName: widget.ownedEns.name,
                  renewResult: _renewResult!,
                ),
                SizedBox(height: AppSpacing.space6),
              ],

              // 续费期限选择
              if (_renewResult?.success != true) ...[
                _buildYearsSelector(),
                SizedBox(height: AppSpacing.space6),

                // 价格信息
                if (_isLoadingPrice)
                  const Center(child: CircularProgressIndicator())
                else if (_priceInfo != null)
                  EnsPriceCard(price: _priceInfo!),
                SizedBox(height: AppSpacing.space6),

                // 新到期时间预览
                if (_priceInfo != null) _buildExpiryPreview(),
                SizedBox(height: AppSpacing.space8),
              ],

              // 操作按钮
              _buildActionButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDomainCard() {
    final ens = widget.ownedEns;
    final c = AppColorTokens.of(context);
    final (statusColor, statusIcon) = switch ((
      ens.isExpired,
      ens.isExpiringSoon,
    )) {
      (true, _) => (c.danger, Icons.error),
      (_, true) => (c.warning, Icons.warning),
      _ => (c.textSubtitle, Icons.access_time),
    };

    return AppCard(
      child: Column(
        children: [
          Text(
            ens.name,
            style: AppTypography.title.copyWith(
              fontWeight: FontWeight.w600,
              color: _color(AppThemeKeys.mainTextColor),
            ),
          ),
          SizedBox(height: AppSpacing.space4),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(statusIcon, size: AppSpacing.space4, color: statusColor),
              SizedBox(width: AppSpacing.space2),
              Flexible(
                child: Text(
                  ens.isExpired
                      ? S.of(context).g_key_ens_expired
                      : '${S.of(context).g_key_ens_expires}: ${ens.formattedExpiresAt}',
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.caption.copyWith(color: statusColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildYearsSelector() {
    final yearOptions = [1, 2, 3, 5];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).g_key_ens_extend_period,
          style: AppTypography.body.copyWith(
            fontWeight: FontWeight.w600,
            color: _color(AppThemeKeys.mainTextColor),
          ),
        ),
        SizedBox(height: AppSpacing.space4),
        Row(
          children: [
            for (var i = 0; i < yearOptions.length; i++) ...[
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: i == yearOptions.length - 1 ? 0 : AppSpacing.space2,
                  ),
                  child: AppFilterChip(
                    label:
                        '+${yearOptions[i]} ${yearOptions[i] == 1 ? S.of(context).g_key_ens_year : S.of(context).g_key_ens_years}',
                    selected: _selectedYears == yearOptions[i],
                    onSelected: (_) => _onYearsChanged(yearOptions[i]),
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildExpiryPreview() {
    final currentExpiry = widget.ownedEns.expiresAt;
    final newExpiry = currentExpiry.add(Duration(days: _selectedYears * 365));

    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space4),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  S.of(context).g_key_ens_current_expiry,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.caption.copyWith(
                    color: _color(AppThemeKeys.itemSubtitleTextColor),
                  ),
                ),
              ),
              Text(
                _formatDate(currentExpiry),
                style: AppTypography.caption.copyWith(
                  color: _color(AppThemeKeys.mainTextColor),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
            child: Icon(
              Icons.arrow_downward,
              size: AppSpacing.space6,
              color: AppColorTokens.of(context).success,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  S.of(context).g_key_ens_new_expiry,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.caption.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColorTokens.of(context).success,
                  ),
                ),
              ),
              Text(
                _formatDate(newExpiry),
                style: AppTypography.bodySm.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColorTokens.of(context).success,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton() {
    if (_renewResult?.success == true) {
      return AppButton(
        label: S.of(context).g_swap_key_18,
        onPressed: () => Navigator.pop(context, true),
      );
    }

    return AppButton(
      label: S.of(context).g_key_ens_confirm_renew,
      onPressed: _priceInfo != null && !_isRenewing ? _executeRenew : null,
      loading: _isRenewing,
    );
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }
}
