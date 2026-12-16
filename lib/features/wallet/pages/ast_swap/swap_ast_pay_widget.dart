import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/utils/regular.dart';
import 'package:n42_wallet/features/wallet/models/ast_swap/swap_ast_model.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/add_token/wallet_coin_add_all.dart';
import 'package:n42_wallet/features/wallet/pages/ast_swap/swap_ast_select_chain.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:decimal/decimal.dart' as dec;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// "You Pay" section in the swap page: input, chain selector, balance, and add-token prompt.
class SwapAstPayWidget extends ConsumerWidget {
  final TextEditingController payController;
  final FocusNode payNode;
  final FocusNode getNode;
  final SwapAstModel? youPay;
  final CoinModel? payCoinModel;
  final Map<String, dynamic>? token;
  final bool hasValidInput;
  final List<SwapAstModel> swapAstList;
  final Regular regular;
  final void Function(String value) onPayChanged;
  final void Function() onPayEditingComplete;
  final void Function(SwapAstModel selected) onChainSelected;
  final void Function() onAddToken;
  final void Function() onCloseKeyboard;

  /// When true, render only the inner content so this section can be embedded
  /// in a shared pay/get card. The outer card chrome is skipped.
  final bool embedded;

  const SwapAstPayWidget({
    super.key,
    required this.payController,
    required this.payNode,
    required this.getNode,
    required this.youPay,
    required this.payCoinModel,
    required this.token,
    required this.hasValidInput,
    required this.swapAstList,
    required this.regular,
    required this.onPayChanged,
    required this.onPayEditingComplete,
    required this.onChainSelected,
    required this.onAddToken,
    required this.onCloseKeyboard,
    this.embedded = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final balanceColor = AppThemeUtils.getColorByKey(
      context,
      hasValidInput
          ? AppThemeKeys.itemTextColor.name
          : AppThemeKeys.errorTextColor.name,
    );

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(context),
        _buildInputRow(context),
        if (payCoinModel == null && youPay != null)
          _buildAddRow(
            context,
            ref,
            label: S.of(context).g_swap_key_14(youPay?.payChain ?? ""),
            coinName: youPay?.payChain ?? "",
          ),
        // Balance + optional "Add" chip live on one line: the previous
        // layout printed the same warning twice ("Balance: 0.0" in red and
        // "USDT Insufficient Balance.") which read as duplicate errors.
        if (payCoinModel != null) _buildBalanceRow(context, ref, balanceColor),
      ],
    );

    if (embedded) return content;

