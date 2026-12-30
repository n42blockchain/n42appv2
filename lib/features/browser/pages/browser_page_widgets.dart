part of 'browser_page.dart';

/// UI widget builders for BrowserPage.
extension _BrowserPageWidgets on _BrowserPageState {
  Color _mainTextColor() => AppColorTokens.of(context).textPrimary;

  /// All enabled browser actions follow the user-selectable theme accent.
  Color _buttonColor() => AppColorTokens.of(context).brand;

  /// Contrast-safe foreground on a brand tint (e.g. brandSubtle pills).
  Color _buttonOnTintColor() => AppColorTokens.of(context).brandOnTint;

  Widget _buildBrowserContent() {
    final bValue = ref.watch(browserNotifierProvider);
    return Column(
      children: [
        _buildAddressBar(bValue),
        Expanded(
          child: Stack(
            children: [
              // Keep the active WebView mounted while the tab overview is
              // shown: swapping it out for a GridView previously destroyed the
              // native WKWebView/AndroidView and reloaded the page on Done.
              Positioned.fill(
                child: Offstage(
                  offstage: bValue.showWList,
                  child: _buildActiveWebView(bValue),
                ),
              ),
              if (bValue.showWList)
                Positioned.fill(child: _buildTabGridView(bValue)),
            ],
          ),
        ),
        _buildProgressIndicator(bValue),
        if (!bValue.showWList) _buildMainToolbar(bValue),
        if (bValue.showWList) _buildTabListToolbar(bValue),
      ],
    );
  }

