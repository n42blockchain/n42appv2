import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_manage/watch_wallet_utils.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 添加观察钱包页面
/// 用户只需输入 EVM 地址，无需私钥或助记词
class AddWatchWalletPage extends ConsumerStatefulWidget {
  const AddWatchWalletPage({super.key});

  @override
  ConsumerState<AddWatchWalletPage> createState() => _AddWatchWalletPageState();
}

class _AddWatchWalletPageState extends ConsumerState<AddWatchWalletPage> {
  final _nameCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  bool _loading = false;
  String _addressError = '';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  Future<void> _paste() async {
    final text = await readClipboardText();
    if (!mounted || text == null) return;
    _addressCtrl.text = text.trim();
  }

  Future<void> _submit() async {
    final address = _addressCtrl.text.trim();
    final valid = isValidWatchWalletAddress(address);
    setState(() => _addressError = valid ? '' : S.of(context).g_key_t_50);
    if (!valid) {
      ToastUtils.show(S.of(context).g_key_watch_address_hint);
      return;
    }
    bool completedWithExit = false;
    setState(() => _loading = true);
    try {
      final wap = ref.read(wapBridgeProvider);
      final existingWallet = findExistingWatchWallet(
        wap.walletInfoLsit,
        address,
      );
      if (existingWallet != null) {
        ToastUtils.show(
          S.of(context).g_key_214(existingWallet.walletName ?? ''),
        );
        return;
      }
      final count = wap.walletInfoLsit.where((w) => w.watchOnly).length;
      final name = _nameCtrl.text.trim().isEmpty
          ? '${S.of(context).g_key_watch_wallet} ${count + 1}'
          : _nameCtrl.text.trim();
      await wap.addWatchOnlyWallet(name, address);
      if (!mounted) return;
      completedWithExit = true;
      Navigator.of(context).pop(true);
    } catch (e) {
      ToastUtils.show(e.toString());
    } finally {
      if (mounted && !completedWithExit) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return WalletFlowPage(
      appBar: AppBarWidget(text: s.g_key_watch_wallet),
      actions: [
        AppButton(
          label: s.g_key_wallet_c32,
          loading: _loading,
          onPressed: _submit,
        ),
      ],
      children: [
        WalletNotice(
          s.g_key_watch_wallet_desc,
          icon: Icons.visibility_outlined,
        ),
        SizedBox(height: AppSpacing.space8),
        WalletFormField(
          label: s.g_key_nft_2,
          hint: s.g_key_watch_wallet,
          controller: _nameCtrl,
          textInputAction: TextInputAction.next,
        ),
        SizedBox(height: AppSpacing.space6),
        WalletFormField(
          label: s.g_key_address,
          required: true,
          hint: s.g_key_watch_address_hint,
          controller: _addressCtrl,
          error: _addressError,
          minLines: 2,
          maxLines: 4,
          trailing: WalletFieldAction(label: s.g_key_166, onTap: _paste),
        ),
      ],
    );
  }
}
