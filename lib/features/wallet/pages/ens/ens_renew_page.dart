// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import 'package:n42_wallet/generated/l10n.dart';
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

  int _selectedYears = 1;
  EnsPrice? _priceInfo;
  bool _isLoadingPrice = false;
  int _priceRequest = 0;
  bool _isRenewing = false;
  RenewResult? _renewResult;

  @override
  void initState() {
    super.initState();
    _loadPrice();
  }

  Future<void> _loadPrice() async {
    // Only the newest request may answer; the button must never confirm a
    // term with the price of another one.
    final request = ++_priceRequest;
    setState(() {
      _isLoadingPrice = true;
      _priceInfo = null;
    });
    EnsPrice? price;
    try {
      final result = await _ensService.getPrice(
        widget.ownedEns.name,
        _selectedYears,
      );
      if (!result.error) price = result.data;
    } catch (e) {
      AppLogger.w('EnsRenew', 'price failed: $e');
    }
    if (!mounted || request != _priceRequest) return;
    setState(() {
      _isLoadingPrice = false;
      _priceInfo = price;
    });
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
    final s = S.of(context);
    return Scaffold(
      appBar: AppBarWidget(text: s.g_key_ens_renew),
      bottomNavigationBar: PageActionBar(child: _buildActionButton()),
      // Keep the whole body clear of display cutouts (iPhone Duo right inset).
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildDomain(),
              SizedBox(height: AppSpacing.space12),
              if (_renewResult?.success == true)
                EnsRenewSuccessCard(
                  ensName: widget.ownedEns.name,
                  renewResult: _renewResult!,
                )
              else ...[
                _buildYearsSelector(),
                SizedBox(height: AppSpacing.space8),
                _buildExpiryPreview(),
                SizedBox(height: AppSpacing.space12),
                if (_isLoadingPrice)
                  const AppCard(
                    padding: EdgeInsets.symmetric(vertical: 64),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (_priceInfo != null)
                  EnsPriceCard(price: _priceInfo!)
                else
                  AppCard(
                    padding: EdgeInsets.zero,
                    child: AppEmptyState(
                      icon: Icons.cloud_off_outlined,
                      title: s.g_ui_ens_price_failed,
                      action: AppButton(
                        label: s.g_swap_key_6,
                        variant: AppButtonVariant.secondary,
                        expand: false,
                        onPressed: _loadPrice,
                      ),
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDomain() {
    final ens = widget.ownedEns;
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          ens.name,
          style: AppTypography.displayLg.copyWith(color: c.textPrimary),
        ),
        if (ens.isExpired || ens.isExpiringSoon) ...[
          SizedBox(height: AppSpacing.space4),
          AppBadge(
            label: ens.isExpired
                ? s.g_key_ens_expired
                : '${ens.daysUntilExpiry} ${s.g_key_ens_days_left}',
            tone: ens.isExpired ? AppBadgeTone.danger : AppBadgeTone.warning,
            icon: ens.isExpired ? Icons.error : Icons.warning_amber,
          ),
        ],
      ],
    );
  }

  Widget _buildYearsSelector() {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(s.g_key_ens_extend_period),
        Wrap(
          spacing: AppSpacing.space4,
          runSpacing: AppSpacing.space4,
          children: [
            for (final years in const [1, 2, 3, 5])
              AppFilterChip(
                label:
                    '+$years ${years == 1 ? s.g_key_ens_year : s.g_key_ens_years}',
                selected: _selectedYears == years,
                // The term is fixed once the renewal is on its way.
                onSelected: _isRenewing ? null : (_) => _onYearsChanged(years),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildExpiryPreview() {
    final currentExpiry = widget.ownedEns.expiresAt;
    final newExpiry = currentExpiry.add(Duration(days: _selectedYears * 365));
    return SectionGroup(
      indent: AppSpacing.space8,
      children: [
        FactRow(
          label: S.of(context).g_key_ens_current_expiry,
          value: _formatDate(currentExpiry),
        ),
        FactRow(
          label: S.of(context).g_key_ens_new_expiry,
          value: _formatDate(newExpiry),
        ),
      ],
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
