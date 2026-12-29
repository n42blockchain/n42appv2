import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/core/security/auto_lock_service.dart';
import 'package:n42_wallet/core/security/phishing_detector.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/browser/pages/connected_dapps_page.dart';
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
  bool _phishingEnabled = true;
  bool _autoLockEnabled = false;

  /// Whether the user has passed the page-entry biometric gate.
  /// Stays false (shows loader) until auth succeeds or face is not enabled.
  bool _pageAccessGranted = false;

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    final s = await SPUtil().getSecurity();
    if (!mounted) return;
    if (s != null) {
      final userSecurityMap = s[AppGlobals.userInfo?.uuid ?? ""];
      if (userSecurityMap != null) {
        setState(() {
          securityMap['email'] = userSecurityMap['email'];
          securityMap['google'] = userSecurityMap['google'] ?? false;
          securityMap['face'] = userSecurityMap['face'] ?? false;
          securityMap['gesture'] = userSecurityMap['gesture'] ?? false;
          securityMap['gesturePwd'] = userSecurityMap['gesturePwd'] ?? '';
          securityMap['googleSecret'] = userSecurityMap['googleSecret'] ?? '';
        });
      }
    }
    await initFace();
    final phishing = await SPUtil().getPhishingProtectionEnabled();
    final autoLock = await SPUtil().getAutoLockEnabled();
    if (!mounted) return;
    setState(() {
      _phishingEnabled = phishing;
      _autoLockEnabled = autoLock;
    });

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
    final frp = FaceRecognitionPublic();
    checkBiometrics = await frp.checkBiometrics();
    if (!mounted) return;
    setState(() {});
  }

  Future<void> saveSecurity() async {
    final sPUtils = SPUtil();
    final s = await sPUtils.getSecurity() ?? <String, dynamic>{};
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

  Future<void> _setFace(bool value) async {
    if (value) {
      final result = await FaceRecognitionPublic().authenticateWithBiometrics();
      if (result != BiometricAuthResult.success) return;
    }
    securityMap['face'] = value;
    await saveSecurity();
  }

  @override
  Widget build(BuildContext context) {
    if (!_pageAccessGranted) {
      return Scaffold(
        appBar: AppBarWidget(text: S.of(context).s_key_11),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final s = S.of(context);
    final faceEnabled = securityMap['face'] == true;
    final gestureEnabled = securityMap['gesture'] == true;
    final googleEnabled = securityMap['google'] == true;
    final verificationHint = checkBiometrics
        ? s.g_security_enable_face_first
        : s.g_lock_key7;
    final verificationHintAction = checkBiometrics
        ? () => _setFace(true)
        : () async {
            await openAppSettings();
            if (!mounted) return;
            initFace();
          };

    return Scaffold(
      appBar: AppBarWidget(text: s.s_key_11),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildSectionTitle(
                s.g_security_overview_title,
                icon: Icons.shield_outlined,
              ),
              buildProtectionOverview(),
              SizedBox(height: AppSpacing.space8),
              buildSectionTitle(
                s.g_ui3_account_security,
                icon: Icons.person_outline_rounded,
              ),
              AppCard(
                padding: EdgeInsets.zero,
                child: buildNavigationWidget(
                  icon: Icons.mail_outline,
                  title: s.g_ui_change_email,
                  subtitle:
                      AppGlobals.currentUserEmail ??
                      s.g_ui3_update_account_email,
                  onTap: () {
                    // 未登录门禁:uuid/token 为空时后端请求必然无效
                    if (AppGlobals.userInfo == null) {
                      ToastUtils.show(s.g_key_error_12);
                      return;
                    }
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ChangeEmailPage(),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: AppSpacing.space8),
              buildSectionTitle(
                s.g_lock_key26,
                icon: Icons.lock_outline_rounded,
              ),
              AppCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    buildSettingTile(
                      icon: Icons.fingerprint_rounded,
                      title: s.g_lock_key1,
                      subtitle: s.g_lock_key27,
                      value: faceEnabled,
                      enabled: checkBiometrics,
                      hint: checkBiometrics ? null : s.g_lock_key7,
                      hintAction: checkBiometrics
                          ? null
                          : verificationHintAction,
                      switchKey: const ValueKey<String>('security_face_toggle'),
                      onChanged: _setFace,
                    ),
                    _tileDivider(),
                    buildSettingTile(
                      icon: Icons.pattern_rounded,
                      title: s.g_lock_key16,
                      subtitle: s.g_lock_key29,
                      value: gestureEnabled,
                      enabled: faceEnabled,
                      hint: faceEnabled ? null : verificationHint,
                      hintAction: faceEnabled ? null : verificationHintAction,
                      switchKey: const ValueKey<String>(
                        'security_gesture_toggle',
                      ),
                      onChanged: (value) async {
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
                      extra: gestureEnabled
                          ? Align(
                              alignment: Alignment.centerRight,
                              child: AppButton(
                                label: s.g_lock_key22,
                                variant: AppButtonVariant.text,
                                expand: false,
                                onPressed: () async {
                                  final result = await Navigator.push<String?>(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => GesturePasswordPage(
                                        oldPassword:
                                            securityMap['gesturePwd'] as String,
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
                            )
                          : null,
                    ),
                    _tileDivider(),
                    buildSettingTile(
                      icon: Icons.pin_rounded,
                      title: s.g_google_auth_key1,
                      subtitle: s.g_google_auth_key5,
                      value: googleEnabled,
                      enabled: faceEnabled,
                      hint: faceEnabled ? null : verificationHint,
                      hintAction: faceEnabled ? null : verificationHintAction,
                      switchKey: const ValueKey<String>(
                        'security_google_toggle',
                      ),
                      onChanged: (value) async {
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
                    ),
                  ],
                ),
              ),
              SizedBox(height: AppSpacing.space8),
              buildSectionTitle(
                s.g_security_browser_section,
                icon: Icons.gpp_good_outlined,
              ),
              AppCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    buildSettingTile(
                      icon: Icons.gpp_good_outlined,
                      title: s.g_security_phishing_title,
                      subtitle: s.g_security_phishing_desc,
                      value: _phishingEnabled,
                      switchKey: const ValueKey<String>(
                        'security_phishing_toggle',
                      ),
                      onChanged: (value) async {
                        PhishingDetector.instance.setEnabled(value);
                        await SPUtil().setPhishingProtectionEnabled(value);
                        if (!mounted) return;
                        setState(() => _phishingEnabled = value);
                      },
                    ),
                    _tileDivider(),
                    buildSettingTile(
                      icon: Icons.lock_clock_outlined,
                      title: s.g_security_auto_lock_setting_title,
                      subtitle: s.g_security_auto_lock_setting_desc,
                      value: _autoLockEnabled,
                      enabled: checkBiometrics,
                      hint: checkBiometrics ? null : s.g_lock_key7,
                      hintAction: checkBiometrics
                          ? null
                          : verificationHintAction,
                      switchKey: const ValueKey<String>(
                        'security_autolock_toggle',
                      ),
                      onChanged: (value) async {
                        await AutoLockService.instance.setEnabled(value);
                        if (!mounted) return;
                        setState(() => _autoLockEnabled = value);
                      },
                    ),
                    _tileDivider(),
                    buildNavigationWidget(
                      icon: Icons.link_off_rounded,
                      title: s.g_security_connected_dapps_title,
                      subtitle: s.g_security_connected_dapps_desc,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ConnectedDAppsPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: AppSpacing.space8),
            ],
          ),
        ),
      ),
    );
  }
}
