import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/create_wallet/create/create_two.dart';
import 'package:n42_wallet/features/wallet/pages/create_wallet/create_finish.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';

class CreateOne extends ConsumerStatefulWidget {
  const CreateOne({super.key});

  @override
  ConsumerState<CreateOne> createState() => _CreateOneState();
}

class _CreateOneState extends ConsumerState<CreateOne> {
  bool checkOne = false;
  bool checkTow = false;
  bool checkThree = false;
  late WalletInfo wInfo;

  bool get allChecked => checkOne && checkTow && checkThree;

  Future<void> _onCreateTap() async {
    if (!allChecked) return;
    wInfo = WalletInfo(
      walletName: "",
      password: "",
      walletUuid: ref.read(wapBridgeProvider).userUUID,
    );
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CreateTwo(wInfo)),
    );
    if (!mounted) return;
    Navigator.pop(context);
  }

  Future<void> _onWatchOnlyTap() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CreateFinish()),
    );
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return WalletFlowPage(
      appBar: walletStepAppBar(context, step: 1, total: 4),
      title: s.g_key_wallet_c8,
      description: s.g_key_wallet_c9,
      actions: [
        AppButton(
          label: s.g_key_wallet_c10,
          onPressed: allChecked ? _onCreateTap : null,
        ),
        AppButton(
          label: s.g_key_wallet_c21,
          variant: AppButtonVariant.text,
          onPressed: _onWatchOnlyTap,
        ),
      ],
      children: [
        const WalletFlowSymbol(Icons.key_rounded),
        SizedBox(height: AppSpacing.space12),
        WalletRowGroup(
          children: [
            _checkWidget(
              s.w_item_1,
              checkOne,
              () => setState(() => checkOne = !checkOne),
            ),
            _checkWidget(
              s.w_item_2,
              checkTow,
              () => setState(() => checkTow = !checkTow),
            ),
            _checkWidget(
              s.w_item_3,
              checkThree,
              () => setState(() => checkThree = !checkThree),
            ),
          ],
        ),
      ],
    );
  }

  Widget _checkWidget(String value, bool check, VoidCallback onTap) {
    final c = AppColorTokens.of(context);
    // The whole row reads as one checkbox with its label.
    return MergeSemantics(
      child: Semantics(
        checked: check,
        child: WalletRow(
          title: value,
          leading: Icon(
            check
                ? Icons.check_circle_rounded
                : Icons.radio_button_unchecked_rounded,
            color: check ? c.brand : c.textTertiary,
          ),
          trailing: const SizedBox.shrink(),
          onTap: onTap,
        ),
      ),
    );
  }
}
