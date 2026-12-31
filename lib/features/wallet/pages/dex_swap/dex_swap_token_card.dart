import 'package:flutter/material.dart';

import 'package:n42_wallet/features/wallet/models/dex/dex_token_model.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

/// A card that shows a token selector and an amount input / read-only display.
///
/// Used for both the "pay" (tokenIn) and "receive" (tokenOut) rows in the
/// DEX swap form.  When [controller] is non-null the amount is editable;
/// when [amountReadOnly] is provided the amount is shown as plain text.
class DexTokenCard extends StatelessWidget {
  const DexTokenCard({
    super.key,
    required this.label,
    required this.token,
    required this.onTokenTap,
    this.controller,
    this.amountReadOnly,
    this.embedded = false,
    this.enabled = true,
  });

  final String label;
  final DexTokenModel? token;
  final VoidCallback onTokenTap;

  /// When true, render only the inner content so two cards can share one
  /// outer container (pay/get in a single exchange card).
  final bool embedded;

  /// Non-null → editable amount field.
  final TextEditingController? controller;

  /// Non-null → read-only amount text (used for tokenOut).
  final String? amountReadOnly;

  /// Set false while a form submission is in flight.
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.footnote.copyWith(
            color: AppColorTokens.of(context).textSecondary,
          ),
        ),
        SizedBox(height: AppSpacing.space2),
        Row(
          children: [
            Expanded(child: _amountWidget(context)),
            SizedBox(width: AppSpacing.space4),
            _tokenButton(context),
          ],
        ),
      ],
    );
    if (embedded) return content;
    return AppCard(padding: EdgeInsets.all(AppSpacing.space6), child: content);
  }

  Widget _amountWidget(BuildContext context) {
    final c = AppColorTokens.of(context);
    final style = AppTypography.displayLg.copyWith(
      color: c.textPrimary,
      fontWeight: FontWeight.w600,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    if (controller != null) {
      return TextField(
        controller: controller,
        enabled: enabled,
        style: style,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          hintText: '0.00',
          hintStyle: style.copyWith(color: c.textTertiary),
          // Clear every state: the global theme injects underline borders.
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          focusedErrorBorder: InputBorder.none,
          isCollapsed: true,
          contentPadding: EdgeInsets.zero,
        ),
      );
    }
    // Shrinks instead of cutting digits off a long amount.
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        amountReadOnly ?? '—',
        style: amountReadOnly == null
            ? style.copyWith(color: c.textTertiary)
            : style,
      ),
    );
  }

  Widget _tokenButton(BuildContext context) {
    final c = AppColorTokens.of(context);
    final hasToken = token != null;
    // 44pt hit area with visible ink around the pill. The unselected state
    // keeps the same shape, so it reads as a selector.
    return AppTapArea(
      onTap: enabled ? onTokenTap : null,
      borderRadius: AppRadius.brPill,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space4,
        ),
        decoration: BoxDecoration(
          color: hasToken ? c.disabledBg : c.brandSubtle,
          borderRadius: AppRadius.brPill,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (hasToken) ...[
              ClipOval(
                child: ImageNetWork(
                  imageUrl: token!.logoUri,
                  width: 24,
                  height: 24,
                  placeholder: 'assets/img/list_default.png',
                ),
              ),
              SizedBox(width: AppSpacing.space2),
            ],
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 110.0),
              child: Text(
                hasToken ? token!.symbol : S.of(context).g_key_dex_select_token,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.body.copyWith(
                  color: hasToken ? c.textPrimary : c.brandOnTint,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(width: AppSpacing.space2),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              color: hasToken ? c.textSecondary : c.brandOnTint,
              size: 18.0,
            ),
          ],
        ),
      ),
    );
  }
}
