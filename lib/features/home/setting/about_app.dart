import 'package:n42_wallet/features/payments/presentation/local_payment_lab_host.dart';
import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/browser/pages/browser_page.dart';
import 'package:n42_wallet/features/home/api/version_api.dart';
import 'package:n42_wallet/features/home/models/version_info_model.dart';
import 'package:n42_wallet/features/home/widgets/check_version_alert.dart';
import 'package:n42_wallet/features/home/widgets/nav_setting_item.dart';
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
      if (serverCode != null && serverCode > localCode) {
        findNewVersion = true;
        if (mounted) setState(() {});
      }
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
              if (LocalPaymentLabHost.isEnabled)
                _buildLabRow(
                  context,
                  icon: Icons.science_outlined,
                  title: 'Local payment lab',
                  subtitle: 'Synthetic test funds only',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const LocalPaymentLabHost(),
                    ),
                  ),
                ),
              if (LocalPaymentLabHost.isEnabled)
                _buildLabRow(
                  context,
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
              SizedBox(height: AppSpacing.space6),
              _buildWebsiteSection(),
              SizedBox(height: AppSpacing.space8),
              _buildSocialSection(),
              SizedBox(height: AppSpacing.space8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavContainer({required List<Widget> children}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      child: AppCard(
        padding: EdgeInsets.zero,
        child: Column(children: children),
      ),
    );
  }

  Widget _buildLabRow(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    final tokens = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      child: AppCard(
        onTap: onTap,
        padding: EdgeInsets.all(AppSpacing.space4),
        child: Row(
          children: [
            Container(
              width: AppSpacing.space12,
              height: AppSpacing.space12,
              decoration: BoxDecoration(
                color: tokens.brandSubtle,
                borderRadius: AppRadius.brMd,
              ),
              child: Icon(icon, color: tokens.brand, size: 14.0),
            ),
            SizedBox(width: AppSpacing.space4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.body.copyWith(
                      color: tokens.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: AppTypography.caption.copyWith(
                      color: tokens.textSubtitle,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: AppSpacing.space6,
              color: tokens.textTertiary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWebsiteSection() {
    return _buildNavContainer(
      children: [
        NavSettingItem(
          path: "assets/home/about/w.png",
          action: S.of(context).g_key_m_9,
          callback: () => _openBrowser(AppConfig.apiUrl['n42Browser']!),
        ),
      ],
    );
  }

  Widget _buildSocialSection() {
    final blueColor = AppColorTokens.of(context).brand;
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

    return _buildNavContainer(
      children: [
        for (final (icon, label, url) in socialLinks)
          NavSettingItem(
            path: "assets/home/about/$icon.png",
            action: label,
            callback: () => _openBrowser(url),
            imgColor: blueColor,
          ),
      ],
    );
  }

  Widget _buildVersion() {
    return Container(
      padding: EdgeInsets.only(
        top: AppSpacing.space6,
        bottom: AppSpacing.space12,
      ),
      child: Row(
        children: [
          Image.asset(
            "assets/home/about/about_logo.png",
            width: 51.0,
            fit: BoxFit.cover,
          ),
          SizedBox(width: AppSpacing.space4),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppConfig.apiUrl['n42Browser'],
                style: AppTypography.headline.copyWith(
                  color: AppColorTokens.of(context).textPrimary,
                ),
              ),
              SizedBox(height: AppSpacing.space2),
              Text(
                "v ${appVersion ?? ""}",
                style: AppTypography.body.copyWith(
                  color: AppColorTokens.of(context).textSecondary,
                ),
              ),
              SizedBox(height: AppSpacing.space2),
              _buildNewVersionIndicator(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNewVersionIndicator() {
    if (!findNewVersion) {
      return Text(
        S.of(context).g_key_v_k4,
        style: AppTypography.bodySm.copyWith(
          color: AppColorTokens.of(context).textSecondary,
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