  /// Dedicated URL bar layout.
  ///
  /// The previous version reused [textFieldStyle2] with `isCollapsed: true`,
  /// which makes `InputDecorator` align text against its alphabetic baseline
  /// rather than the box center; its 16x16 leading slot also squeezed the 24pt
  /// security icon so the glyph sat visibly below the URL text. Here the field
  /// and icon share one fixed-height 44pt row with zero decoration padding so
  /// the text line box, cursor and icon are centered on the same axis.
  Widget _buildAddressBar(BrowserProvider bValue) {
    final focused = bValue.titleFocusNode?.hasFocus ?? false;

    return Container(
      height: 56.0,
      padding: EdgeInsets.only(
        top: AppSpacing.space2,
        left: AppSpacing.space4,
        right: AppSpacing.space4,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              height: 44.0,
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
              decoration: BoxDecoration(
                color: AppColorTokens.resolve(
                  context,
                  AppThemeKeys.itemBgColor2.name,
                ),
                borderRadius: AppRadius.brMd,
                boxShadow: [
                  BoxShadow(
                    color: AppColorTokens.shadow.withAlpha(
                      (0.05 * 255).round(),
                    ),
                    offset: const Offset(0, 1),
                    blurRadius: 2.0,
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildSecurityIcon(bValue),
                  SizedBox(width: AppSpacing.space2),
                  Expanded(
                    child: Center(
                      child: Transform.translate(
                        // The 20pt line box includes 2.5pt of leading above and
                        // extra descender space below; lift its center by 1.25pt
                        // so the rendered glyphs sit on the bar's center axis.
                        offset: const Offset(0, -1.25),
                        child: TextField(
                          controller: bValue.titleEditingController,
                          focusNode: bValue.titleFocusNode,
                          maxLines: 1,
                          textAlignVertical: TextAlignVertical.center,
                          style: AppTypography.bodySm.copyWith(
                            color: _mainTextColor(),
                            fontWeight: focused
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                          // The ambient InputDecorationTheme enforces minHeight 44;
                          // override it locally so the collapsed field shrinks to its
                          // 20pt line box and Center aligns it with the icon.
                          decoration: const InputDecoration(
                            isCollapsed: true,
                            constraints: BoxConstraints(),
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                          ),
                          onEditingComplete: () {
                            bValue.loadRequest();
                            FocusScope.of(context).unfocus();
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: AppSpacing.space2),
          _buildAddTabButton(bValue),
          _buildTabCountButton(bValue),
        ],
      ),
    );
  }

  Widget _buildSecurityIcon(BrowserProvider bValue) {
    final idx = bValue.wListIndex;
    final DAppSecurityInfo? securityInfo;
    if (idx >= 0 && idx < bValue.wInfoList.length) {
      final url = bValue.wInfoList[idx]['openUrl'] as String? ?? '';
      securityInfo = (url.startsWith('http://') || url.startsWith('https://'))
          ? DAppSecurityService.check(url)
          : null;
    } else {
      securityInfo = null;
    }

    // Dedicated 24pt slot: never squeeze the glyph into a smaller box.
    // Material's lock_rounded glyph sits ~2.5pt above its em-box center, so
    // nudge it down to line up with the URL text.
    return SizedBox(
      width: 24.0,
      height: 44.0,
      child: Center(
        child: Transform.translate(
          offset: const Offset(0, 2.5),
          child: DAppSecurityIcon(info: securityInfo, size: 22),
        ),
      ),
    );
  }

  Widget _buildAddTabButton(BrowserProvider bValue) {
    return AppTapArea(
      onTap: () {
        bValue.wListAdd();
      },
      tooltip: S.of(context).g_a11y_new_tab,
      child: Container(
        height: AppSpacing.space16,
        width: AppSpacing.space16,
        padding: EdgeInsets.all(AppSpacing.space2),
        child: Image.asset(
          "assets/browser/add.png",
          color: _buttonColor(),
          width: 20.0,
          height: 20.0,
        ),
      ),
    );
  }

  Widget _buildTabCountButton(BrowserProvider bValue) {
    return AppTapArea(
      onTap: () {
        bValue.setShowWList(true);
      },
      tooltip: S.of(context).g_a11y_tabs,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: AppSpacing.space2),
        height: 20.0,
        width: 20.0,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColorTokens.of(context).brandSubtle,
          borderRadius: AppRadius.brSm,
        ),
        child: Text(
          "${bValue.wvcList.length}",
          style: AppTypography.captionSm.copyWith(color: _buttonOnTintColor()),
        ),
      ),
    );
  }

  Widget _buildProgressIndicator(BrowserProvider bValue) {
    if (bValue.showWList || bValue.wListIndex == -1) {
      return const SizedBox.shrink();
    }
    final info = bValue.wInfoList[bValue.wListIndex];
    final isLoading = info['load'] ?? false;
    if (!isLoading) return const SizedBox.shrink();
    return LinearProgressIndicator(
      value: info['progress'] ?? 0,
      backgroundColor: AppColorTokens.of(context).brandSubtle,
      color: _buttonColor(),
    );
  }

  Widget _buildActiveWebView(BrowserProvider bValue) {
    if (bValue.wListIndex == -1) {
      return AppEmptyState(
        icon: Icons.public_off_rounded,
        title: S.of(context).g_key_132,
      );
    }
    final controller = bValue.wvcList[bValue.wListIndex];
    return KeyedSubtree(
      key: ValueKey('browser_webview_${controller.hashCode}'),
      child: WebViewWidget(controller: controller),
    );
  }

  Widget _buildMainToolbar(BrowserProvider bValue) {
    return Container(
      alignment: Alignment.center,
      height: AppTouch.scaled(100),
      child: _toolbarRow([
        _toolbarAssetButton(
          "close",
          tooltip: S.of(context).g_a11y_close,
          onTap: () => Navigator.pop(context),
        ),
        _toolbarAssetButton(
          "refresh",
          tooltip: S.of(context).g_key_bridge_refresh,
          onTap: () async {
            await bValue.wvcList[bValue.wListIndex].reload();
          },
        ),
        _toolbarAssetButton(
          "arrow-left",
          tooltip: S.of(context).g_key_nft_220,
          color: bValue.canBack
              ? _buttonColor()
              : AppColorTokens.of(context).textTertiary,
          onTap: bValue.canBack
              ? () async {
                  final wv = bValue.wvcList[bValue.wListIndex];
                  if (await wv.canGoBack()) {
                    await wv.goBack();
                  } else {
                    if (!mounted) return;
                    Navigator.pop(context);
                  }
                }
              : null,
        ),
        _toolbarAssetButton(
          "arrow-right",
          tooltip: S.of(context).g_a11y_forward,
          color: bValue.canForward
              ? _buttonColor()
              : AppColorTokens.of(context).textTertiary,
          onTap: bValue.canForward
              ? () async {
                  final wv = bValue.wvcList[bValue.wListIndex];
                  if (await wv.canGoForward()) {
                    await wv.goForward();
                  }
                }
              : null,
        ),
        _toolbarAssetButton(
          bValue.collect ? "star" : "star_border",
          tooltip: S.of(context).g_browser_key5,
          onTap: () {
            if (bValue.collect) {
              bValue.deleteBrowserCollectionUrl();
            } else {
              bValue.addBrowserCollection(context);
            }
          },
        ),
        _toolbarIconButton(
          Icons.history,
          tooltip: S.of(context).g_browser_key18,
          onTap: () => _navigateAndLoad(bValue, const BrowserHistoryPage()),
        ),
        _toolbarAssetButton(
          "note",
          tooltip: S.of(context).g_browser_key3,
          onTap: () => _navigateAndLoad(bValue, BrowserCollectionList()),
        ),
        if (Platform.isAndroid)
          _toolbarIconButton(
            Icons.explore,
            tooltip: S.of(context).g_browser_key24,
            onTap: () => _navigateAndLoad(bValue, const DAppDirectoryPage()),
          ),
        _toolbarAssetButton(
          "setting",
          tooltip: S.of(context).g_key_94,
          onTap: () async {
            final wv = bValue.wvcList[bValue.wListIndex];
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BrowserSetting(webViewController: wv),
              ),
            );
            if (!mounted) return;
            bValue.getBrowserSetting();
          },
        ),
        if (ref.watch(
          wcpBridgeProvider.select(
            (w) => w.walletConnectState == WalletConnectState.connect,
          ),
        ))
          _buildWalletConnectButton(),
      ]),
    );
  }

  Widget _buildWalletConnectButton() {
    return _toolbarButton(
      onTap: () => WalletConnectSheet.show(context, ""),
      tooltip: S.of(context).g_wc_sessions,
      child: Image.asset(
        "assets/wallet/WalletConnect.png",
        width: 20.0,
        height: 20.0,
        color: _buttonColor(),
      ),
    );
  }

  Widget _buildTabListToolbar(BrowserProvider bValue) {
    return Container(
      alignment: Alignment.center,
      height: AppTouch.scaled(100),
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
      child: Row(
        children: [
          _tabToolbarItem(
            onTap: () async {
              final confirmed = await AppDialog.confirm(
                context,
                title: S.of(context).g_browser_key16,
                message: S.of(context).g_ui3_close_all_tabs_confirm,
                confirmText: S.of(context).g_browser_key16,
                danger: true,
              );
              if (!confirmed || !mounted) return;
              bValue.cleanWList();
            },
            child: Text(
              S.of(context).g_browser_key16,
              style: AppTypography.bodySm.copyWith(
                color: _buttonOnTintColor(),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          _tabToolbarItem(
            onTap: bValue.wListAdd,
            child: Image.asset(
              "assets/browser/add.png",
              semanticLabel: S.of(context).g_a11y_new_tab,
              color: _buttonOnTintColor(),
              width: 20.0,
              height: 20.0,
            ),
          ),
          _tabToolbarItem(
            onTap: () => bValue.setShowWList(false),
            child: Text(
              S.of(context).g_browser_key17,
              style: AppTypography.bodySm.copyWith(
                color: _buttonOnTintColor(),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// A single pill button in the tab list toolbar.
  Widget _tabToolbarItem({required VoidCallback onTap, required Widget child}) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.space2),
        child: Material(
          color: AppColorTokens.of(context).brandSubtle,
          borderRadius: AppRadius.brPill,
          child: InkWell(
            onTap: onTap,
            borderRadius: AppRadius.brPill,
            child: Container(
              alignment: Alignment.center,
              height: AppTouch.target,
              child: child,
            ),
          ),
        ),
      ),
    );
  }

  /// Toolbar button with an asset image from `assets/browser/`.
  Widget _toolbarAssetButton(
    String assetName, {
    required String tooltip,
    VoidCallback? onTap,
    Color? color,
  }) {
    return _toolbarButton(
      onTap: onTap,
      tooltip: tooltip,
      child: Image.asset(
        "assets/browser/$assetName.png",
        // Toolbar PNGs are white with alpha; tint them to the theme accent so
        // every enabled browser action follows the user-selectable color.
        color: color ?? _buttonColor(),
        width: 20.0,
        height: 20.0,
      ),
    );
  }

  /// Toolbar button with a Material icon.
  Widget _toolbarIconButton(
    IconData icon, {
    required String tooltip,
    VoidCallback? onTap,
  }) {
    return _toolbarButton(
      onTap: onTap,
      tooltip: tooltip,
      child: Icon(icon, color: _buttonColor(), size: 20.0),
    );
  }

  /// Spreads toolbar buttons evenly, but never narrower than the 44pt minimum:
  /// when the screen is too narrow for that, the row scrolls horizontally.
  Widget _toolbarRow(List<Widget> buttons) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final minWidth = AppTouch.minTarget * buttons.length;
        if (constraints.maxWidth >= minWidth) {
          return Row(children: buttons);
        }
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SizedBox(
            width: minWidth,
            child: Row(children: buttons),
          ),
        );
      },
    );
  }

  /// Shared toolbar button layout used by both asset and icon variants.
  Widget _toolbarButton({
    VoidCallback? onTap,
    required String tooltip,
    required Widget child,
  }) {
    return Expanded(
      child: Tooltip(
        message: tooltip,
        child: InkWell(
          onTap: onTap,
          child: Container(
            alignment: Alignment.center,
            // 44pt on every width (40.0 is 40pt@375, 34pt@320).
            height: AppTouch.target,
            width: AppSpacing.space16,
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space2,
              vertical: AppSpacing.space4,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
