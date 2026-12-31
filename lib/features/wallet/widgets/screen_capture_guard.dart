import 'dart:async';

import 'package:flutter/widgets.dart';
// Not part of the public n42_chat API; the native channel is shared, so the
// host must go through the same service to respect the user's own setting.
// ignore: implementation_imports
import 'package:n42_chat/src/core/services/screenshot_protection_service.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';

/// Blocks screenshots and screen recording while [child] is on screen.
class ScreenCaptureGuard extends StatefulWidget {
  const ScreenCaptureGuard({super.key, required this.child});

  final Widget child;

  @visibleForTesting
  static Future<void> Function(bool block) apply = _applyNative;

  static Future<void> _applyNative(bool block) async {
    final service = ScreenshotProtectionService.instance;
    if (!block) return service.restoreDefault();
    // Loads the user's setting, which restoreDefault returns to.
    await service.initialize();
    await service.enableForSession();
  }

  @override
  State<ScreenCaptureGuard> createState() => _ScreenCaptureGuardState();
}

class _ScreenCaptureGuardState extends State<ScreenCaptureGuard> {
  // Shared by all guards: when one replaces another, the old one must not lift
  // the protection, and native calls must land in order.
  static int _active = 0;
  static bool _blocked = false;
  static bool _syncing = false;

  static Future<void> _sync() async {
    if (_syncing) return;
    _syncing = true;
    while (_blocked != _active > 0) {
      _blocked = !_blocked;
      try {
        await ScreenCaptureGuard.apply(_blocked);
      } catch (e) {
        AppLogger.w('ScreenCaptureGuard', 'apply failed: ${e.runtimeType}');
      }
    }
    _syncing = false;
  }

  @override
  void initState() {
    super.initState();
    _active++;
    _sync();
  }

  @override
  void dispose() {
    _active--;
    _sync();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
