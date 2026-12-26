import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/utils/regular.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;
import 'package:n42_wallet/features/wallet/pages/wallet_manage/edit_wallet_password_utils.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';

class EditWalletPassword extends ConsumerStatefulWidget {
  final WalletInfo walletInfo;
  final int walletIndex;
  const EditWalletPassword(this.walletInfo, this.walletIndex, {super.key});

  @override
  ConsumerState<EditWalletPassword> createState() => _EditWalletPasswordState();
}

class _EditWalletPasswordState extends ConsumerState<EditWalletPassword> {
  final TextEditingController _uPasswordController = TextEditingController();
  final TextEditingController _uPasswordConfirmController =
      TextEditingController();
  final TextEditingController _lPasswordController = TextEditingController();
  final FocusNode _uPasswordFocusNode = FocusNode();
  final FocusNode _uPasswordConfirmFocusNode = FocusNode();
  final FocusNode _lPasswordFocusNode = FocusNode();
  String uPasswordErrorMessage = "";
  String uPasswordConfirmErrorMessage = "";
  String lPasswordErrorMessage = "";
  Load load = Load.finish;
  bool get _hasPassword => (widget.walletInfo.password ?? '').isNotEmpty;

  @override
  void dispose() {
    _uPasswordController.dispose();
    _uPasswordConfirmController.dispose();
    _lPasswordController.dispose();
    _uPasswordFocusNode.dispose();
    _uPasswordConfirmFocusNode.dispose();
    _lPasswordFocusNode.dispose();
    super.dispose();
  }

  void _setErrorAndToast(String field, String message) {
    setState(() {
      if (field == 'new') {
        uPasswordErrorMessage = message;
      } else if (field == 'confirm') {
        uPasswordConfirmErrorMessage = message;
      } else {
        lPasswordErrorMessage = message;
      }
    });
    ToastUtils.show(message);
  }

  Future<void> _onSubmit() async {
    final s = S.of(context);
    final password = _uPasswordController.text.trim();
    final rPassword = _uPasswordConfirmController.text.trim();
    final lPassword = _lPasswordController.text.trim();

    if (password.isEmpty) {
      _setErrorAndToast('new', s.g_key_21);
      return;
    }
    if (!Regular().isPassword(password)) {
      _setErrorAndToast('new', s.rest_Choose_password);
      return;
    }
    setState(() => uPasswordErrorMessage = "");

    if (rPassword.isEmpty) {
      _setErrorAndToast('confirm', s.g_key_21);
      return;
    }
    if (password != rPassword) {
      _setErrorAndToast('confirm', s.g_key_25);
      return;
    }
    setState(() => uPasswordConfirmErrorMessage = "");

    if (_hasPassword) {
      if (lPassword.isEmpty) {
        _setErrorAndToast('old', s.g_key_21);
        return;
      }
      if (widget.walletInfo.password != lPassword) {
        _setErrorAndToast('old', s.g_key_146);
        return;
      }
      setState(() => lPasswordErrorMessage = "");
    }
    final previousPassword = widget.walletInfo.password;
    try {
      setState(() => load = Load.loading);
      widget.walletInfo.password = password;
      final wap = ref.read(wapBridgeProvider);
      final successMessage = s.g_key_185;
      await wap.saveWalletInfoOrThrow(widget.walletInfo, widget.walletIndex);
      if (!mounted) return;
      setState(() => load = Load.finish);
      ToastUtils.show(successMessage);
      Navigator.pop(context, widget.walletInfo);
    } catch (err) {
      widget.walletInfo.password = previousPassword;
      if (mounted) {
        setState(() => load = Load.finish);
      }
      ToastUtils.show(err.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return PopScope(
      canPop: canDismissEditWalletPassword(load),
      child: WalletFlowPage(
        appBar: AppBarWidget(text: s.g_key_206),
        actions: [
          AppButton(
            label: s.g_key_115,
            onPressed: _onSubmit,
            loading: load == Load.loading,
          ),
        ],
        children: [
          if (_hasPassword) ...[
            WalletFormField(
              label: s.g_key_207,
              required: true,
              secret: true,
              controller: _lPasswordController,
              focusNode: _lPasswordFocusNode,
              hint: s.g_key_21,
              error: lPasswordErrorMessage,
              keyboardType: TextInputType.visiblePassword,
              textInputAction: TextInputAction.done,
              onEditingComplete: _uPasswordFocusNode.requestFocus,
            ),
            SizedBox(height: AppSpacing.space12),
          ],
          WalletFormField(
            label: s.login_password,
            required: true,
            secret: true,
            controller: _uPasswordController,
            focusNode: _uPasswordFocusNode,
            hint: s.rest_Choose_password,
            error: uPasswordErrorMessage,
            keyboardType: TextInputType.visiblePassword,
            textInputAction: TextInputAction.done,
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
      ),
    );
  }
}
