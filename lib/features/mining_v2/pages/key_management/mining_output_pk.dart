import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/mining_v2/api/mining_api.dart';
import 'package:n42_wallet/features/mining_v2/pages/key_management/data_encryption.dart';
import 'package:n42_wallet/core/providers/service_providers.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/main.dart' show globalProviderContainer;
import 'package:n42_wallet/generated/l10n.dart';

class MiningOutputPk extends StatefulWidget {
  final Map<String, dynamic>? value;
  const MiningOutputPk({this.value, super.key});

  @override
  State<MiningOutputPk> createState() => _MiningOutputPkState();
}

class _MiningOutputPkState extends State<MiningOutputPk> {
  final TextEditingController _pwdController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();
  final FocusNode _pwdFocus = FocusNode();
  final FocusNode _confirmFocus = FocusNode();
  String pwdErrorMessage = "";
  String confirmErrorMessage = "";

  bool _showEncryptResult = false;
  String _encryptedData = "";
  bool obscure = true;
  Load load = Load.finish;
  bool copyEncrypte = false;
  Map<String, dynamic>? encrypteData;
  Map<String, dynamic>? _localValue;

  Future<String> encryptData(String password) async {
    _localValue ??=
        widget.value ?? await MiningApi.init().generateBls12381Keypair();
    if (!mounted) return "";

    final walletService = globalProviderContainer.read(walletServiceProvider);
    if (walletService == null) return "";

    final credentials = await walletService.getCredentials(
      walletService.miningWalletIndex,
    );

    encrypteData = {
      'validator': _localValue,
      "privateKey": credentials.privateKey,
      "mnemonicWords": credentials.mnemonic,
    };
    return await encryptSecret(data: encrypteData!, password: password);
  }

  Future<void> _onConfirm() async {
    final pwd = _pwdController.text;
    final confirm = _confirmController.text;

    if (pwd.length != 8) {
      setState(() => pwdErrorMessage = S.of(context).g_mining_key_98(8));
      return;
    }
    if (pwd != confirm) {
      setState(
        () => confirmErrorMessage = S.of(context).g_key_passwords_not_match,
      );
      return;
    }

    setState(() {
      pwdErrorMessage = "";
      confirmErrorMessage = "";
      load = Load.loading;
    });

    try {
      _encryptedData = await encryptData(pwd);
      if (mounted) {
        setState(() {
          load = Load.finish;
          _showEncryptResult = true;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => load = Load.finish);
        ToastUtils.show('Encryption failed: $e');
      }
    }
  }

  void _copyEncryptedData() {
    Clipboard.setData(ClipboardData(text: _encryptedData));
    ToastUtils.show(S.of(context).copy);
    setState(() {
      copyEncrypte = true;
    });
  }

  Widget _buildObscureToggle() {
    return Container(
      width: AppSpacing.space12,
      height: AppSpacing.space12,
      alignment: Alignment.center,
      child: Image.asset(
        'assets/login/${obscure ? "icon_denglu_yincang" : "icon_denglu_xianshi"}.png',
        width: AppSpacing.space8,
        color: AppColorTokens.of(context).brand,
      ),
    );
  }

  void _toggleObscure() {
    setState(() {
      obscure = !obscure;
    });
  }

  @override
  void dispose() {
    _pwdController.dispose();
    _confirmController.dispose();
    _pwdFocus.dispose();
    _confirmFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (mounted) {
          Navigator.of(context).pop(copyEncrypte ? encrypteData : null);
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(S.of(context).g_mining_key_96)),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(AppSpacing.space8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!_showEncryptResult) ...[
                  Text(
                    S.of(context).g_mining_key_97,
                    style: AppTypography.headline.copyWith(
                      color: AppColorTokens.of(context).textPrimary,
                    ),
                  ),
                  SizedBox(height: AppSpacing.space2),
                  AppTextField(
                    variant: AppTextFieldVariant.filled,
                    controller: _pwdController,
                    focusNode: _pwdFocus,
                    hint: S.of(context).g_mining_key_98(8),
                    textInputAction: TextInputAction.next,
                    errorMessage: pwdErrorMessage,
                    onEditingComplete: () {
                      FocusScope.of(context).requestFocus(_confirmFocus);
                    },
                    obscure: obscure,
                    actions: [
                      AppFieldAction(
                        child: _buildObscureToggle(),
                        onTap: _toggleObscure,
                      ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.space12),
                  Text(
                    S.of(context).g_mining_key_99,
                    style: AppTypography.headline.copyWith(
                      color: AppColorTokens.of(context).textPrimary,
                    ),
                  ),
                  SizedBox(height: AppSpacing.space2),
                  AppTextField(
                    variant: AppTextFieldVariant.filled,
                    controller: _confirmController,
                    focusNode: _confirmFocus,
                    hint: S.of(context).rest_Confirm_password,
                    textInputAction: TextInputAction.done,
                    errorMessage: confirmErrorMessage,
                    onEditingComplete: () {
                      FocusScope.of(context).unfocus();
                    },
                    obscure: obscure,
                    actions: [
                      AppFieldAction(
                        child: _buildObscureToggle(),
                        onTap: _toggleObscure,
                      ),
                    ],
                  ),
                ],

                if (_showEncryptResult) ...[
                  Text(
                    S.of(context).g_mining_key_100,
                    style: AppTypography.title.copyWith(
                      color: AppColorTokens.of(context).textPrimary,
                    ),
                  ),
                  SizedBox(height: AppSpacing.space12),
                  Container(
                    padding: EdgeInsets.all(AppSpacing.space8),
                    decoration: BoxDecoration(
                      color: AppColorTokens.of(context).bgSurface,
                      borderRadius: AppRadius.brMd,
                    ),
                    width: double.infinity,
                    child: Text(
                      _encryptedData,
                      style: AppTypography.headline.copyWith(
                        color: AppColorTokens.of(context).textItem,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),

        bottomNavigationBar: SafeArea(
          child: Container(
            margin: EdgeInsets.all(AppSpacing.space8),
            width: double.infinity,
            height: AppTouch.target,
            child: AppButton(
              label: _showEncryptResult
                  ? S.of(context).g_mining_key_101
                  : S.of(context).g_key_78,
              loading: load == Load.loading,
              onPressed: _showEncryptResult ? _copyEncryptedData : _onConfirm,
            ),
          ),
        ),
      ),
    );
  }
}
