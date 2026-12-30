import 'package:flutter/foundation.dart' show kDebugMode;

import 'automatic_reports.dart';
import 'local_diagnostics.dart';
import 'reporting_settings.dart';

import 'package:n42_wallet/features/browser/pages/browser_setting.dart';
import 'package:n42_wallet/features/home/setting/setting_sys_language.dart';
import 'package:n42_wallet/features/home/setting/setting_theme.dart';
import 'package:n42_wallet/features/home/widgets/setting_group.dart';
import 'package:n42_wallet/core/enums/mining_engine_kind.dart';
import 'package:n42_wallet/core/constants/language_constants.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Setting Home Page - Migrated to Riverpod
///
/// This page demonstrates Riverpod integration:
/// - Uses ConsumerWidget for automatic state updates
/// - Watches localeProvider for current language
/// - No manual initState/setState needed for language changes
class SettingHomePage extends ConsumerWidget {
  const SettingHomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch locale from Riverpod - automatically updates when language changes
    final locale = ref.watch(localeProvider);
    final localeCode = _getLocaleCode(locale);

    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_94),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.space8,
            vertical: AppSpacing.space8,
          ),
          child: Column(children: [_buildNavEnter(context, ref, localeCode)]),
        ),
      ),
    );
  }

  /// Convert Locale to language code string
  String _getLocaleCode(Locale locale) {
    return languageCodeFromLocale(locale);
  }

  Widget _buildNavEnter(
    BuildContext context,
    WidgetRef ref,
    String appSysLang,
  ) {
    return SettingGroup(
      children: [
        SettingRow(
          icon: Icons.language,
          title: S.of(context).s_key_4,
          value: getLanguageByCode(appSysLang).name,
          onTap: () async {
            final returnStr = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SettingSysLanguage(appSysLang),
              ),
            );
            if (!context.mounted) return;
            if (returnStr != null && returnStr is String) {
              ref.read(localeProvider.notifier).setLocale(returnStr);
            }
          },
        ),
        SettingRow(
          icon: Icons.palette_outlined,
          title: S.of(context).g_key_126,
          onTap: () => Navigator.of(context)
              .push(MaterialPageRoute(builder: (_) => const SettingTheme())),
        ),
        SettingRow(
          icon: Icons.public,
          title: S.of(context).g_browser_key11,
          onTap: () =>
              Navigator.of(context)
                  .push(MaterialPageRoute(builder: (_) => BrowserSetting())),
        ),
        _buildMiningVersionToggle(context, ref),
        if (!kDebugMode && AutomaticReports.instance.destination != null)
          SettingRow(
            icon: Icons.insights_outlined,
            title: Localizations.localeOf(context).languageCode == 'zh'
                ? '使用统计'
                : 'Usage analytics',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    ReportingSettings(reports: AutomaticReports.instance),
              ),
            ),
          ),
        if (kDebugMode)
          SettingRow(
            icon: Icons.insights_outlined,
            title: Localizations.localeOf(context).languageCode == 'zh'
                ? '本机统计'
                : 'Local metrics',
            onTap: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const LocalDiagnostics())),
          ),
      ],
    );
  }

  Widget _buildMiningVersionToggle(BuildContext context, WidgetRef ref) {
    final engine = ref.watch(miningEngineKindProvider);
    final kinds = [
      MiningEngineKind.v1,
      MiningEngineKind.v2,
      if (miningV3Available) MiningEngineKind.v3,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingRow(
          icon: Icons.memory,
          title: S.of(context).g_setting_mining_version,
          subtitle: _miningEngineLabel(context, engine),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.space8,
            0,
            AppSpacing.space8,
            AppSpacing.space8,
          ),
          child: SegmentedButton<MiningEngineKind>(
            segments: [
              for (final kind in kinds)
                ButtonSegment(
                  value: kind,
                  label: Text(kind.name.toUpperCase()),
                ),
            ],
            selected: {engine},
            showSelectedIcon: false,
            onSelectionChanged: (selected) => ref
                .read(miningEngineKindProvider.notifier)
                .select(selected.single),
            style: ButtonStyle(
              side: WidgetStateProperty.all(BorderSide.none),
              backgroundColor: WidgetStateProperty.resolveWith((states) {
                return states.contains(WidgetState.selected)
                    ? AppColorTokens.of(context).brandFill
                    : AppColorTokens.of(context).disabledBg;
              }),
              foregroundColor: WidgetStateProperty.resolveWith((states) {
                final c = AppColorTokens.of(context);
                return states.contains(WidgetState.selected)
                    ? c.onBrandFill
                    : c.textSecondary;
              }),
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(borderRadius: AppRadius.brMd),
              ),
            ),
          ),
        ),
      ],
    );
  }

  static String _miningEngineLabel(
    BuildContext context,
    MiningEngineKind kind,
  ) => switch (kind) {
    MiningEngineKind.v1 => S.of(context).g_setting_mining_v1_label,
    MiningEngineKind.v2 => S.of(context).g_setting_mining_v2_label,
    MiningEngineKind.v3 => S.of(context).g_setting_mining_v3_label,
  };
}
