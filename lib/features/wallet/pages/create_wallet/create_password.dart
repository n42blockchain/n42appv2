import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/features/utils/regular.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/create_wallet/create_finish.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';

class CreatePassword extends ConsumerStatefulWidget {
  final WalletInfo wInfo;
  final String createMetod; // Create, Import, PrivateKey
  const CreatePassword(this.wInfo, {this.createMetod = "Create", super.key});

  @override
  ConsumerState<CreatePassword> createState() => _CreatePasswordState();
}

class _CreatePasswordState extends ConsumerState<CreatePassword> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _uPasswordController = TextEditingController();
  final TextEditingController _uPasswordConfirmController =
      TextEditingController();
  final FocusNode _uPasswordFocusNode = FocusNode();
  final FocusNode _titleFocusNode = FocusNode();
  final FocusNode _uPasswordConfirmFocusNode = FocusNode();
  String titleErrorMessage = "";
  String uPasswordErrorMessage = "";
  String uPasswordConfirmErrorMessage = "";

  /// Blocks a second tap from pushing CreateFinish twice (two wallets).
  bool _submitting = false;

  @override
  void initState() {
    widget.wInfo.walletName =
        "Account${ref.read(wapBridgeProvider).walletInfoLsit.length + 1}";
    _titleController.text = widget.wInfo.walletName ?? "";
    super.initState();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _uPasswordController.dispose();
    _uPasswordConfirmController.dispose();
    _titleFocusNode.dispose();
    _uPasswordFocusNode.dispose();
    _uPasswordConfirmFocusNode.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    if (_submitting) return;
    final wName = _titleController.text.trim();
    final password = _uPasswordController.text.trim();
    final rPassword = _uPasswordConfirmController.text.trim();

    String titleErr = "", pwdErr = "", confirmErr = "";
    if (wName.isEmpty) {
      titleErr = S.of(context).g_key_wallet_c34;
    } else if (password.isEmpty) {
      pwdErr = S.of(context).g_key_21;
    } else if (!Regular().isPassword(password)) {
      pwdErr = S.of(context).rest_Choose_password;
    } else if (rPassword.isEmpty) {
      confirmErr = S.of(context).g_key_21;
    } else if (password != rPassword) {
      confirmErr = S.of(context).g_key_25;
    }

    titleErrorMessage = titleErr;
    uPasswordErrorMessage = pwdErr;
    uPasswordConfirmErrorMessage = confirmErr;

    final firstError = [
      titleErr,
      pwdErr,
      confirmErr,
    ].firstWhere((e) => e.isNotEmpty, orElse: () => "");
    if (firstError.isNotEmpty) {
      ToastUtils.show(firstError);
      setState(() {});
      return;
    }

    widget.wInfo.password = password;
    widget.wInfo.walletName = wName;
    _submitting = true;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            CreateFinish(wInfo: widget.wInfo, createMetod: widget.createMetod),
      ),
    );
    if (mounted) _submitting = false;
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final stepCount = widget.createMetod == "Create" ? 4 : 2;
    return WalletFlowPage(
      appBar: walletStepAppBar(context, step: stepCount, total: stepCount),
      title: s.g_key_wallet_c47,
      actions: [AppButton(label: s.g_key_115, onPressed: _onSubmit)],
      children: [
        WalletFormField(
          label: s.g_key_wallet_c48,
          required: true,
          controller: _titleController,
          focusNode: _titleFocusNode,
          hint: s.g_key_wallet_c34,
          error: titleErrorMessage,
          maxLength: AppConfig.walletNameMaxLength,
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.next,
          onEditingComplete: _uPasswordFocusNode.requestFocus,
        ),
        SizedBox(height: AppSpacing.space6),
        WalletFormField(
          label: s.login_password,
          required: true,
          secret: true,
          controller: _uPasswordController,
          focusNode: _uPasswordFocusNode,
          hint: s.rest_Choose_password,
          error: uPasswordErrorMessage,
          keyboardType: TextInputType.visiblePassword,
          textInputAction: TextInputAction.next,
          onEditingComplete: _uPasswordConfirmFocusNode.requestFocus,
        ),
        SizedBox(height: AppSpacing.space6),
        WalletFormField(
          label: s.rest_Confirm_password,
          required: true,
          secret: true,
          controller: _uPasswordConfirmController,
          focusNode: _uPasswordConfirmFocusNode,
          hint: s.repeatPassword,
          error: uPasswordConfirmErrorMessage,
          keyboardType: TextInputType.visiblePassword,
          textInputAction: TextInputAction.done,
          onEditingComplete: () => FocusScope.of(context).unfocus(),
        ),
      ],
    );
  }
}
