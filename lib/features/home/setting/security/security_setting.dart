import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/home/setting/change_email_page.dart';
import 'package:n42_wallet/features/home/setting/security/gesture_password_page.dart';
import 'package:n42_wallet/features/home/setting/security/google_auth_setup_page.dart';
import 'package:n42_wallet/features/home/widgets/face_recognition_public.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/generated/l10n.dart';

import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

part 'security_setting_widgets.dart';

class SecuritySetting extends ConsumerStatefulWidget {
  const SecuritySetting({super.key});

  @override
  ConsumerState<SecuritySetting> createState() => _SecuritySettingState();
}

class _SecuritySettingState extends ConsumerState<SecuritySetting> {
  Map<String, dynamic> securityMap = {
    "email": false,
    "google": false,
    "face": false,
    "gesture": false,
    "gesturePwd": "",
    "googleSecret": "",
  };

  bool checkBiometrics = true;

  /// Whether the user has passed the page-entry biometric gate.
  /// Stays false (shows loader) until auth succeeds or face is not enabled.
  bool _pageAccessGranted = false;

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    Map<String, dynamic>? s = await SPUtil().getSecurity();
    if (!mounted) return;
    if (s != null) {
      Map<String, dynamic>? userSecurityMap =
          s[AppGlobals.userInfo?.uuid ?? ""];
      if (userSecurityMap != null) {
        setState(() {
          securityMap['email'] = userSecurityMap['email'];
          securityMap['google'] = userSecurityMap['google'];
          securityMap['face'] = userSecurityMap['face'] ?? false;
          securityMap['gesture'] = userSecurityMap['gesture'] ?? false;
          securityMap['gesturePwd'] = userSecurityMap['gesturePwd'] ?? '';
          securityMap['google'] = userSecurityMap['google'] ?? false;
          securityMap['googleSecret'] = userSecurityMap['googleSecret'] ?? '';
        });
      }
    }
    await initFace();

    // If face/biometric lock is enabled, require auth before showing page content.
    if (securityMap['face'] == true) {
      final result = await FaceRecognitionPublic().authenticateWithBiometrics();
      if (!mounted) return;
      if (result == BiometricAuthResult.success) {
        setState(() => _pageAccessGranted = true);
      } else {
        Navigator.of(context).pop();
      }
    } else {
      if (!mounted) return;
      setState(() => _pageAccessGranted = true);
    }
  }

  Future<void> initFace() async {
    FaceRecognitionPublic frp = FaceRecognitionPublic();
    checkBiometrics = await frp.checkBiometrics();
    if (!mounted) return;
    setState(() {});
  }

  Future<void> saveSecurity() async {
    SPUtil sPUtils = SPUtil();
    Map<String, dynamic>? s = await sPUtils.getSecurity();
    s ??= {};
    s[AppGlobals.userInfo?.uuid ?? ""] = securityMap;
    await sPUtils.setSecurity(s);
    if (!mounted) return;
    setState(() {});
  }

  /// Turning off gesture / Google verification wipes the saved setup, so it
  /// needs an explicit confirmation.
  Future<bool> _confirmTurnOff() async {
    if (!mounted) return false;
    return AppDialog.confirm(
      context,
      title: S.of(context).g_ui3_turn_off_verification_title,
      message: S.of(context).g_ui3_turn_off_verification_message,
      confirmText: S.of(context).g_ui3_turn_off,
      danger: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Scaffold(
      appBar: AppBarWidget(text: s.s_key_11),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSpacing.space8),
          // Nothing about the settings is shown before the entry check.
          child: _pageAccessGranted ? _buildContent(s) : buildSkeleton(),
        ),
      ),
    );
  }

  Widget _buildContent(S s) {
    final biometricsOn = securityMap['face'] == true;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        buildSectionTitle(s.g_ui3_account_security),
        AppCard(
          padding: EdgeInsets.zero,
          child: buildNavigationWidget(
            title: s.g_ui_change_email,
            subtitle:
                AppGlobals.currentUserEmail ?? s.g_ui3_update_account_email,
            icon: Icons.mail_outline,
            onTap: () {
              // 未登录门禁:uuid/token 为空时后端请求必然无效
              if (AppGlobals.userInfo == null) {
                ToastUtils.show(S.of(context).g_key_error_12);
                return;
              }
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ChangeEmailPage()),
              );
            },
          ),
        ),
        SizedBox(height: AppSpacing.space12),
        buildSectionTitle(s.g_lock_key26),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              buildOpenWidget(
                s.g_lock_key1,
                s.g_lock_key27,
                securityMap['face'],
                (value) async {
                  if (value) {
                    // Must pass biometric auth before enabling face lock.
                    final result = await FaceRecognitionPublic()
                        .authenticateWithBiometrics();
                    if (result != BiometricAuthResult.success) return;
                  }
                  securityMap['face'] = value;
                  saveSecurity();
                  setState(() {});
                },
                icon: Icons.fingerprint_rounded,
                enabled: checkBiometrics,
                switchKey: const ValueKey<String>('security_face_toggle'),
              ),
              if (checkBiometrics == false)
                buildFollowUp(
                  message: s.g_lock_key7,
                  label: s.g_face_5,
                  onPressed: () async {
                    await openAppSettings();
                    if (!mounted) return;
                    initFace();
                  },
                ),
              buildDivider(),
              buildOpenWidget(
                s.g_lock_key16,
                s.g_lock_key29,
                securityMap['gesture'] as bool,
                (value) async {
                  if (value) {
                    final result = await Navigator.push<String?>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const GesturePasswordPage(),
                      ),
                    );
                    if (result != null && result.isNotEmpty) {
                      securityMap['gesture'] = true;
                      securityMap['gesturePwd'] = result;
                      saveSecurity();
                    }
                  } else {
                    if (!await _confirmTurnOff()) return;
                    securityMap['gesture'] = false;
                    securityMap['gesturePwd'] = '';
                    saveSecurity();
                  }
                  setState(() {});
                },
                icon: Icons.gesture_rounded,
                enabled: biometricsOn,
              ),
              if (securityMap['gesture'] == true)
                buildFollowUp(
                  label: s.g_lock_key22,
                  onPressed: () async {
                    final result = await Navigator.push<String?>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GesturePasswordPage(
                          oldPassword: securityMap['gesturePwd'] as String,
                        ),
                      ),
                    );
                    if (result != null && result.isNotEmpty) {
                      securityMap['gesturePwd'] = result;
                      saveSecurity();
                      setState(() {});
                    }
                  },
                ),
              buildDivider(),
              buildOpenWidget(
                s.g_google_auth_key1,
                s.g_google_auth_key5,
                securityMap['google'] as bool,
                (value) async {
                  if (value) {
                    final result = await Navigator.push<String?>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const GoogleAuthSetupPage(),
                      ),
                    );
                    if (result != null && result.isNotEmpty) {
                      securityMap['google'] = true;
                      securityMap['googleSecret'] = result;
                      saveSecurity();
                    }
                  } else {
                    if (!await _confirmTurnOff()) return;
                    securityMap['google'] = false;
                    securityMap['googleSecret'] = '';
                    saveSecurity();
                  }
                  setState(() {});
                },
                icon: Icons.pin_outlined,
                enabled: biometricsOn,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
