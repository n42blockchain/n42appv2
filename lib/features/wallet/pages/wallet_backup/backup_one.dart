import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_backup/backup_flow_utils.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_backup/backup_two.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_security_verification.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';

class BackupOne extends StatefulWidget {
  final WalletInfo walletInfo;
  final int walletIndex;
  const BackupOne(this.walletInfo, this.walletIndex, {super.key});

  @override
  State<BackupOne> createState() => _BackupOneState();
}

class _BackupOneState extends State<BackupOne> {
  bool showMnemonic = false;
  late final String _owner;
  late final List<String> mnemonicWordsList;

  @override
  void initState() {
    super.initState();
    _owner = AppGlobals.walletStorageUuid;
    mnemonicWordsList = parseBackupMnemonicWords(widget.walletInfo.mnemonic);
  }

  /// 揭示助记词前强制身份验证（密码/生物识别/手势/Google Authenticator）。
  /// 与私钥、keystore 导出一致——助记词是最敏感的凭据，不能仅凭一个文案警告
  /// 就明文展示给任何拿到已解锁手机的人。
  Future<void> _revealMnemonic() async {
    if (_owner != AppGlobals.walletStorageUuid) return;
    final verified = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => WalletSecurityVerification(
          walletInfo: widget.walletInfo,
          walletIndex: widget.walletIndex,
          title: S.of(context).g_key_wallet_c38,
        ),
      ),
    );
    if (!mounted ||
        verified != true ||
        _owner != AppGlobals.walletStorageUuid) {
      return;
    }
    setState(() => showMnemonic = true);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return WalletFlowPage(
      appBar: AppBarWidget(text: s.g_key_wallet_c38),
      title: s.g_key_wallet_c39,
      description: s.g_key_wallet_c40,
      actions: [
        AppButton(
          label: s.g_key_wallet_c43,
          onPressed: (showMnemonic && mnemonicWordsList.isNotEmpty)
              ? () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          BackupTwo(widget.walletInfo, widget.walletIndex),
                    ),
                  );
                }
              : null,
        ),
      ],
      children: [
        if (showMnemonic)
          MnemonicWordGrid(words: mnemonicWordsList)
        else if (mnemonicWordsList.isEmpty)
          MnemonicCover(
            onReveal: null,
            unavailable: s.g_ui3_backup_phrase_unavailable,
          )
        else
          MnemonicCover(onReveal: _revealMnemonic),
        SizedBox(height: AppSpacing.space8),
        WalletNotice(s.g_key_wallet_c42, tone: WalletNoticeTone.warning),
        SizedBox(height: AppSpacing.space4),
        WalletNotice(s.g_key_wallet_c41, tone: WalletNoticeTone.warning),
      ],
    );
  }
}
