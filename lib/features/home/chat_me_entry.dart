import 'dart:async';

import 'package:flutter/material.dart';
import 'package:n42_chat/n42_chat.dart';

/// Enters the chat shell on its "Me" tab.
///
/// The chat package exposes only [N42Chat.chatWidget] (which always starts on
/// the Messages tab) and [N42Chat.profileWidget] (a bottom-tab page whose
/// AppBar hardcodes `showBackButton: false`). Pushing the latter from the host
/// drawer produces an isolated "Me" route with no visible way back. Entering
/// through the chat shell and selecting its Me tab yields the normal Me page,
/// with both the bottom navigation bar and the visible back-to-host arrow.
class ChatMeEntry extends StatefulWidget {
  const ChatMeEntry({super.key, this.chatBuilder, this.openMyQrCode = false});

  /// Overrides the chat shell widget; mainly used by tests.
  final WidgetBuilder? chatBuilder;

  /// After landing on the Me tab, open the chat's native "My QR Code" page
  /// (the small QR icon on the right of the profile card).
  final bool openMyQrCode;

  @override
  State<ChatMeEntry> createState() => _ChatMeEntryState();
}

class _ChatMeEntryState extends State<ChatMeEntry> {
  static const _meTabKey = ValueKey<String>('chat_tab_3');
  static const _pollInterval = Duration(milliseconds: 80);
  // ~6s covers async auth restoration on a cold start.
  static const _maxAttempts = 75;

  Timer? _timer;
  int _attempts = 0;
  bool _meTabSelected = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(_pollInterval, (_) => _poll());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _poll() {
    _attempts++;
    if (!mounted || _attempts > _maxAttempts) {
      _timer?.cancel();
      return;
    }
    if (!_meTabSelected) {
      final meTab = _findMeTab(context as Element);
      if (meTab == null) return;
      _meTabSelected = true;
      meTab.onTap?.call();
      if (!widget.openMyQrCode) {
        _timer?.cancel();
      }
      return;
    }
    final qrButton = _findMyQrCodeButton(context as Element);
    if (qrButton == null) return;
    _timer?.cancel();
    qrButton.onTap?.call();
  }

  InkWell? _findMeTab(Element root) {
    InkWell? found;
    void visit(Element element) {
      if (found != null) return;
      final widget = element.widget;
      if (widget is InkWell && widget.key == _meTabKey) {
        found = widget;
        return;
      }
      element.visitChildren(visit);
    }

    visit(root);
    return found;
  }

  /// Locates the "My QR Code" N42TapArea in the Me profile card by its
  /// Icons.qr_code_2 child, then walks up to the nearest InkWell with onTap.
  InkWell? _findMyQrCodeButton(Element root) {
    Element? qrIcon;
    void visit(Element element) {
      if (qrIcon != null) return;
      final widget = element.widget;
      if (widget is Icon && widget.icon == Icons.qr_code_2) {
        qrIcon = element;
        return;
      }
      element.visitChildren(visit);
    }

    visit(root);
    InkWell? found;
    qrIcon?.visitAncestorElements((ancestor) {
      final widget = ancestor.widget;
      if (widget is InkWell && widget.onTap != null) {
        found = widget;
        return false;
      }
      return true;
    });
    return found;
  }

  @override
  Widget build(BuildContext context) {
    return widget.chatBuilder?.call(context) ?? N42Chat.chatWidget();
  }
}
