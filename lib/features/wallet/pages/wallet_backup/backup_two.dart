import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:n42_wallet/features/utils/data_utils.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/models/mess_mnemonic_words_item.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_backup/backup_flow_utils.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_backup/backup_three.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';

class BackupTwo extends StatefulWidget {
  final WalletInfo walletInfo;
  final int walletIndex;
  const BackupTwo(this.walletInfo, this.walletIndex, {super.key});
  @override
  State<BackupTwo> createState() => _BackupTwoState();
}

class _BackupTwoState extends State<BackupTwo> {
  late final DataUtils dataUtils = DataUtils();
  late final List<String> mnemonicWordsList;
  late final List<MessMnemonicWordsItem> messMnemonicWordsList;
  List<MessMnemonicWordsItem> userHandList = [];
  bool isCanClick = false;

  @override
  void initState() {
    super.initState();
    mnemonicWordsList = parseBackupMnemonicWords(widget.walletInfo.mnemonic);
    final list = dataUtils.shuffle(mnemonicWordsList);
    messMnemonicWordsList = [
      for (int i = 0; i < list.length; i++)
        MessMnemonicWordsItem(list[i], false, i),
    ];
  }

  void _onConfirmTap() {
    final finish = LocalAnalytics.instance.start(
      ProductMetric.walletBackupCheck,
    );
    if (mnemonicWordsList.isEmpty) {
      finish(ProductResult.unknown);
      ToastUtils.show(S.of(context).g_ui3_backup_phrase_unavailable);
      return;
    }
    finish(isCanClick ? ProductResult.success : ProductResult.failed);
    if (isCanClick) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              BackupThree(widget.walletInfo, widget.walletIndex),
        ),
      );
    } else {
      ToastUtils.show(S.of(context).g_key_mnemonic);
    }
  }

  void _removeUserWord(int index) {
    final item = userHandList[index];
    messMnemonicWordsList.firstWhere((e) => e.index == item.index).isSelected =
        false;
    userHandList.removeAt(index);
    setState(() {});
  }

  void _selectWord(MessMnemonicWordsItem item) {
    if (item.isSelected) return;
    item.isSelected = true;
    userHandList.add(item);
    final list = userHandList.map((e) => e.word).toList();
    isCanClick = dataUtils.sameList(list, mnemonicWordsList);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return WalletFlowPage(
      appBar: AppBarWidget(text: s.g_key_wallet_c38),
      title: s.g_key_wallet_c46,
      description: s.g_key_wallet_c12,
      actions: [AppButton(label: s.g_key_wallet_c43, onPressed: _onConfirmTap)],
      children: [
        MnemonicConfirm(
          words: mnemonicWordsList,
          picked: userHandList,
          pool: messMnemonicWordsList,
          onPick: _selectWord,
          onRemove: _removeUserWord,
        ),
      ],
    );
  }
}
