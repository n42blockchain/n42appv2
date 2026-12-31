// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/hardware_wallet/pages/hardware_wallet_page.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_manage/wallet_list.dart';
import 'package:n42_wallet/features/wallet/pages/address_book/address_book_list.dart';
import 'package:n42_wallet/features/home/setting/security/security_setting.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_backup/export_cloud_backup.dart';
import 'package:n42_wallet/features/home/setting/setting_sys_language.dart';
import 'package:n42_wallet/features/home/setting/setting_theme.dart';
import 'package:n42_wallet/features/wallet/pages/manage_chains_page.dart';
import 'package:n42_wallet/features/home/setting/about_app.dart';
import 'package:n42_wallet/features/home/widgets/setting_group.dart';

import 'package:n42_wallet/core/constants/language_constants.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/features/wallet/pages/transactions/wallet_activity_page.dart';
import 'package:n42_wallet/features/wallet/pages/gas/gas_tracker_page.dart';
import 'package:n42_wallet/features/wallet/pages/batch_transfer/batch_transfer_select_page.dart';
import 'package:n42_wallet/features/wallet/pages/portfolio/portfolio_page.dart';
import 'package:n42_wallet/features/wallet_connect/pages/wc_session_list_page.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:rate_us_on_store/rate_us_on_store.dart';

part 'profile_home_page_widgets.dart';

/// 我的页面
///
/// 聚合用户设置、安全、硬件钱包等功能
class ProfileHomePage extends ConsumerWidget {
  const ProfileHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_94),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.space8,
            AppSpacing.space6,
            AppSpacing.space8,
            AppSpacing.space16,
          ),
          children: [
            _buildWalletSection(context),
            SizedBox(height: AppSpacing.space12),
            _buildSecuritySection(context),
            SizedBox(height: AppSpacing.space12),
            _buildGeneralSection(context, ref),
            SizedBox(height: AppSpacing.space12),
            _buildAboutSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildWalletSection(BuildContext context) {
    return SettingGroup(
      title: S.of(context).g_key_6,
      children: [
        SettingRow(
          title: S.of(context).g_audit_wallet_management,
          subtitle: S.of(context).g_audit_manage_wallets,
          icon: Icons.account_balance_wallet_outlined,
          onTap: () => _navigateToWalletManagement(context),
        ),
        SettingRow(
          title: S.of(context).g_audit_hardware,
          subtitle: 'Ledger · Keystone · Trezor',
          icon: Icons.usb,
          onTap: () => _navigateToHardwareWallet(context),
        ),
        SettingRow(
          title: S.of(context).g_key_108,
          subtitle: S.of(context).g_audit_saved_addresses,
          icon: Icons.contacts_outlined,
          onTap: () => _navigateToAddressBook(context),
        ),
        SettingRow(
          title: S.of(context).g_key_tran_1,
          subtitle: S.of(context).g_audit_activity_local,
          icon: Icons.history,
          onTap: () => _navigateToTransactionHistory(context),
        ),
        SettingRow(
          title: S.of(context).g_portfolio_title,
          subtitle: S.of(context).g_portfolio_all_holdings,
          icon: Icons.pie_chart_outline,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PortfolioPage()),
          ),
        ),
        SettingRow(
          title: S.of(context).g_audit_gas,
          subtitle: S.of(context).g_audit_gas_desc,
          icon: Icons.local_gas_station_outlined,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const GasTrackerPage()),
          ),
        ),
        SettingRow(
          title: S.of(context).g_audit_batch,
          subtitle: S.of(context).g_audit_batch_desc,
          icon: Icons.playlist_add_check,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const BatchTransferSelectPage()),
          ),
        ),
      ],
    );
  }

  Widget _buildSecuritySection(BuildContext context) {
    return SettingGroup(
      title: S.of(context).s_key_11,
      children: [
        SettingRow(
          title: 'WalletConnect',
          subtitle: S.of(context).g_audit_connections_desc,
          icon: Icons.link,
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const WcSessionListPage()),
          ),
        ),

        SettingRow(
          title: S.of(context).s_key_11,
          subtitle: S.of(context).g_audit_protect_wallet,
          icon: Icons.shield_outlined,
          onTap: () => _navigateToSecuritySettings(context),
        ),
        SettingRow(
          title: S.of(context).g_key_wallet_c38,
          subtitle: S.of(context).g_audit_encrypted_backup,
          icon: Icons.backup_outlined,
          onTap: () => _navigateToBackupWallet(context),
        ),
        SettingRow(
          title: S.of(context).g_audit_biometrics,
          subtitle: S.of(context).g_audit_biometrics_desc,
          icon: Icons.fingerprint,
          onTap: () => _navigateToBiometricSettings(context),
        ),
      ],
    );
  }

  Widget _buildGeneralSection(BuildContext context, WidgetRef ref) {
    return SettingGroup(
      title: S.of(context).g_key_94,
      children: [
        SettingRow(
          title: S.of(context).s_key_4,
          subtitle: S.of(context).g_audit_display_language,
          icon: Icons.language,
          onTap: () => _navigateToLanguageSettings(context, ref),
          value: getLanguageByCode(
            languageCodeFromLocale(ref.watch(localeProvider)),
          ).name,
        ),
        SettingRow(
          icon: Icons.attach_money,
          title: S.of(context).g_audit_currency,
          subtitle: S.of(context).g_audit_currency_usd,
          value: 'USD',
        ),
        SettingRow(
          title: S.of(context).g_key_126,
          subtitle: S.of(context).g_audit_theme_desc,
          icon: Icons.palette_outlined,
          onTap: () => _navigateToThemeSettings(context),
        ),
        SettingRow(
          title: S.of(context).g_mining_key84,
          subtitle: S.of(context).g_audit_network_desc,
          icon: Icons.wifi,
          onTap: () => _navigateToNetworkSettings(context),
        ),
      ],
    );
  }

  Widget _buildAboutSection(BuildContext context) {
    return SettingGroup(
      title: S.of(context).g_key_m_6,
      children: [
        SettingRow(
          title: S.of(context).g_audit_rate,
          subtitle: S.of(context).g_audit_rate_desc,
          icon: Icons.star_outline,
          onTap: () => _rateApp(context),
        ),
        SettingRow(
          title: S.of(context).g_key_m_6,
          subtitle: S.of(context).g_audit_about_desc,
          icon: Icons.info_outline,
          onTap: () => _navigateToAbout(context),
        ),
      ],
    );
  }
}
