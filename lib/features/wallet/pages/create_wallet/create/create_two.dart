import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/create_wallet/create/create_three.dart';
import 'package:n42_wallet/features/wallet/pages/create_wallet/create_finish.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/features/wallet/pages/wallet_backup/backup_flow_utils.dart';
import 'package:n42_wallet/generated/l10n.dart';

class CreateTwo extends StatefulWidget {
  final WalletInfo wInfo;
  const CreateTwo(this.wInfo, {super.key});

  @override
  State<CreateTwo> createState() => _CreateTwoState();
}

class _CreateTwoState extends State<CreateTwo> {
  late final Trustdart _trustdart = Trustdart();

  bool showMnemonic = false;

  /// 助记词
  String mnemonicWords = '';
  bool _generating = true;
  int _generation = 0;

  bool get mnemonicReady =>
      !_generating && mnemonicWordsList.length == mnemonicWordsCount;

  List<String> mnemonicWordsList = const [];

  int mnemonicWordsCount = 12;

  Future<void> resetMnemonicWordsCount({int value = 12}) async {
    final generation = ++_generation;
    setState(() {
      mnemonicWordsCount = value;
      mnemonicWords = '';
      mnemonicWordsList = const [];
      showMnemonic = false;
      _generating = true;
    });
    final generated = await _trustdart.generateMnemonic(
      length: (value * 10 + value / 3 * 2).toInt(),
    );
    if (!mounted || generation != _generation) return;
    final words = parseBackupMnemonicWords(generated);
    setState(() {
      _generating = false;
      if (words.length == value) {
        mnemonicWords = words.join(' ');
        mnemonicWordsList = words;
      }
    });
  }

  @override
  void initState() {
    super.initState();
    resetMnemonicWordsCount();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return WalletFlowPage(
      appBar: walletStepAppBar(context, step: 2, total: 4),
      title: s.g_key_wallet_c39,
      description: s.g_key_wallet_c40,
      actions: [
        AppButton(
          label: s.g_key_wallet_c43,
          onPressed: mnemonicReady && showMnemonic
              ? () {
                  widget.wInfo.mnemonic = mnemonicWords;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CreateThree(widget.wInfo),
                    ),
                  );
                }
              : null,
        ),
        AppButton(
          label: s.g_key_wallet_c18,
          onPressed: mnemonicReady ? showSkipWidget : null,
          variant: AppButtonVariant.text,
        ),
      ],
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: AppSpacing.space4,
          children: [
            for (final count in const [12, 24])
              AppFilterChip(
                label: '$count',
                selected: mnemonicWordsCount == count,
                onSelected: (_) => resetMnemonicWordsCount(value: count),
              ),
          ],
        ),
        SizedBox(height: AppSpacing.space8),
        _buildPhrase(s),
        SizedBox(height: AppSpacing.space8),
        WalletNotice(s.g_key_wallet_c42, tone: WalletNoticeTone.warning),
        SizedBox(height: AppSpacing.space4),
        WalletNotice(s.g_key_wallet_c41, tone: WalletNoticeTone.warning),
      ],
    );
  }

  Widget _buildPhrase(S s) {
    if (_generating) return MnemonicSkeleton(count: mnemonicWordsCount);
    if (!mnemonicReady) {
      return AppEmptyState(
        icon: Icons.error_outline_rounded,
        title: s.g_key_3,
        action: AppButton(
          label: s.g_swap_key_6,
          variant: AppButtonVariant.secondary,
          onPressed: () => resetMnemonicWordsCount(value: mnemonicWordsCount),
        ),
      );
    }
    if (showMnemonic) return MnemonicWordGrid(words: mnemonicWordsList);
    return MnemonicCover(onReveal: () => setState(() => showMnemonic = true));
  }

  Future<void> showSkipWidget() async {
    if (!mnemonicReady) return;
    final selectedMnemonic = mnemonicWords;
    final s = S.of(context);
    final flag = await AppDialog.show(
      context,
      title: '${s.g_key_wallet_c18}?',
      message: s.g_key_wallet_c19,
      confirmText: s.g_mining_key62,
      cancelText: s.g_key_79,
      barrierDismissible: false,
    );
    if (!mounted || !mnemonicReady || mnemonicWords != selectedMnemonic) return;
    if (flag == true) {
      widget.wInfo.mnemonic = mnemonicWords;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CreateFinish(wInfo: widget.wInfo),
        ),
      );
    }
  }
}
