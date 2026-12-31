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
import 'package:decimal/decimal.dart' as dec;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;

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
    final tokens = AppColorTokens.of(context);
    // Balance is neutral when valid; only a real insufficient state is red.
    final insufficient =
        !hasValidInput &&
        youPay?.load == Load.finish &&
        (double.tryParse(payController.text) ?? 0) > 0;
    final balanceColor = insufficient ? tokens.danger : tokens.textSecondary;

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
        if (payCoinModel != null)
          _buildBalanceRow(context, ref, balanceColor, insufficient),
      ],
    );

    if (embedded) return content;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space8,
        AppSpacing.space8,
        AppSpacing.space4,
      ),
      child: AppCard(
        padding: EdgeInsets.all(AppSpacing.space8),
        child: content,
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final payConfig = payCoinModel?.config;
    return Row(
      children: [
        Expanded(
          child: Text(
            S.of(context).g_swap_key_3,
            style: AppTypography.footnote.copyWith(
              color: AppColorTokens.of(context).textSecondary,
            ),
          ),
        ),
        SizedBox(width: AppSpacing.space2),
        Expanded(
          child: Text(
            // The wallet may not hold this chain yet: name it from the offer.
            payConfig == null
                ? youPay?.payChain ?? ''
                : '${payConfig.name} (${payConfig.miniName})',
            style: AppTypography.footnote.copyWith(
              color: AppColorTokens.of(context).textSecondary,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _buildInputRow(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 50),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              style: AppTypography.displayLg.copyWith(
                color: AppColorTokens.of(context).textPrimary,
                fontWeight: FontWeight.w600,
                fontFeatures: const [FontFeature.tabularFigures()],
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
                  color: AppColorTokens.of(context).textTertiary,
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
        // V3 selector pill: neutral disabledBg fill, no outline.
        decoration: BoxDecoration(
          color: tokens.disabledBg,
          borderRadius: AppRadius.brPill,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipOval(
              child: SizedBox(
                width: AppSpacing.space12,
                height: AppSpacing.space12,
                child: ImageNetWork(
                  imageUrl: youPay?.uri ?? "",
                  placeholder: "assets/img/list_default.png",
                ),
              ),
            ),
            SizedBox(width: AppSpacing.space2),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 90.0),
              child: Text(
                youPay?.payCoin ?? "",
                style: AppTypography.body.copyWith(
                  color: tokens.textPrimary,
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
              size: 20.0,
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
    bool showInsufficient,
  ) {
    final double balance = youPay?.balance ?? 0;
    // A failed lookup is unknown, not zero.
    final String balanceText = youPay?.load == Load.error
        ? '—'
        : regular
              .formartNumDouble(
                dec.Decimal.parse(balance.toString()).toDouble(),
                14,
                isCrop: true,
                isFill0: false,
              )
              .toString();
    final bool showAdd = token == null;

    return Row(
      children: [
        // 余额不足不只靠红色传达：补 error 图标（规范 §5 红线）。
        // 仅在已输入金额且无效（真·余额不足）时显示，避免空输入态误报。
        if (showInsufficient) ...[
          Icon(Icons.error_outline, size: 14.0, color: balanceColor),
          SizedBox(width: AppSpacing.space2),
        ],
        Flexible(
          child: Text(
            "${S.of(context).g_key_29}: $balanceText ${youPay?.payCoin ?? ""}",
            style: AppTypography.footnote.copyWith(color: balanceColor),
          ),
        ),
        if (youPay?.load == Load.loading) ...[
          SizedBox(width: AppSpacing.space4),
          const SizedBox.square(
            dimension: 12,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ],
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
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space6,
          vertical: AppSpacing.space2,
        ),
        decoration: BoxDecoration(
          color: AppColorTokens.of(context).brandSubtle,
          borderRadius: AppRadius.brPill,
        ),
        child: Text(
          S.of(context).g_key_wallet_k47,
          style: AppTypography.footnote.copyWith(
            color: AppColorTokens.of(context).brandOnTint,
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
