// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/features/browser/api/browser_api.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// Categories of locally stored browser data that the user can clear.
enum BrowserDataKind { cache, cookies, history, searchHistory, bookmarks }

/// Clears selected browser data from both the WebView storage and the
/// browser SQLite tables.
///
/// When no active [WebViewController] is supplied (e.g. opening Browser
/// settings from the app Settings page), a temporary controller is created.
/// Its cache / WebStorage APIs act on the app-wide WebView data store on both
/// WKWebView and Android WebView, so clearing works from any entry point.
class BrowserDataCleaner {
  BrowserDataCleaner({
    WebViewController? controller,
    BrowserApi? browserApi,
    WebViewController Function()? controllerFactory,
  }) : _controller = controller,
       _api = browserApi ?? BrowserApi(),
       _controllerFactory = controllerFactory;

  final WebViewController? _controller;
  final BrowserApi _api;
  final WebViewController Function()? _controllerFactory;

  Future<void> clear(Set<BrowserDataKind> kinds) async {
    if (kinds.isEmpty) return;

    if (kinds.contains(BrowserDataKind.cache) ||
        kinds.contains(BrowserDataKind.cookies)) {
      final controller =
          _controller ?? _controllerFactory?.call() ?? WebViewController();
      if (kinds.contains(BrowserDataKind.cache)) {
        await controller.clearCache();
      }
      if (kinds.contains(BrowserDataKind.cookies)) {
        await controller.clearLocalStorage();
      }
    }

    if (kinds.contains(BrowserDataKind.history)) {
      await _api.clearBrowserHistory();
    }
    if (kinds.contains(BrowserDataKind.searchHistory)) {
      await _api.deleteBrowserSearchHistory();
    }
    if (kinds.contains(BrowserDataKind.bookmarks)) {
      await _api.clearBrowserCollection();
    }
  }
}
