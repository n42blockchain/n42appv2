import 'package:n42_wallet/features/utils/data_utils.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/models/mess_mnemonic_words_item.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/create_wallet/create_password.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/features/wallet/pages/wallet_backup/backup_flow_utils.dart';
import 'package:n42_wallet/generated/l10n.dart';

class CreateThree extends StatefulWidget {
  final WalletInfo wInfo;
  const CreateThree(this.wInfo, {super.key});

  @override
  State<CreateThree> createState() => _CreateThreeState();
}

class _CreateThreeState extends State<CreateThree> {
  late final DataUtils dataUtils = DataUtils();
  late String mnemonicWords;
  List<String> mnemonicWordsList = const [];
  List<MessMnemonicWordsItem> messMnemonicWordsList = [];
  List<MessMnemonicWordsItem> userHandList = [];
  bool isCanClick = false;

  void initData() async {
    mnemonicWords = widget.wInfo.mnemonic ?? "";
    widget.wInfo.coinInfo = chainUrlMap;
    if (mounted) {
      setState(() {
        mnemonicWordsList = parseBackupMnemonicWords(mnemonicWords);
        final list = dataUtils.shuffle(mnemonicWordsList);
        messMnemonicWordsList = List.generate(
          list.length,
          (i) => MessMnemonicWordsItem(list[i], false, i),
        );
      });
    }
  }

  @override
  void initState() {
    super.initState();
    initData();
  }

  void _pick(MessMnemonicWordsItem item) {
    if (item.isSelected) return;
    item.isSelected = true;
    userHandList.add(item);
    final list = userHandList.map((e) => e.word).toList();
    isCanClick = dataUtils.sameList(list, mnemonicWordsList);
    setState(() {});
  }

  void _remove(int index) {
    final item = userHandList.removeAt(index);
    messMnemonicWordsList.firstWhere((e) => e.index == item.index).isSelected =
        false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return WalletFlowPage(
      appBar: walletStepAppBar(context, step: 3, total: 4),
      title: s.g_key_wallet_c46,
      description: s.g_key_wallet_c12,
      actions: [
        AppButton(
          label: s.g_key_wallet_c43,
          onPressed: () {
            if (isCanClick) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => CreatePassword(widget.wInfo)),
              );
            } else {
              ToastUtils.show(s.g_key_mnemonic);
            }
          },
        ),
      ],
      children: [
        MnemonicConfirm(
          words: mnemonicWordsList,
          picked: userHandList,
          pool: messMnemonicWordsList,
          onPick: _pick,
          onRemove: _remove,
        ),
      ],
    );
  }
}
