import 'package:n42_wallet/core/utils/event_bus.dart';
import 'package:n42_wallet/features/utils/regular.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;

import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';

class BackupThree extends ConsumerStatefulWidget {
  final WalletInfo walletInfo;
  final int walletIndex;
  const BackupThree(this.walletInfo, this.walletIndex, {super.key});

  @override
  ConsumerState<BackupThree> createState() => _BackupThreeState();
}

class _BackupThreeState extends ConsumerState<BackupThree> {
  final TextEditingController _uPasswordController = TextEditingController();
  final TextEditingController _uPasswordConfirmController =
      TextEditingController();
  final FocusNode _uPasswordFocusNode = FocusNode();
  final FocusNode _uPasswordConfirmFocusNode = FocusNode();
  bool _submitting = false;
  String uPasswordErrorMessage = "";
  String uPasswordConfirmErrorMessage = "";

  @override
  void dispose() {
    _uPasswordController.dispose();
    _uPasswordConfirmController.dispose();
    _uPasswordFocusNode.dispose();
    _uPasswordConfirmFocusNode.dispose();
    super.dispose();
  }

  Future<void> _onSubmit() async {
    if (_submitting) return;
    final password = _uPasswordController.text.trim();
    final rPassword = _uPasswordConfirmController.text.trim();
    if (password.isEmpty) {
      setState(() => uPasswordErrorMessage = S.of(context).g_key_21);
      ToastUtils.show(uPasswordErrorMessage);
      return;
    }
    if (!Regular().isPassword(password)) {
      setState(
        () => uPasswordErrorMessage = S.of(context).rest_Choose_password,
      );
      ToastUtils.show(uPasswordErrorMessage);
      return;
    }
    setState(() => uPasswordErrorMessage = "");
    if (rPassword.isEmpty) {
      setState(() => uPasswordConfirmErrorMessage = S.of(context).g_key_21);
      ToastUtils.show(uPasswordConfirmErrorMessage);
      return;
    }
    if (password != rPassword) {
      setState(() => uPasswordConfirmErrorMessage = S.of(context).g_key_25);
      ToastUtils.show(uPasswordConfirmErrorMessage);
      return;
    }
    setState(() => uPasswordConfirmErrorMessage = "");
    widget.walletInfo.password = password;
    setState(() => _submitting = true);
    var completedWithExit = false;
    try {
      final wap = ref.read(wapBridgeProvider);
      await wap.saveWalletInfoOrThrow(widget.walletInfo, widget.walletIndex);
      if (!mounted) return;
      if (widget.walletIndex == wap.walletIndex) {
        ref.read(wapBridgeProvider).initWallet();
      }
      ToastUtils.show(S.of(context).g_key_185);
      eventBus.fire(
        EventPublic(EventPublicType.backup, param: widget.walletInfo),
      );
      completedWithExit = true;
      Navigator.pop(context);
    } catch (e) {
      ToastUtils.show(e.toString());
    } finally {
      if (mounted && !completedWithExit) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return WalletFlowPage(
      appBar: AppBarWidget(text: s.g_key_wallet_c38),
      title: s.g_key_wallet_c37,
      actions: [
        AppButton(
          label: s.g_key_115,
          onPressed: _onSubmit,
          loading: _submitting,
        ),
      ],
      children: [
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
