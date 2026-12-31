import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/core/security/totp_util.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:qr_flutter/qr_flutter.dart';

/// Google Authenticator 绑定页面
///
/// 返回值：绑定成功时 pop(secret 字符串)，取消时 pop(null)。
class GoogleAuthSetupPage extends StatefulWidget {
  const GoogleAuthSetupPage({super.key});

  @override
  State<GoogleAuthSetupPage> createState() => _GoogleAuthSetupPageState();
}

class _GoogleAuthSetupPageState extends State<GoogleAuthSetupPage> {
  late final String _secret;
  late final String _otpAuthUri;
  final TextEditingController _codeController = TextEditingController();
  String _errorMessage = '';
  bool _showManualKey = false;
  bool _completed = false;

  @override
  void initState() {
    super.initState();
    _secret = TotpUtil.generateSecret();
    final account =
        AppGlobals.currentUserEmail ?? AppGlobals.userInfo?.uuid ?? 'user';
    _otpAuthUri = TotpUtil.buildOtpAuthUri(secret: _secret, account: account);
  }

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  void _verify() {
    if (_completed) return;
    final code = _codeController.text.trim();
    if (TotpUtil.verify(_secret, code)) {
      _completed = true;
      Navigator.pop(context, _secret);
    } else {
      setState(() => _errorMessage = S.of(context).g_google_auth_key6);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    return Scaffold(
      appBar: AppBarWidget(text: s.g_google_auth_key1),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(AppSpacing.space8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppCard(
                      padding: EdgeInsets.all(AppSpacing.space8),
                      child: Column(
                        children: [
                          Text(
                            s.g_google_auth_key2,
                            textAlign: TextAlign.center,
                            style: AppTypography.body.copyWith(
                              color: c.textPrimary,
                            ),
                          ),
                          SizedBox(height: AppSpacing.space8),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: AppRadius.brLg,
                            ),
                            padding: EdgeInsets.all(AppSpacing.space6),
                            child: QrImageView(
                              data: _otpAuthUri,
                              version: QrVersions.auto,
                              size: 200.0,
                              backgroundColor: Colors.white,
                            ),
                          ),
                          SizedBox(height: AppSpacing.space4),
                          _buildManualKey(s, c),
                        ],
                      ),
                    ),
                    SizedBox(height: AppSpacing.space12),
                    Text(
                      s.g_google_auth_key4,
                      style: AppTypography.bodySm.copyWith(
                        color: c.textSecondary,
                      ),
                    ),
                    SizedBox(height: AppSpacing.space4),
                    _buildCodeField(c),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(AppSpacing.space8),
              child: AppButton(label: s.g_key_78, onPressed: _verify),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildManualKey(S s, AppColorTokens c) {
    return Material(
      type: MaterialType.transparency,
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _showManualKey = !_showManualKey),
            borderRadius: AppRadius.brMd,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: AppTouch.target),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      s.g_google_auth_key3,
                      style: AppTypography.bodySm.copyWith(
                        color: c.brandOnTint,
                      ),
                    ),
                  ),
                  Icon(
                    _showManualKey
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: c.brandOnTint,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
          if (_showManualKey)
            Ink(
              decoration: BoxDecoration(
                color: c.disabledBg,
                borderRadius: AppRadius.brLg,
              ),
              child: InkWell(
                onTap: () {
                  Clipboard.setData(ClipboardData(text: _secret));
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(s.copy),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
                borderRadius: AppRadius.brLg,
                child: Padding(
                  padding: EdgeInsets.all(AppSpacing.space6),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          _secret,
                          style: AppTypography.bodySm.copyWith(
                            color: c.textPrimary,
                            fontFamily: 'monospace',
                          ),
                        ),
                      ),
                      Icon(Icons.copy, color: c.textSecondary, size: 20),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCodeField(AppColorTokens c) {
    OutlineInputBorder border([Color? color]) => OutlineInputBorder(
      borderRadius: AppRadius.brLg,
      borderSide: color == null ? BorderSide.none : BorderSide(color: color),
    );
    // Wide digits: the code is read in groups from another screen.
    final digits = AppTypography.titleLg.copyWith(letterSpacing: 8);
    return TextField(
      controller: _codeController,
      keyboardType: TextInputType.number,
      textAlign: TextAlign.center,
      maxLength: 6,
      style: digits.copyWith(color: c.textPrimary),
      decoration: InputDecoration(
        filled: true,
        fillColor: c.bgSurface,
        counterText: '',
        hintText: '000000',
        hintStyle: digits.copyWith(color: c.textTertiary),
        errorText: _errorMessage.isEmpty ? null : _errorMessage,
        errorMaxLines: 3,
        errorStyle: AppTypography.footnote.copyWith(
          color: c.textOnTintOf(c.danger),
        ),
        enabledBorder: border(),
        focusedBorder: border(c.brand),
        errorBorder: border(c.danger),
        focusedErrorBorder: border(c.danger),
      ),
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      onChanged: (_) {
        if (_errorMessage.isNotEmpty) setState(() => _errorMessage = '');
      },
      onSubmitted: (_) => _verify(),
    );
  }
}
