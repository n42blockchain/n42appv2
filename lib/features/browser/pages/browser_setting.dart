import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';

import 'package:webview_flutter/webview_flutter.dart';
import 'package:n42_wallet/generated/l10n.dart';

class BrowserSetting extends StatefulWidget {
  final WebViewController? webViewController;
  const BrowserSetting({this.webViewController, super.key});

  @override
  State<BrowserSetting> createState() => _BrowserSettingState();
}

class _BrowserSettingState extends State<BrowserSetting> {
  Map<String, dynamic> browser = {"connectDApp": false};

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
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getBrowserSetting();
  }

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    final title = AppTypography.body.copyWith(color: c.textPrimary);
    return Scaffold(
      appBar: AppBarWidget(text: s.g_browser_key11),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(AppSpacing.space8),
          children: [
            AppCard(
              padding: EdgeInsets.zero,
              child: Material(
                type: MaterialType.transparency,
                borderRadius: AppRadius.brXl,
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    SwitchListTile.adaptive(
                      contentPadding: AppSpacing.pageHorizontal,
                      title: Text(s.g_browser_key13, style: title),
                      value: browser['connectDApp'] == true,
                      activeTrackColor: c.brandFill,
                      onChanged: setBrowserConnectDApp,
                    ),
                    if (widget.webViewController != null) ...[
                      Divider(
                        height: 1,
                        indent: AppSpacing.space8,
                        color: c.border,
                      ),
                      ListTile(
                        contentPadding: AppSpacing.pageHorizontal,
                        title: Text(s.g_browser_key12, style: title),
                        trailing: Icon(
                          Icons.cleaning_services_sharp,
                          size: 20,
                          color: c.textSecondary,
                        ),
                        onTap: () async {
                          final confirmed = await AppDialog.confirm(
                            context,
                            title: s.g_browser_key12,
                            message: s.g_ui3_clear_browser_cache_confirm,
                            danger: true,
                          );
                          if (!confirmed) return;
                          await widget.webViewController!.clearLocalStorage();
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
