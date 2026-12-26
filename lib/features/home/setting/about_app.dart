import 'package:n42_wallet/features/payments/presentation/local_payment_lab_host.dart';
import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/browser/pages/browser_page.dart';
import 'package:n42_wallet/features/home/api/version_api.dart';
import 'package:n42_wallet/features/home/models/version_info_model.dart';
import 'package:n42_wallet/features/home/widgets/check_version_alert.dart';
import 'package:n42_wallet/features/home/widgets/setting_group.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';

import 'package:package_info_plus/package_info_plus.dart';
import 'package:n42_wallet/generated/l10n.dart';

class AboutApp extends StatefulWidget {
  const AboutApp({super.key});

  @override
  State<AboutApp> createState() => _AboutAppState();
}

class _AboutAppState extends State<AboutApp> {
  String? appVersion;
  int developerModeClickNum = 0;
  bool findNewVersion = false;

  /// Set once the server answered, so "latest version" is never a guess.
  bool versionChecked = false;
  VersionInfoModel? versionInfo;

  @override
  void initState() {
    super.initState();
    _initData();
  }

  Future<void> _initData() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      if (!mounted) return;
      setState(() {
        appVersion = '${packageInfo.version} (${packageInfo.buildNumber})';
      });

      if (AppConfig.isOpenAppUpdate) {
        await _checkAppLastVersion(packageInfo);
      }
    } catch (e) {
      AppLogger.w('AboutApp', 'failed to initialize version info: $e');
    }
  }

  Future<void> _checkAppLastVersion(PackageInfo packageInfo) async {
    try {
      versionInfo = await VersionApi().getVersionInfo();
      if (versionInfo == null) return;

      final serverCode = versionInfo!.versionCode;
      final localCode = int.tryParse(packageInfo.buildNumber) ?? 0;
      if (serverCode == null || !mounted) return;
      setState(() {
        versionChecked = true;
        findNewVersion = serverCode > localCode;
      });
    } catch (e) {
      AppLogger.w('AboutApp', 'failed to check app version: $e');
    }
  }

  void _openBrowser(String url) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => BrowserPage(url)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).s_key_10),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
          child: Column(
            children: [
              _buildVersion(),
              if (LocalPaymentLabHost.isEnabled) ...[
                SettingGroup(
                  children: [
                    SettingRow(
                      icon: Icons.science_outlined,
                      title: 'Local payment lab',
                      subtitle: 'Synthetic test funds only',
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const LocalPaymentLabHost(),
                        ),
                      ),
                    ),
                    SettingRow(
                      icon: Icons.redeem_outlined,
                      title: 'Local red packet lab',
                      subtitle: 'Synthetic test funds only',
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              const LocalPaymentLabHost(redPackets: true),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppSpacing.space12),
              ],
              SettingGroup(
                children: [
                  SettingRow(
                    icon: Icons.language,
                    title: S.of(context).g_key_m_9,
                    onTap: () => _openBrowser(AppConfig.apiUrl['n42Browser']!),
                  ),
                ],
              ),
              SizedBox(height: AppSpacing.space12),
              _buildSocialSection(),
              SizedBox(height: AppSpacing.space12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialSection() {
    final s = S.of(context);

    final socialLinks = [
      ("twitter", s.g_key_m_11, "https://x.com/N42Blockchain"),
      ("telegram", s.g_key_m_16, "https://t.me/N42Blockchain"),
      ("discord", s.g_key_m_17, "https://discord.gg/yjDsEnDTdt"),
      ("youtube", s.g_key_m_18, "https://www.youtube.com/@N42Blockchain"),
      ("reddit", s.g_key_m_14, "https://www.reddit.com/r/N42Blockchain"),
      ("ins", s.g_key_m_19, "https://www.instagram.com/n42blockchain"),
      ("tiktok", "TikTok", "https://www.tiktok.com/@n42blockchain"),
      ("snapchat", "Snapchat", "https://www.snapchat.com/t/JMpRe83U"),
      (
        "linkedin",
        "LinkedIn",
        "https://www.linkedin.com/company/n42blockchain/about/",
      ),
      (
        "whatsapp",
        "WhatsApp",
        "https://whatsapp.com/channel/0029Var1z8S8KMqr4FVk1K0e",
      ),
      ("medium", "Medium", "https://medium.com/p/publications/create"),
      ("line", "LINE", "https://line.me/ti/p/d-KryNwume"),
      ("bsky", "Bluesky", "https://bsky.app/profile/n42blockchain.bsky.social"),
    ];

    return AppCard(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
      child: LayoutBuilder(
        builder: (context, box) {
          final largeText = MediaQuery.textScalerOf(context).scale(13) > 16;
          final width = box.maxWidth / (largeText ? 3 : 4);
          return Wrap(
            children: [
              for (final (icon, label, url) in socialLinks)
                SizedBox(
                  width: width,
                  child: _SocialLink(
                    asset: "assets/home/about/$icon.png",
                    label: label,
                    onTap: () => _openBrowser(url),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildVersion() {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space12),
      child: Column(
        children: [
          Image.asset("assets/home/about/about_logo.png", width: 64.0),
          SizedBox(height: AppSpacing.space6),
          Text(
            AppConfig.apiUrl['n42Browser'],
            textAlign: TextAlign.center,
            style: AppTypography.headline.copyWith(color: c.textPrimary),
          ),
          SizedBox(height: AppSpacing.space2),
          Text(
            appVersion == null ? '—' : 'v $appVersion',
            style: AppTypography.bodySm.copyWith(color: c.textSecondary),
          ),
          if (versionChecked) _buildNewVersionIndicator(),
        ],
      ),
    );
  }

  Widget _buildNewVersionIndicator() {
    if (!findNewVersion) {
      return Padding(
        padding: EdgeInsets.only(top: AppSpacing.space2),
        child: Text(
          S.of(context).g_key_v_k4,
          style: AppTypography.bodySm.copyWith(
            color: AppColorTokens.of(context).textSecondary,
          ),
        ),
      );
    }

    // 44pt hit area around the unchanged text link (was 20pt tall).
    return AppTapArea(
      borderRadius: AppRadius.brSm,
      onTap: () {
        showDialog(
          barrierDismissible: true,
          context: context,
          builder: (_) => CheckVersionAlert(
            newVersion: versionInfo!.versionName ?? "",
            updateTitle: versionInfo!.updateTitle ?? '',
            introduction: versionInfo!.updateContent ?? '',
            isForce: versionInfo!.isForce == true ? 1 : 0,
            downloadUrl: versionInfo!.downloadUrl,
          ),
        );
      },
      child: Text(
        "${S.of(context).g_key_v_k3}(v${versionInfo!.versionName})",
        style: AppTypography.bodySm.copyWith(
          color: AppColorTokens.of(context).brandOnTint,
        ),
      ),
    );
  }
}

class _SocialLink extends StatelessWidget {
  const _SocialLink({
    required this.asset,
    required this.label,
    required this.onTap,
  });

  final String asset;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.brLg,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.space2,
            vertical: AppSpacing.space6,
          ),
          child: Column(
            children: [
              Image.asset(asset, width: 24, height: 24, color: c.textPrimary),
              SizedBox(height: AppSpacing.space4),
              Text(
                label,
                textAlign: TextAlign.center,
                style: AppTypography.footnote.copyWith(color: c.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
