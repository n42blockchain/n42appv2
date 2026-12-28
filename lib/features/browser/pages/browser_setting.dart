import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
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
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_browser_key11),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: Column(
            children: [
              SizedBox(
                height: 50.0,
                width: double.infinity,
                child: Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: Text(
                        S.of(context).g_browser_key13,
                        style: AppTypography.body.copyWith(
                          color: AppColorTokens.of(context).textPrimary,
                        ),
                        textAlign: TextAlign.left,
                      ),
                    ),
                    Switch.adaptive(
                      value: browser['connectDApp'] == true,
                      activeTrackColor: AppColorTokens.of(context).brand,
                      onChanged: (value) {
                        setBrowserConnectDApp(value);
                      },
                    ),
                  ],
                ),
              ),
              Divider(
                height: 0.5,
                indent: 0,
                endIndent: 0,
                color: AppColorTokens.of(context).brandSubtle,
              ),
              if (widget.webViewController != null)
                InkWell(
                  onTap: () async {
                    final s = S.of(context);
                    final confirmed = await AppDialog.confirm(
                      context,
                      title: s.g_browser_key12,
                      message: s.g_ui3_clear_browser_cache_confirm,
                      danger: true,
                    );
                    if (!confirmed || !mounted) return;
                    // clearCache removes HTTP / disk / Cache API caches;
                    // clearLocalStorage removes Web Storage (localStorage).
                    await widget.webViewController!.clearCache();
                    await widget.webViewController!.clearLocalStorage();
                    if (!mounted) return;
                    ToastUtils.showSuccess(s.g_key_191);
                  },
                  child: SizedBox(
                    height: AppTouch.scaled(100),
                    width: double.infinity,
                    child: Row(
                      children: [
                        Expanded(
                          flex: 1,
                          child: Text(
                            S.of(context).g_browser_key12,
                            style: AppTypography.body.copyWith(
                              color: AppColorTokens.of(context).textPrimary,
                            ),
                            textAlign: TextAlign.left,
                          ),
                        ),
                        Container(
                          height: AppSpacing.space12,
                          width: AppSpacing.space12,
                          margin: EdgeInsets.only(right: AppSpacing.space8),
                          child: Icon(
                            Icons.cleaning_services_sharp,
                            color: AppColorTokens.of(context).brand,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
