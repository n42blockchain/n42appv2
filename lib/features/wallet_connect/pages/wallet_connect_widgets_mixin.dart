import 'package:n42_wallet/features/browser/pages/browser_page.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:n42_wallet/core/security/dapp_security_service.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet_connect/provider/wallet_connect_provider.dart';
import 'package:n42_wallet/features/wallet_connect/widgets/tx_risk_banner_widget.dart';
import 'package:n42_wallet/features/wallet_connect/widgets/wallet_connect_alert_widget.dart';
import 'package:n42_wallet/shared/utils/wallet_connect_uri.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/dapp_security_badge.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:n42_wallet/features/widgets/loading_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/generated/l10n.dart';

/// Mixin providing all state-specific sub-widgets for WalletConnect page.
///
/// The mixin requires [BuildContext] via the [context] getter and a [scan]
/// helper from the host State class.
mixin WalletConnectWidgetsMixin<T extends StatefulWidget> on State<T> {
  /// Override in host to provide scanner navigation.
  Future<String> scan();

  // ── Theme helper ──────────────────────────────────────────────────────────

  Color _themeColor(AppThemeKeys key) =>
      AppColorTokens.resolve(context, key.name);

  // ── State-specific content widgets ────────────────────────────────────────

  Widget selectChainWidget(WalletConnectProvider connectV2) {
    final mainText = _themeColor(AppThemeKeys.mainTextColor);
    final divider = AppColorTokens.of(context).brandSubtle;

    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
            itemBuilder: (context, int index) {
              final cm = connectV2.coinModels[index];
              final iconWidget = cm.config.coinType == CoinType.N.name
                  ? Image.asset("assets/img/ast.png")
                  : ImageNetWork(
                      imageUrl: cm.config.icon,
                      placeholder: "assets/img/list_default.png",
                    );
              return ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 64),
                child: Row(
                  children: [
                    ClipOval(
                      child: SizedBox.square(dimension: 36, child: iconWidget),
                    ),
                    SizedBox(width: AppSpacing.space6),
                    Expanded(
                      child: Text(
                        cm.config.name,
                        style: AppTypography.body.copyWith(color: mainText),
                      ),
                    ),
                  ],
                ),
              );
            },
            separatorBuilder: (context, int index) => Divider(
              height: 0.5,
              indent: 36 + AppSpacing.space6,
              color: divider,
            ),
            itemCount: connectV2.coinModels.length,
          ),
        ),
        selectChainButton(connectV2),
      ],
    );
  }

  Widget selectChainButton(WalletConnectProvider connectV2) {
    return bottomBar(
      child: Row(
        children: [
          Expanded(
            child: actionButton(S.of(context).g_key_79, () {
              connectV2.cleanData();
              Navigator.pop(context, false);
            }, variant: AppButtonVariant.secondary),
          ),
          SizedBox(width: AppSpacing.space8),
          Expanded(
            child: actionButton(S.of(context).g_connect_key1, () {
              connectV2.viewStateDeal(WalletConnectState.connectOK);
            }),
          ),
        ],
      ),
    );
  }

  Widget connectOKWidget(WalletConnectProvider connectV2) {
    return Column(
      children: [
        const Spacer(),
        buttonLoadingWidget("${S.of(context).g_connect_key13}..."),
      ],
    );
  }

  Widget connectWidget(WalletConnectProvider connectV2) {
    return Column(
      children: [
        const Spacer(),
        bottomBar(
          child: actionButton(S.of(context).g_connect_key2, () {
            connectV2.disconnectOnTap();
          }),
        ),
      ],
    );
  }

  Widget disconnectWidget(WalletConnectProvider connectV2) {
    final subtitleColor = _themeColor(AppThemeKeys.itemSubtitleTextColor);
    return Column(
      children: [
        Expanded(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 80.0,
                  width: 80.0,
                  child: Image.asset(
                    "assets/wallet/icon_net.png",
                    color: subtitleColor,
                  ),
                ),
                SizedBox(height: AppSpacing.space6),
                Text(
                  S.of(context).g_wc_dapp_disconnected,
                  style: AppTypography.body.copyWith(color: subtitleColor),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        bottomBar(
          child: Row(
            children: [
              Expanded(
                child: actionButton(S.of(context).g_key_79, () {
                  connectV2.cleanData();
                  Navigator.pop(context, false);
                }, variant: AppButtonVariant.secondary),
              ),
              SizedBox(width: AppSpacing.space8),
              // 粘贴 URI:桌面 DApp 只显示 WC 链接文本(无二维码可扫)、或从其他
              // App 复制的链接,此前仅扫码入口无法连接(T22 暴露的可用性缺口)。
              IconButton(
                tooltip: S.of(context).g_ui_paste_connection,
                icon: Icon(
                  Icons.content_paste_rounded,
                  color: AppColorTokens.of(context).brand,
                ),
                onPressed: () => _pasteAndPairWcUri(connectV2),
              ),
              SizedBox(width: AppSpacing.space8),
              Expanded(
                child: actionButton(S.of(context).g_key_4, () async {
                  final scanStr = await scan();
                  if (!mounted) return;
                  if (isWalletConnectUriString(scanStr)) {
                    connectV2.viewStateDeal(
                      WalletConnectState.loading,
                      params: scanStr,
                    );
                  } else {
                    ToastUtils.show(S.of(context).g_key_203);
                  }
                }),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// 从剪贴板读取 WalletConnect URI 并发起连接(与扫码走同一 pair 流程)。
  Future<void> _pasteAndPairWcUri(WalletConnectProvider connectV2) async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    if (!mounted) return;
    final uri = data?.text?.trim() ?? '';
    if (isWalletConnectUriString(uri)) {
      connectV2.viewStateDeal(WalletConnectState.loading, params: uri);
    } else {
      ToastUtils.show(S.of(context).g_key_203);
    }
  }

  Widget transactionOKWidget(WalletConnectProvider connectV2) {
    final data = connectV2.actionDataMap;
    final amount = data == null ? null : walletConnectCallAmount(data);
    return _actionDetailWidget(
      items: [
        (S.of(context).g_mining_key84, data?['network'] ?? ""),
        if (amount != null) (S.of(context).g_key_44, amount),
        (S.of(context).g_key_75, data?['from'] ?? ""),
        (S.of(context).g_key_38, data?['to'] ?? ""),
        (S.of(context).g_ui3_data, data?['data'] ?? ""),
      ],
      request: data,
      button: _stateButton(
        connectV2,
        readyState: WalletConnectState.transactionOK,
        loadingState: WalletConnectState.transaction,
        onCancel: () => connectV2.cancelTap(WalletConnectState.transaction),
        onConfirm: () => connectV2.transactionSignTap(),
      ),
    );
  }

  Widget messageSignOKWidget(WalletConnectProvider connectV2) {
    final data = connectV2.actionDataMap;
    return _actionDetailWidget(
      items: [
        (S.of(context).g_mining_key84, data?['network'] ?? ""),
        (S.of(context).g_key_address, data?['from'] ?? ""),
        (S.of(context).g_ui3_data, data?['data'] ?? ""),
      ],
      request: data,
      button: _stateButton(
        connectV2,
        readyState: WalletConnectState.messageSignOK,
        loadingState: WalletConnectState.messageSign,
        onCancel: () => connectV2.cancelTap(WalletConnectState.messageSign),
        onConfirm: () => connectV2.messageSignTap(),
      ),
    );
  }

  /// Shared layout for transaction / message sign detail views.
  Widget _actionDetailWidget({
    required List<(String, String)> items,
    required Map<String, dynamic>? request,
    required Widget button,
  }) {
    final risk = request == null ? null : walletConnectRiskAnalysis(request);
    return Column(
      children: [
        // Scrolls, so the request is never cut off and the buttons stay put.
        Expanded(
          child: ListView(
            children: [
              if (risk != null) TxRiskBannerWidget(analysis: risk),
              for (final item in items) keyValueItem(item.$1, item.$2),
            ],
          ),
        ),
        button,
      ],
    );
  }

  /// Returns cancel/confirm row, loading indicator, or empty based on state.
  Widget _stateButton(
    WalletConnectProvider connectV2, {
    required WalletConnectState readyState,
    required WalletConnectState loadingState,
    required VoidCallback onCancel,
    required VoidCallback onConfirm,
  }) {
    final state = connectV2.walletConnectState;
    if (state == readyState) {
      return bottomBar(
        child: cancelConfirmRow(onCancel: onCancel, onConfirm: onConfirm),
      );
    }
    if (state == loadingState) {
      return buttonLoadingWidget("${S.of(context).g_key_106}...");
    }
    return const SizedBox();
  }

  Widget errorWidget(WalletConnectProvider connectV2) {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: SingleChildScrollView(
              child: AppEmptyState(
                icon: Icons.error_outline,
                title: connectV2.errorMessage,
              ),
            ),
          ),
        ),
        bottomBar(
          child: actionButton(S.of(context).g_key_nft_220, () {
            connectV2.cleanDataLogout();
            Navigator.pop(context, false);
          }),
        ),
      ],
    );
  }

  // ── Shared helper widgets ────────────────────────────────────────────────

  /// Standard bottom action bar container used across all states.
  Widget bottomBar({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space6,
        AppSpacing.space8,
        AppSpacing.space8,
      ),
      color: _themeColor(AppThemeKeys.backGroundColor),
      child: child,
    );
  }

  /// Cancel + Confirm button row used by transaction and message signing.
  Widget cancelConfirmRow({
    required VoidCallback onCancel,
    required VoidCallback onConfirm,
  }) {
    final s = S.of(context);
    return Row(
      children: [
        Expanded(
          child: actionButton(
            s.g_connect_key3,
            onCancel,
            variant: AppButtonVariant.secondary,
          ),
        ),
        SizedBox(width: AppSpacing.space8),
        Expanded(child: actionButton(s.g_key_78, onConfirm)),
      ],
    );
  }

  Widget actionButton(
    String title,
    VoidCallback onTap, {
    AppButtonVariant variant = AppButtonVariant.primary,
  }) {
    return AppButton(label: title, onPressed: onTap, variant: variant);
  }

  Widget buttonLoadingWidget(String title) {
    return bottomBar(child: AppButton(label: title));
  }

  Widget keyValueItem(String title, String value) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTypography.bodySm.copyWith(color: c.textSecondary),
          ),
          SizedBox(width: AppSpacing.space6),
          Expanded(
            child: Text(
              value,
              style: AppTypography.bodySm.copyWith(color: c.textPrimary),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  // ── Shared layout widgets (used by both WalletConnectPage and WalletConnectSheet) ──

  Widget buildDAppConnectWidget(WalletConnectProvider connectV2) {
    Widget connectChild = Container();
    String title = "";

    switch (connectV2.walletConnectState) {
      case WalletConnectState.loading:
        connectChild = buildPartWidget();
      case WalletConnectState.selectChain:
        connectChild = selectChainWidget(connectV2);
        title = S.of(context).g_connect_key11;
      case WalletConnectState.connectOK:
        connectChild = connectOKWidget(connectV2);
      case WalletConnectState.connect:
        connectChild = connectWidget(connectV2);
      case WalletConnectState.disconnect:
        connectChild = disconnectWidget(connectV2);
      case WalletConnectState.reconnect:
        break;
      case WalletConnectState.transactionOK:
      case WalletConnectState.transaction:
        connectChild = transactionOKWidget(connectV2);
        title = S.of(context).s_key_3;
      case WalletConnectState.messageSignOK:
      case WalletConnectState.messageSign:
        connectChild = messageSignOKWidget(connectV2);
        title = S.of(context).g_connect_key12;
      case WalletConnectState.error:
        connectChild = errorWidget(connectV2);
    }

    return Column(
      children: [
        buildDAppInfoWidget(connectV2),
        if (title != "") buildTitleWidget(title),
        Expanded(child: connectChild),
      ],
    );
  }

  Widget buildPartWidget() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(30.0),
          alignment: Alignment.center,
          child: Text(
            S.of(context).g_connect_key14,
            style: AppTypography.headline.copyWith(
              color: _themeColor(AppThemeKeys.mainTextColor),
            ),
            textAlign: TextAlign.center,
          ),
        ),
        LoadingPage(),
      ],
    );
  }

  Widget buildDAppInfoWidget(WalletConnectProvider connectV2) {
    final meta = connectV2.metadata;
    if (meta == null) return const SizedBox.shrink();

    final iconUrl = meta.icons.isNotEmpty ? meta.icons[0] : "";
    final dAppName = meta.name;
    final dAppWebUrl = meta.url;
    final dAppDesc = meta.description;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (iconUrl != "")
            Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.space6),
              child: ClipOval(
                child: ImageNetWork(
                  imageUrl: iconUrl,
                  height: 56,
                  width: 56,
                  placeholder: "assets/wallet/WalletConnect.png",
                ),
              ),
            ),
          if (dAppName != "")
            Text(
              dAppName,
              style: AppTypography.titleLg.copyWith(
                color: _themeColor(AppThemeKeys.mainTextColor),
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          if (dAppDesc != "")
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
              alignment: Alignment.center,
              child: Text(
                dAppDesc,
                style: AppTypography.bodySm.copyWith(
                  color: _themeColor(AppThemeKeys.itemSubtitleTextColor),
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
          if (dAppWebUrl != "")
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => BrowserPage(dAppWebUrl)),
                );
              },
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: AppTouch.target),
                child: Center(
                  heightFactor: 1,
                  // Whole host: a cut-off domain can be spoofed.
                  child: Text(
                    Uri.tryParse(dAppWebUrl)?.host.isNotEmpty == true
                        ? Uri.parse(dAppWebUrl).host
                        : dAppWebUrl,
                    style: AppTypography.body.copyWith(
                      // brandOnTint: >= 4.5:1 (plain brand is ~4.0:1).
                      color: AppColorTokens.of(context).brandOnTint,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          if (dAppWebUrl.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(top: AppSpacing.space2),
              child: DAppSecurityBadge(
                info: DAppSecurityService.check(dAppWebUrl),
                showReason: false,
              ),
            ),
        ],
      ),
    );
  }

  Widget buildTitleWidget(String title) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      width: double.infinity,
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: AppTypography.title.copyWith(
          color: _themeColor(AppThemeKeys.mainTextColor),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