    return Container(
      margin: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space8,
        AppSpacing.space8,
        AppSpacing.space4,
      ),
      padding: EdgeInsets.all(AppSpacing.space8),
      decoration: BoxDecoration(
        color: AppThemeUtils.getColorByKey(
          context,
          AppThemeKeys.itemBgColor4.name,
        ),
        borderRadius: AppRadius.brSm,
      ),
      child: content,
    );
  }

  Widget _buildHeader(BuildContext context) {
    final payConfig = payCoinModel?.config;
    return Row(
      children: [
        Flexible(
          child: Text(
            S.of(context).g_swap_key_3,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.body.copyWith(
              color: AppColorTokens.of(context).textItem,
            ),
          ),
        ),
        SizedBox(width: AppSpacing.space2),
        Expanded(
          child: Text(
            '${payConfig?.name ?? ""}(${payConfig?.miniName ?? ""})',
            style: AppTypography.body.copyWith(
              color: AppColorTokens.of(context).brand,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _buildInputRow(BuildContext context) {
    return SizedBox(
      // Never below 44pt so the chain selector keeps its hit area at 320pt.
      height: AppTouch.scaled(100),
      width: double.infinity,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              style: AppTypography.displayLg.copyWith(
                color: AppColorTokens.of(context).textItem,
              ),
              controller: payController,
              focusNode: payNode,
              textInputAction: TextInputAction.next,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                hintText: S.of(context).g_key_44,
                hintStyle: AppTypography.displayLg.copyWith(
                  color: AppThemeUtils.getColorByKey(
                    context,
                    AppThemeKeys.textFieldHintColor.name,
                  ),
                ),
                // Clear every state: the global theme installs underline
                // borders that otherwise leak into these borderless fields.
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
                isCollapsed: true,
                contentPadding: EdgeInsets.symmetric(
                  vertical: AppSpacing.space2,
                ),
              ),
              maxLines: 1,
              onChanged: onPayChanged,
              onEditingComplete: () {
                FocusScope.of(context).requestFocus(getNode);
                onPayEditingComplete();
              },
            ),
          ),
          _buildChainSelector(context),
        ],
      ),
    );
  }

  Widget _buildChainSelector(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    return AppTapArea(
      minSize: AppTouch.target,
      borderRadius: AppRadius.brPill,
      onTap: () async {
        onCloseKeyboard();
        final rModel = await Navigator.push<SwapAstModel>(
          context,
          MaterialPageRoute(builder: (_) => SwapAstSelectChain(swapAstList)),
        );
        if (rModel != null) onChainSelected(rModel);
      },
      child: Container(
        constraints: BoxConstraints(minHeight: AppTouch.target),
        margin: EdgeInsets.only(left: AppSpacing.space4),
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space2,
        ),
        decoration: BoxDecoration(
          color: tokens.bgElevated,
          borderRadius: AppRadius.brPill,
          border: Border.all(color: tokens.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipOval(
              child: SizedBox(
                width: ScreenUtil().setWidth(48),
                height: ScreenUtil().setWidth(48),
                child: ImageNetWork(
                  imageUrl: youPay?.uri ?? "",
                  placeholder: "assets/img/list_default.png",
                ),
              ),
            ),
            SizedBox(width: AppSpacing.space2),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: ScreenUtil().setWidth(180)),
              child: Text(
                youPay?.payCoin ?? "",
                style: AppTypography.body.copyWith(
                  color: tokens.textItem,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: AppSpacing.space2),
            Icon(
              Icons.keyboard_arrow_down,
              color: tokens.textSubtitle,
              size: ScreenUtil().setWidth(40),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBalanceRow(
    BuildContext context,
    WidgetRef ref,
    Color balanceColor,
  ) {
    final double balance = youPay?.balance ?? 0;
    final String balanceText = regular
        .formartNumDouble(
          dec.Decimal.parse(balance.toString()).toDouble(),
          14,
          isCrop: true,
          isFill0: false,
        )
        .toString();
    final bool showInsufficient =
        payController.text.isNotEmpty && !hasValidInput;
    final bool showAdd = token == null;

    return Row(
      children: [
        // 余额不足不只靠红色传达：补 error 图标（规范 §5 红线）。
        // 仅在已输入金额且无效（真·余额不足）时显示，避免空输入态误报。
        if (showInsufficient) ...[
          Icon(
            Icons.error_outline,
            size: ScreenUtil().setWidth(28),
            color: balanceColor,
          ),
          SizedBox(width: AppSpacing.space2),
        ],
        Flexible(
          child: Text(
            "${S.of(context).g_key_29}: $balanceText ${youPay?.payCoin ?? ""}",
            overflow: TextOverflow.ellipsis,
            style: AppTypography.bodySm.copyWith(color: balanceColor),
          ),
        ),
        if (youPay?.load == Load.loading)
          SizedBox(
            width: ScreenUtil().setWidth(26),
            height: ScreenUtil().setWidth(26),
            child: const CircularProgressIndicator(),
          ),
        // Missing wallet token: offer "Add" inline instead of repeating the
        // whole "Insufficient Balance" warning on a second row.
        if (showAdd) ...[
          SizedBox(width: AppSpacing.space2),
          _addTokenChip(context, ref, youPay?.payCoin ?? ""),
        ],
      ],
    );
  }

  /// Compact "Add" pill used inline on the balance row.
  Widget _addTokenChip(BuildContext context, WidgetRef ref, String coinName) {
    return AppTapArea(
      borderRadius: AppRadius.brPill,
      onTap: () async {
        onCloseKeyboard();
        final r =
            await Navigator.push<bool>(
              context,
              MaterialPageRoute(builder: (_) => WalletCoinAddAll(coinName)),
            ) ??
            false;
        if (!context.mounted) return;
        if (r) {
          await ref
              .read(wapBridgeProvider)
              .initWallet(shouldInitCoinInfo: true);
          onAddToken();
        }
      },
      child: Container(
        height: ScreenUtil().setWidth(50),
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColorTokens.of(context).brandFill,
          borderRadius: AppRadius.brPill,
        ),
        child: Text(
          S.of(context).g_key_wallet_k47,
          style: AppTypography.captionSm.copyWith(
            color: AppThemeUtils.getColorByKey(
              context,
              AppThemeKeys.mainButtonTextColor.name,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAddRow(
    BuildContext context,
    WidgetRef ref, {
    required String label,
    required String coinName,
  }) {
    return Row(
      children: [
        // Flexible: a long chain/coin name must wrap, not overflow at 130%.
        Flexible(
          child: Text(
            label,
            style: AppTypography.bodySm.copyWith(
              color: AppColorTokens.of(context).danger,
            ),
          ),
        ),
        // 44pt hit area around the small pill.
        _addTokenChip(context, ref, coinName),
      ],
    );
  }
}
