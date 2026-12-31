import 'update_settings.dart';

import 'package:n42_wallet/features/payments/presentation/local_payment_lab_host.dart';
import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/browser/pages/browser_page.dart';
import 'package:n42_wallet/features/home/api/version_api.dart';
import 'package:n42_wallet/features/home/models/version_info_model.dart';
import 'package:n42_wallet/features/home/widgets/check_version_alert.dart';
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
  bool versionChecked = false;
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

      if (AppConfig.isOpenAppUpdate &&
          (await UpdateStatus.read())?.usesStoreVersion == true) {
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
      final localCode = int.tryParse(packageInfo.buildNumber);
      if (!mounted || serverCode == null || localCode == null) return;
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
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: AppSpacing.space6),
              _buildVersion(),
              if (AppConfig.isOpenAppUpdate &&
                  (Theme.of(context).platform == TargetPlatform.android ||
                      Theme.of(context).platform == TargetPlatform.iOS))
                ListTile(
                  leading: const Icon(Icons.system_update_alt),
                  title: Text(
                    Localizations.localeOf(context).languageCode == 'zh'
                        ? '自动更新'
                        : 'Automatic updates',
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => UpdateSettings.open(context),
                ),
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
              SizedBox(height: AppSpacing.space8),
              _buildLinksSection(),
              SizedBox(height: AppSpacing.space8),
            ],
          ),
        ),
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
              size: 20,
              color: tokens.textSubtitle,
            ),
          ],
        ),
      ),
    );
  }

  /// Website + social channels in a compact two-column grid.
  ///
  /// The PNG assets already have a dark rounded tile with a white glyph, so
  /// they must be shown un-tinted: tinting them with [AppColorTokens.brand]
  /// turns both the tile and the glyph into the same low-contrast color.
  Widget _buildLinksSection() {
    final s = S.of(context);
    final homeUrl = AppConfig.apiUrl['n42Browser'] ?? '';
    final links = <(String, String, String)>[
      ('w', s.g_key_m_9, homeUrl),
      ('twitter', s.g_key_m_11, 'https://x.com/N42Blockchain'),
      ('telegram', s.g_key_m_16, 'https://t.me/N42Blockchain'),
      ('discord', s.g_key_m_17, 'https://discord.gg/yjDsEnDTdt'),
      ('youtube', s.g_key_m_18, 'https://www.youtube.com/@N42Blockchain'),
      ('reddit', s.g_key_m_14, 'https://www.reddit.com/r/N42Blockchain'),
      ('ins', s.g_key_m_19, 'https://www.instagram.com/n42blockchain'),
      ('tiktok', 'TikTok', 'https://www.tiktok.com/@n42blockchain'),
      ('snapchat', 'Snapchat', 'https://www.snapchat.com/t/JMpRe83U'),
      (
        'linkedin',
        'LinkedIn',
        'https://www.linkedin.com/company/n42blockchain/about/',
      ),
      (
        'whatsapp',
        'WhatsApp',
        'https://whatsapp.com/channel/0029Var1z8S8KMqr4FVk1K0e',
      ),
      ('medium', 'Medium', 'https://medium.com/p/publications/create'),
      ('line', 'LINE', 'https://line.me/ti/p/d-KryNwume'),
      ('bsky', 'Bluesky', 'https://bsky.app/profile/n42blockchain.bsky.social'),
    ];

    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < links.length; i += 2) _buildLinkRow(links, i),
        ],
      ),
    );
  }

  Widget _buildLinkRow(List<(String, String, String)> links, int start) {
    final c = AppColorTokens.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(child: _buildLinkCell(links[start])),
            if (start + 1 < links.length) ...[
              SizedBox(
                width: 1,
                height: AppSpacing.space12,
                child: ColoredBox(color: c.border),
              ),
              Expanded(child: _buildLinkCell(links[start + 1])),
            ],
          ],
        ),
        if (start + 2 < links.length)
          Divider(height: 1, thickness: 1, color: c.border),
      ],
    );
  }

  Widget _buildLinkCell((String, String, String) link) {
    final (icon, label, url) = link;
    final c = AppColorTokens.of(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: url.isEmpty ? null : () => _openBrowser(url),
        child: SizedBox(
          height: 56,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
            child: Row(
              children: [
                Image.asset(
                  'assets/home/about/$icon.png',
                  width: 28,
                  height: 28,
                  fit: BoxFit.contain,
                ),
                SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodySm.copyWith(color: c.textPrimary),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVersion() {
    final c = AppColorTokens.of(context);
    final homeUrl = AppConfig.apiUrl['n42Browser'] ?? '';
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: AppRadius.brXl,
                child: Image.asset(
                  'assets/home/about/about_logo.png',
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'N42',
                      style: AppTypography.title.copyWith(color: c.textPrimary),
                    ),
                    SizedBox(height: 2),
                    if (homeUrl.isNotEmpty)
                      AppTapArea(
                        onTap: () => _openBrowser(homeUrl),
                        borderRadius: AppRadius.brSm,
                        child: Text(
                          homeUrl,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.footnote.copyWith(
                            color: c.brandOnTint,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space6),
          Row(
            children: [
              if (appVersion != null)
                Text(
                  'v $appVersion',
                  style: AppTypography.footnote.copyWith(
                    color: c.textSecondary,
                  ),
                ),
              SizedBox(width: AppSpacing.space4),
              if (versionChecked) _buildNewVersionIndicator(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNewVersionIndicator() {
    final c = AppColorTokens.of(context);
    if (!findNewVersion) {
      return Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space2,
          vertical: 2,
        ),
        decoration: BoxDecoration(
          color: c.success.withValues(alpha: 0.12),
          borderRadius: AppRadius.brPill,
        ),
        child: Text(
          S.of(context).g_key_v_k4,
          style: AppTypography.caption.copyWith(
            color: c.textOnTintOf(c.success, alpha: 0.12),
          ),
        ),
      );
    }

    // 44pt hit area around the version-update pill.
    return AppTapArea(
      borderRadius: AppRadius.brPill,
      onTap: () {
        showDialog(
          barrierDismissible: true,
          context: context,
          builder: (_) => CheckVersionAlert(
            newVersion: versionInfo!.versionName ?? "",
            updateTitle: versionInfo!.updateTitle ?? '',
            introduction: versionInfo!.updateContent ?? '',
            isForce: versionInfo!.isForce == true ? 1 : 0,
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space2,
          vertical: 2,
        ),
        decoration: BoxDecoration(
          color: c.brandSubtle,
          borderRadius: AppRadius.brPill,
        ),
        child: Text(
          "${S.of(context).g_key_v_k3}(v${versionInfo!.versionName})",
          style: AppTypography.caption.copyWith(color: c.brandOnTint),
        ),
      ),
    );
  }
}
