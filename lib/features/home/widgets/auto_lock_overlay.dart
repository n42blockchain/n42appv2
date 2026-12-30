// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/home/widgets/face_recognition_public.dart';
import 'package:n42_wallet/core/security/auto_lock_service.dart';
import 'package:n42_wallet/generated/l10n.dart';

class AutoLockGate extends StatelessWidget {
  const AutoLockGate({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
    valueListenable: AutoLockService.instance.locked,
    child: child,
    builder: (context, locked, app) => Stack(
      fit: StackFit.expand,
      children: [
        Visibility(visible: !locked, maintainState: true, child: app!),
        if (locked)
          AutoLockOverlay(onUnlocked: AutoLockService.instance.unlock),
      ],
    ),
  );
}

/// Full-screen biometric gate shown when returning to a backgrounded app
/// with auto-lock enabled. Sits above the app's Navigator so no screen
/// content is visible before authentication succeeds.
class AutoLockOverlay extends StatefulWidget {
  const AutoLockOverlay({super.key, required this.onUnlocked});

  final VoidCallback onUnlocked;

  @override
  State<AutoLockOverlay> createState() => _AutoLockOverlayState();
}

class _AutoLockOverlayState extends State<AutoLockOverlay> {
  bool _authenticating = false;
  BiometricAuthResult? _lastResult;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _authenticate());
  }

  Future<void> _authenticate() async {
    if (_authenticating || !mounted) return;
    setState(() {
      _authenticating = true;
      _lastResult = null;
    });
    final finish = LocalAnalytics.instance.start(ProductMetric.walletUnlock);
    final result = await FaceRecognitionPublic().authenticateWithBiometrics();
    finish(
      result == BiometricAuthResult.success
          ? ProductResult.success
          : ProductResult.unknown,
    );
    if (!mounted) return;
    setState(() {
      _authenticating = false;
      _lastResult = result;
    });
    if (result == BiometricAuthResult.success) {
      widget.onUnlocked();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColorTokens.of(context);
    final s = S.of(context);
    final needsSetup =
        _lastResult == BiometricAuthResult.notEnrolled ||
        _lastResult == BiometricAuthResult.notAvailable;

    return Material(
      color: colors.bgBase,
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Padding(
              padding: AppSpacing.pageHorizontal,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: colors.brandSubtle,
                      borderRadius: AppRadius.brPill,
                    ),
                    child: Icon(
                      Icons.lock_outline_rounded,
                      size: 32,
                      color: colors.brandOnTint,
                    ),
                  ),
                  SizedBox(height: AppSpacing.space8),
                  Text(
                    s.g_security_auto_lock_title,
                    textAlign: TextAlign.center,
                    style: AppTypography.title.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                  SizedBox(height: AppSpacing.space4),
                  Text(
                    s.g_security_auto_lock_message,
                    textAlign: TextAlign.center,
                    style: AppTypography.body.copyWith(
                      color: colors.textSubtitle,
                    ),
                  ),
                  SizedBox(height: AppSpacing.space12),
                  AppButton(
                    label: s.g_security_auto_lock_unlock,
                    icon: Icons.fingerprint_rounded,
                    loading: _authenticating,
                    onPressed: _authenticate,
                  ),
                  if (needsSetup) ...[
                    SizedBox(height: AppSpacing.space4),
                    AppButton(
                      label: s.g_face_5,
                      variant: AppButtonVariant.text,
                      onPressed: () async {
                        await openAppSettings();
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
