// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

part of 'profile_home_page.dart';

/// Navigation for [ProfileHomePage].
extension _ProfileHomePageWidgets on ProfileHomePage {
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
      appstoreAppId: '6738644072',
    ).launch();
  }

  void _navigateToAbout(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AboutApp()),
    );
  }
}
