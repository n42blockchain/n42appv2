import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/browser/data/browser_data_cleaner.dart';
import 'package:n42_wallet/features/browser/pages/connected_dapps_page.dart';
import 'package:n42_wallet/features/browser/presentation/providers/browser_providers.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:n42_wallet/generated/l10n.dart';

class BrowserSetting extends ConsumerStatefulWidget {
  final WebViewController? webViewController;

  /// Optional cleaner override for widget tests.
  final BrowserDataCleaner? dataCleaner;

  const BrowserSetting({this.webViewController, this.dataCleaner, super.key});

  @override
  ConsumerState<BrowserSetting> createState() => _BrowserSettingState();
}

class _BrowserSettingState extends ConsumerState<BrowserSetting> {
  Map<String, dynamic> browser = {"connectDApp": false};
  late final BrowserDataCleaner _cleaner =
      widget.dataCleaner ??
      BrowserDataCleaner(controller: widget.webViewController);

  Future<void> getBrowserSetting() async {
    final b = await SPUtil().getBrowserSetting();
    if (!mounted) return;
    if (b != null) {
      browser = {...browser, ...b};
      setState(() {});
    }
  }

  void setBrowserConnectDApp(bool value) {
    browser['connectDApp'] = value;
    SPUtil().setBrowserSetting(browser);
    // Keep the live browser provider in sync so the toggle takes effect
    // immediately without restarting the app.
    ref.read(browserNotifierProvider).browser = {...browser};
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getBrowserSetting();
  }

  Future<void> _showClearDataDialog() async {
    final s = S.of(context);
    final selected = <BrowserDataKind>{
      BrowserDataKind.cache,
      BrowserDataKind.cookies,
      BrowserDataKind.history,
      BrowserDataKind.searchHistory,
      BrowserDataKind.bookmarks,
    };
    final options = <(BrowserDataKind, String)>[
      (BrowserDataKind.cache, s.g_browser_data_cache),
      (BrowserDataKind.cookies, s.g_browser_data_cookies),
      (BrowserDataKind.history, s.g_browser_key18),
      (BrowserDataKind.searchHistory, s.g_browser_data_search_history),
      (BrowserDataKind.bookmarks, s.g_browser_key3),
    ];

    final confirmed = await AppDialog.show(
      context,
      title: s.g_browser_clear_data_title,
      danger: true,
      content: StatefulBuilder(
        builder: (ctx, setDialogState) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              s.g_browser_clear_data_desc,
              style: AppTypography.bodySm.copyWith(
                color: AppColorTokens.of(ctx).textSubtitle,
              ),
            ),
            SizedBox(height: AppSpacing.space4),
            ...options.map(
              (option) => CheckboxListTile(
                key: ValueKey<String>('browser_data_${option.$1.name}'),
                dense: true,
                contentPadding: EdgeInsets.zero,
                value: selected.contains(option.$1),
                title: Text(
                  option.$2,
                  style: AppTypography.body.copyWith(
                    color: AppColorTokens.of(ctx).textPrimary,
                  ),
                ),
                onChanged: (checked) {
                  setDialogState(() {
                    if (checked == true) {
                      selected.add(option.$1);
                    } else {
                      selected.remove(option.$1);
                    }
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
    if (confirmed != true || !mounted) return;
    if (selected.isEmpty) {
      ToastUtils.show(s.g_browser_select_data_hint);
      return;
    }
    await _cleaner.clear(selected);
    if (!mounted) return;
    ToastUtils.showSuccess(s.g_key_191);
  }

  Future<void> _confirmClearCache() async {
    final s = S.of(context);
    final confirmed = await AppDialog.confirm(
      context,
      title: s.g_browser_key12,
      message: s.g_ui3_clear_browser_cache_confirm,
      danger: true,
    );
    if (!confirmed || !mounted) return;
    await _cleaner.clear({BrowserDataKind.cache, BrowserDataKind.cookies});
    if (!mounted) return;
    ToastUtils.showSuccess(s.g_key_191);
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space6,
        AppSpacing.space8,
        AppSpacing.space6,
        AppSpacing.space2,
      ),
      child: Text(
        text,
        style: AppTypography.bodyStrong.copyWith(
          color: AppColorTokens.of(context).textSubtitle,
        ),
      ),
    );
  }

  Widget _settingRow({
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
    bool showDivider = true,
  }) {
    final c = AppColorTokens.of(context);
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: AppTouch.scaled(100)),
            child: SizedBox(
              width: double.infinity,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.space6,
                  vertical: AppSpacing.space4,
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            title,
                            style: AppTypography.body.copyWith(
                              color: c.textPrimary,
                            ),
                          ),
                          if (subtitle != null) ...[
                            SizedBox(height: AppSpacing.space2),
                            Text(
                              subtitle,
                              style: AppTypography.bodySm.copyWith(
                                color: c.textSubtitle,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (trailing != null) ...[
                      SizedBox(width: AppSpacing.space4),
                      trailing,
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
        if (showDivider)
          Divider(height: 0.5, indent: 0, endIndent: 0, color: c.brandSubtle),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final connectedCount = ref
        .watch(browserNotifierProvider)
        .connectedDApps
        .length;

    return Scaffold(
      appBar: AppBarWidget(text: s.g_browser_key11),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(AppSpacing.space8),
          children: [
            _sectionTitle('General'),
            _settingRow(
              title: s.g_browser_key13,
              subtitle: s.g_browser_auto_connect_desc,
              showDivider: false,
              trailing: Switch.adaptive(
                value: browser['connectDApp'] == true,
                activeTrackColor: c.brand,
                onChanged: setBrowserConnectDApp,
              ),
            ),
            _sectionTitle(s.g_browser_connections_section),
            _settingRow(
              title: s.g_wc_sessions,
              subtitle: s.g_browser_connected_dapps_desc,
              showDivider: false,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (connectedCount > 0)
                    Text(
                      '$connectedCount',
                      style: AppTypography.bodySm.copyWith(
                        color: c.textSubtitle,
                      ),
                    ),
                  Icon(Icons.chevron_right, color: c.brand, size: 20),
                ],
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ConnectedDAppsPage()),
                );
              },
            ),
            _sectionTitle(s.g_browser_privacy_section),
            _settingRow(
              title: s.g_browser_clear_data_title,
              subtitle: s.g_browser_clear_data_desc,
              trailing: Icon(Icons.delete_outline, color: c.brand, size: 20),
              onTap: _showClearDataDialog,
            ),
            _settingRow(
              title: s.g_browser_key12,
              showDivider: false,
              trailing: SizedBox(
                height: AppSpacing.space12,
                width: AppSpacing.space12,
                child: Icon(Icons.cleaning_services_sharp, color: c.brand),
              ),
              onTap: _confirmClearCache,
            ),
          ],
        ),
      ),
    );
  }
}
