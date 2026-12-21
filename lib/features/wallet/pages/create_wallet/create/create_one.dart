import 'package:n42_wallet/core/utils/responsive_utils.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/create_wallet/create/create_two.dart';
import 'package:n42_wallet/features/wallet/pages/create_wallet/create_finish.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:roundcheckbox/roundcheckbox.dart';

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

  Widget _stepIndicator(Color color) {
    return Container(
      height: AppSpacing.space2,
      width: AppTouch.target,
      decoration: BoxDecoration(borderRadius: AppRadius.brSm, color: color),
    );
  }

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
    final activeColor = AppColorTokens.of(context).brand;
    final inactiveColor = AppColorTokens.of(context).border;
    final spacing = SizedBox(width: AppSpacing.space4);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColorTokens.of(context).bgBase,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _stepIndicator(activeColor),
            spacing,
            _stepIndicator(inactiveColor),
            spacing,
            _stepIndicator(inactiveColor),
            spacing,
            _stepIndicator(inactiveColor),
          ],
        ),
        actions: [SizedBox(width: 65.0)],
        leadingWidth: 65.0,
      ),
      body: ResponsiveContainer(
        child: SafeArea(
          child: Stack(
            children: [
              Positioned.fill(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.all(AppSpacing.space8),
                        alignment: Alignment.center,
                        child: Text(
                          S.of(context).g_key_wallet_c8,
                          style: AppTypography.titleLg.copyWith(
                            color: AppColorTokens.of(context).textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Container(
                        height: 225.0,
                        width: double.infinity,
                        alignment: Alignment.center,
                        child: Image.asset(
                          "assets/home/splash_2.png",
                          width: 175.0,
                          height: 175.0,
                          fit: BoxFit.contain,
                        ),
                      ),
                      Container(
                        alignment: Alignment.center,
                        width: double.infinity,
                        margin: EdgeInsets.symmetric(
                          horizontal: AppSpacing.space16,
                        ),
                        child: Text(
                          S.of(context).g_key_wallet_c9,
                          style: AppTypography.headline.copyWith(
                            color: AppColorTokens.of(context).textPrimary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(height: 50.0),
                      _checkWidget(
                        S.of(context).w_item_1,
                        checkOne,
                        (selected) => setState(() => checkOne = selected!),
                      ),
                      _checkWidget(
                        S.of(context).w_item_2,
                        checkTow,
                        (selected) => setState(() => checkTow = selected!),
                      ),
                      _checkWidget(
                        S.of(context).w_item_3,
                        checkThree,
                        (selected) => setState(() => checkThree = selected!),
                      ),
                      SizedBox(height: 90.0),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    const Divider(height: 1),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                              left: AppSpacing.space8,
                              top: AppSpacing.space8,
                              bottom: AppSpacing.space8,
                            ),
                            color: AppColorTokens.of(context).bgBase,
                            child: AppButton(
                              label: S.of(context).g_key_wallet_c10,
                              onPressed: allChecked ? _onCreateTap : null,
                            ),
                          ),
                        ),
                        SizedBox(width: AppSpacing.space8),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                              right: AppSpacing.space8,
                              top: AppSpacing.space8,
                              bottom: AppSpacing.space8,
                            ),
                            color: AppColorTokens.of(context).bgBase,
                            child: AppButton(
                              label: S.of(context).g_key_wallet_c21,
                              variant: AppButtonVariant.secondary,
                              onPressed: _onWatchOnlyTap,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _checkWidget(String value, bool check, void Function(bool?) onTap) {
    // The whole row toggles the 25pt check box (>= 44pt tall) and reads as
    // one checkbox with its label.
    return MergeSemantics(
      child: Semantics(
        checked: check,
        child: InkWell(
          onTap: () => onTap(!check),
          child: Container(
            constraints: const BoxConstraints(minHeight: AppTouch.minTarget),
            padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
            child: Row(
              children: [
                RoundCheckBox(
                  isChecked: check,
                  size: AppSpacing.space12,
                  onTap: onTap,
                  checkedWidget: Center(
                    child: Icon(
                      Icons.check,
                      size: AppSpacing.space8,
                      color: AppColorTokens.of(context).onBrandFill,
                    ),
                  ),
                  checkedColor: AppColorTokens.of(context).brand,
                  animationDuration: const Duration(milliseconds: 50),
                ),
                SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: Text(
                    value,
                    style: AppTypography.caption.copyWith(
                      color: AppColorTokens.of(context).textSubtitle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
