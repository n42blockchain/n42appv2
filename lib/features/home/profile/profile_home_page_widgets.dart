// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

part of 'profile_home_page.dart';

/// Widget builder methods and navigation for [ProfileHomePage].
extension _ProfileHomePageWidgets on ProfileHomePage {
  Widget _buildSection(
    BuildContext context,
    String title,
    List<Widget> children,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTypography.body.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColorTokens.of(context).textSubtitle,
            ),
          ),
          SizedBox(height: AppSpacing.space4),
          AppCard(
            padding: EdgeInsets.zero,
            child: Column(children: children),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap, {
    Widget? trailing,
    bool isNew = false,
  }) {
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.brMd,
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.space4),
          child: Row(
            children: [
              // 图标
              Container(
                width: AppSpacing.space12,
                height: AppSpacing.space12,
                decoration: BoxDecoration(
                  color: color.withAlpha(30),
                  borderRadius: AppRadius.brMd,
                ),
                child: Icon(icon, color: color, size: 14.0),
              ),
              SizedBox(width: AppSpacing.space4),

              // 内容
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.body.copyWith(
                              fontWeight: FontWeight.w500,
                              color: AppColorTokens.of(context).textPrimary,
                            ),
                          ),
                        ),
                        if (isNew) ...[
                          SizedBox(width: AppSpacing.space2),
                          AppBadge(label: 'NEW', tone: AppBadgeTone.success),
                        ],
                      ],
                    ),
                    SizedBox(height: AppSpacing.space2),
                    Text(
                      subtitle,
                      style: AppTypography.caption.copyWith(
                        color: AppColorTokens.of(context).textSubtitle,
                      ),
                    ),
                  ],
                ),
              ),

              // 尾部
              if (trailing != null) ...[
                trailing,
                SizedBox(width: AppSpacing.space2),
              ],
              Icon(
                Icons.chevron_right_rounded,
                color: AppColorTokens.of(context).textSubtitle,
                size: AppSpacing.space6,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrencyRow(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.all(AppSpacing.space4),
      child: Row(
        children: [
          Container(
            width: AppSpacing.space12,
            height: AppSpacing.space12,
            decoration: BoxDecoration(
              color: tokens.success.withAlpha(30),
              borderRadius: AppRadius.brMd,
            ),
            child: Icon(Icons.attach_money, color: tokens.success, size: 14.0),
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S.of(context).g_audit_currency,
                  style: AppTypography.body.copyWith(
                    fontWeight: FontWeight.w500,
                    color: tokens.textPrimary,
                  ),
                ),
                SizedBox(height: AppSpacing.space2),
                Text(
                  S.of(context).g_audit_currency_usd,
                  style: AppTypography.caption.copyWith(
                    color: tokens.textSubtitle,
                  ),
                ),
              ],
            ),
          ),
          Text(
            'USD',
            style: AppTypography.bodySm.copyWith(color: tokens.textSubtitle),
          ),
        ],
      ),
    );
  }

  // ── Navigation methods ──────────────────────────────────────────────────

  void _navigateToWalletManagement(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const WalletList()),
    );
  }

  void _navigateToHardwareWallet(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const HardwareWalletPage()),
    );
  }

  void _navigateToAddressBook(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddressBookList()),
    );
  }

  void _navigateToTransactionHistory(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const WalletActivityPage()),
    );
  }

  void _navigateToSecuritySettings(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SecuritySetting()),
    );
  }

  void _navigateToBackupWallet(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ExportCloudBackup()),
    );
  }

  void _navigateToBiometricSettings(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SecuritySetting()),
    );
  }

  Future<void> _navigateToLanguageSettings(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final code = languageCodeFromLocale(ref.read(localeProvider));
    final selected = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => SettingSysLanguage(code)),
    );
    if (!context.mounted || selected == null) return;
    ref.read(localeProvider.notifier).setLocale(selected);
  }

  void _navigateToThemeSettings(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SettingTheme()),
    );
  }

  void _navigateToNetworkSettings(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ManageChainsPage()),
    );
  }

  void _rateApp(BuildContext context) {
    RateUsOnStore(
      androidPackageName: 'ai.n42.www',
      appstoreAppId: '1622941204',
    ).launch();
  }

  void _navigateToAbout(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AboutApp()),
    );
  }
}
