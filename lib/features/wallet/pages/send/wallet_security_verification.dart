import 'dart:io';

import '../../models/wallet_info.dart';

import 'package:flutter/foundation.dart' show mapEquals;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gesture_password_widget/gesture_password_widget.dart';
import 'package:n42_wallet/core/security/totp_util.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart' as auth_android;
import 'package:local_auth_darwin/local_auth_darwin.dart' as auth_ios;
import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/core/storage/secure_preferences.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_manage/edit_wallet_password.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:n42_wallet/generated/l10n.dart';

part 'wallet_security_verification_widgets.dart';
part 'wallet_security_verification_sections.dart';

class WalletSecurityVerification extends ConsumerStatefulWidget {
  const WalletSecurityVerification({
    super.key,
    this.walletInfo,
    this.walletIndex,
    this.title,
  });
  final WalletInfo? walletInfo;
  final int? walletIndex;
  final String? title;

  @override
  ConsumerState<WalletSecurityVerification> createState() =>
      _WalletSecurityVerificationState();
}

class _WalletSecurityVerificationState
    extends ConsumerState<WalletSecurityVerification> {
  final TextEditingController pwdTextEditingController =
      TextEditingController();

  late final String _owner;
  late final String _userId;
  late final WalletInfo _target;
  late final String? _walletId;
  int _generation = 0;
  bool _ready = false;
  bool obscure = true;
  String pwdErrorMessage = '';
  String faceErrorMessage = '';
  String gestureErrorMessage = '';
  String googleAuthErrorMessage = '';
  int faceCheck = 0; // 0未验证，1验证成功，2验证失败
  int gestureCheck = 0; // 0未验证，1验证成功，2验证失败
  int googleAuthCheck = 0; // 0未验证，1验证成功，2验证失败
  Load load = Load.finish;
  bool showWalletPassword = false;

  Map<String, dynamic> securityMap = {
    'face': false,
    'gesture': false,
    'gesturePwd': '',
    'google': false,
    'googleSecret': '',
  };

  @override
  void initState() {
    super.initState();
    _owner = AppGlobals.walletStorageUuid;
    _userId = AppGlobals.userInfo?.uuid ?? '';
    try {
      _target = _wallet;
    } on StateError {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && ModalRoute.of(context)?.isCurrent == true) {
          Navigator.pop(context, false);
        }
      });
      return;
    }
    _walletId = _target.walletUuid;
    initSecurity();
  }

  @override
  void dispose() {
    pwdTextEditingController.dispose();
    super.dispose();
  }

  bool get _current {
    if (!mounted ||
        _owner != AppGlobals.walletStorageUuid ||
        _userId != (AppGlobals.userInfo?.uuid ?? '')) {
      return false;
    }
    try {
      return identical(_target, _wallet) && _walletId == _target.walletUuid;
    } on StateError {
      return false;
    }
  }

  Future<void> initSecurity() async {
    final generation = ++_generation;
    _ready = false;
    faceCheck = gestureCheck = googleAuthCheck = 0;
    pwdTextEditingController.clear();
    try {
      final factors = await SecurePreferences.instance.approvalFactors(_userId);
      if (!_current || generation != _generation) return;
      setState(() {
        securityMap = factors;
        showWalletPassword = (_target.password ?? '').isNotEmpty;
        _ready = true;
      });
    } catch (_) {
      if (mounted &&
          generation == _generation &&
          ModalRoute.of(context)?.isCurrent == true) {
        Navigator.pop(context, false);
      }
    }
  }

  WalletInfo get _wallet =>
      widget.walletInfo ?? ref.read(wapBridgeProvider).walletInfo;

  bool checkPwd() {
    final String pwdStr = pwdTextEditingController.text;
    final String oldPwdStr = _wallet.password ?? '';
    final bool match = oldPwdStr.isNotEmpty && oldPwdStr == pwdStr;
    setState(() => pwdErrorMessage = match ? '' : S.of(context).g_key_t_34);
    return match;
  }

  void closeKeyboard() {
    FocusScope.of(context).unfocus();
  }

  Future<void> faceVerification() async {
    final LocalAuthentication auth = LocalAuthentication();
    await _checkBiometrics(auth);
  }

  Future<void> _checkBiometrics(LocalAuthentication auth) async {
    bool canCheck;
    try {
      canCheck = await auth.canCheckBiometrics;
    } on PlatformException catch (_) {
      canCheck = false;
    }
    if (!mounted) return;
    if (canCheck) {
      final available = await auth.getAvailableBiometrics();
      if (!mounted) return;
      canCheck = available.any(
        const {
          BiometricType.face,
          BiometricType.strong,
          BiometricType.weak,
          BiometricType.fingerprint,
        }.contains,
      );
    }
    if (!mounted) return;
    if (!canCheck) {
      setState(() => faceErrorMessage = S.of(context).g_lock_key7);
      return;
    }
    setState(() => faceErrorMessage = '');
    await _authenticateWithBiometrics(auth);
  }

  Future<void> _authenticateWithBiometrics(LocalAuthentication auth) async {
    final generation = _generation;
    bool authenticated;
    try {
      final authMessage = Platform.isIOS
          ? auth_ios.IOSAuthMessages(
              cancelButton: S.of(context).g_key_79,
              localizedFallbackTitle: S.of(context).g_face_8,
            )
          : auth_android.AndroidAuthMessages(
              signInHint: S.of(context).g_face_1,
              cancelButton: S.of(context).g_key_79,
              signInTitle: S.of(context).g_face_7,
            );
      authenticated = await auth.authenticate(
        localizedReason: S.of(context).g_face_10,
        biometricOnly: true,
        persistAcrossBackgrounding: true,
        authMessages: [authMessage],
      );
    } catch (_) {
      if (!_current || generation != _generation) return;
      setState(() {
        faceCheck = 2;
        faceErrorMessage = S.of(context).g_lock_key6;
      });
      return;
    }
    if (!_current || generation != _generation) return;
    setState(() {
      faceCheck = authenticated ? 1 : 2;
      faceErrorMessage = authenticated ? '' : S.of(context).g_lock_key6;
    });
  }

  Future<void> pushSetting() async {
    await Navigator.pushNamed(context, '/securitySetting');
    if (!mounted) return;
    initSecurity();
  }

  Future<void> pushEditWallet() async {
    if (!_ready || !_current) return;
    final int wIndex =
        widget.walletIndex ?? ref.read(wapBridgeProvider).walletIndex;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditWalletPassword(_target, wIndex),
      ),
    );
    if (!mounted) return;
    initSecurity();
  }

  Future<bool> _pageBack() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context, false);
    } else {
      SystemNavigator.pop();
    }
    return Future.value(false);
  }

  /// 重置 loading 状态
  void _finishLoading() => setState(() => load = Load.finish);

  void gestureVerification(String value) {
    final pwd = securityMap['gesturePwd'] as String;
    if (pwd.isNotEmpty && value == pwd) {
      setState(() {
        gestureCheck = 1;
        gestureErrorMessage = '';
      });
    } else {
      setState(() {
        gestureCheck = 2;
        gestureErrorMessage = S.of(context).g_lock_key6;
      });
    }
  }

  void googleAuthVerify(String code) {
    final secret = securityMap['googleSecret'] as String;
    if (TotpUtil.verify(secret, code)) {
      setState(() {
        googleAuthCheck = 1;
        googleAuthErrorMessage = '';
      });
    } else {
      setState(() {
        googleAuthCheck = 2;
        googleAuthErrorMessage = S.of(context).g_google_auth_key6;
      });
    }
  }

  bool get _anySecurityEnabled =>
      showWalletPassword ||
      securityMap['face'] == true ||
      securityMap['gesture'] == true ||
      securityMap['google'] == true;

  Future<void> _onConfirm() async {
    closeKeyboard();
    if (load == Load.loading || !_anySecurityEnabled || !_ready || !_current) {
      return;
    }

    if (securityMap['face'] == true) {
      if (faceCheck != 1) {
        setState(() => faceErrorMessage = S.of(context).verification);
        return;
      }
      setState(() => faceErrorMessage = '');
    }

    if (securityMap['gesture'] == true) {
      if (gestureCheck != 1) {
        setState(() => gestureErrorMessage = S.of(context).verification);
        return;
      }
      setState(() => gestureErrorMessage = '');
    }

    if (securityMap['google'] == true) {
      if (googleAuthCheck != 1) {
        setState(() => googleAuthErrorMessage = S.of(context).verification);
        return;
      }
      setState(() => googleAuthErrorMessage = '');
    }

    setState(() => load = Load.loading);

    final generation = _generation;
    Map<String, dynamic>? factors;
    try {
      factors = await SecurePreferences.instance.approvalFactors(_userId);
    } catch (_) {
      // An unavailable local store cannot authorize a wallet operation.
    }
    if (!mounted) return;
    if (generation != _generation ||
        ModalRoute.of(context)?.isCurrent != true) {
      _finishLoading();
      return;
    }
    if (!_current ||
        !mapEquals(securityMap, factors) ||
        showWalletPassword != (_target.password ?? '').isNotEmpty) {
      Navigator.pop(context, false);
      return;
    }
    if (showWalletPassword && !checkPwd()) {
      _finishLoading();
      return;
    }

    if (!mounted) return;
    _finishLoading();
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _pageBack();
      },
      child: Scaffold(
        appBar: AppBarWidget(
          text: widget.title ?? S.of(context).s_key_11,
          actions: [
            AppTapArea(
              onTap: pushSetting,
              tooltip: S.of(context).g_key_94,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
                child: Image.asset(
                  'assets/img/Setting.png',
                  color: AppColorTokens.of(context).textPrimary,
                  width: ScreenUtil().setWidth(40.0),
                  height: ScreenUtil().setWidth(40.0),
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: Stack(
            children: [
              Positioned.fill(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(AppSpacing.space8),
                  child: Column(children: _buildVerificationWidgets()),
                ),
              ),
              Positioned(
                left: 0,
                bottom: 0,
                right: 0,
                child: _buildBottomBar(_anySecurityEnabled),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
