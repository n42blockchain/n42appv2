import 'dart:async' show unawaited;

import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/create_wallet/create_password.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/generated/l10n.dart';

class ImportOne extends ConsumerStatefulWidget {
  const ImportOne({super.key});

  @override
  ConsumerState<ImportOne> createState() => _ImportOneState();
}

class _ImportOneState extends ConsumerState<ImportOne>
    with WidgetsBindingObserver {
  TextEditingController inputEditingController = TextEditingController();
  String inputMW = "";
  String errorMessage = "";
  int _inputRevision = 0;

  void checkInput(String value) {
    final words = value.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
    setState(() {
      _inputRevision++;
      inputMW = words.join(" ").toLowerCase();
    });
  }

  Future<void> handlerCopyText() async {
    final revision = _inputRevision;
    ClipboardData? clipboardData = await Clipboard.getData(
      Clipboard.kTextPlain,
    );
    final text = clipboardData?.text;
    unawaited(Clipboard.setData(const ClipboardData(text: "")));
    if (!mounted ||
        revision != _inputRevision ||
        text == null ||
        text == "null" ||
        text.isEmpty) {
      return;
    }
    try {
      final candidate = text
          .trim()
          .split(RegExp(r'\s+'))
          .where((word) => word.isNotEmpty)
          .join(' ')
          .toLowerCase();
      final checkMnemonic = await Trustdart().checkMnemonic(candidate);
      if (!mounted || revision != _inputRevision || !checkMnemonic) return;
      setState(() {
        _inputRevision++;
        inputMW = candidate;
        inputEditingController.text = candidate;
      });
    } catch (e) {
      assert(() {
        AppLogger.w('ImportOne', 'checkMnemonic failed: $e');
        return true;
      }());
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    handlerCopyText();
  }

  @override
  void dispose() {
    // Clear mnemonic data from memory before disposing
    inputEditingController.clear();
    inputEditingController.dispose();
    inputMW = "";
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// True while the phrase is checked and the password page is open, so a
  /// second tap cannot start a parallel import.
  bool _submitting = false;

  Future<void> _onSubmit() async {
    if (_submitting) return;
    setState(() => _submitting = true);
    try {
      await _submit();
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  Future<void> _submit() async {
    if (inputMW.isEmpty) return;
    final submittedMnemonic = inputMW;
    final revision = _inputRevision;
    bool checkMnemonic = await Trustdart().checkMnemonic(submittedMnemonic);
    if (!mounted || revision != _inputRevision) return;
    if (!checkMnemonic) {
      errorMessage = S.of(context).w_key_12;
      setState(() {});
      ToastUtils.show(errorMessage);
      return;
    }
    WalletInfo? fWalletInfo = ref
        .read(wapBridgeProvider)
        .findWallet(mnemonic: inputMW);
    if (fWalletInfo != null) {
      errorMessage = S.of(context).g_key_214(fWalletInfo.walletName ?? "");
      setState(() {});
      ToastUtils.show(errorMessage);
      return;
    }
    errorMessage = "";
    setState(() {});
    WalletInfo wInfo = WalletInfo(
      walletName: "",
      password: "",
      walletUuid: ref.read(wapBridgeProvider).userUUID,
      mnemonic: inputMW,
    );
    final beforeWalletCount = ref.read(wapBridgeProvider).walletInfoLsit.length;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CreatePassword(wInfo, createMetod: "Import"),
      ),
    );
    if (!mounted) return;
    final afterWalletCount = ref.read(wapBridgeProvider).walletInfoLsit.length;
    if (afterWalletCount > beforeWalletCount) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return WalletFlowPage(
      appBar: walletStepAppBar(context, step: 1, total: 2),
      title: s.g_key_wallet_c7,
      actions: [
        AppButton(
          label: s.g_key_11,
          onPressed: _onSubmit,
          loading: _submitting,
        ),
      ],
      children: [
        WalletFormField(
          controller: inputEditingController,
          sensitive: true,
          hint: s.g_key_wallet_m21,
          error: errorMessage,
          minLines: 5,
          maxLines: 8,
          keyboardType: TextInputType.text,
          textInputAction: TextInputAction.done,
          onChanged: checkInput,
          onEditingComplete: () => FocusScope.of(context).unfocus(),
        ),
        SizedBox(height: AppSpacing.space8),
        WalletNotice(s.g_key_wallet_c45, icon: Icons.visibility_off_outlined),
      ],
    );
  }
}
