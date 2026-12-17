import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:n42_wallet/features/wallet/models/dex/dex_token_model.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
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
          style: AppTypography.bodySm.copyWith(
            color: AppColorTokens.of(context).textSubtitle,
          ),
        ),
        SizedBox(height: AppSpacing.space4),
        Row(
          children: [
            Expanded(child: _amountWidget(context)),
            _tokenButton(context),
          ],
        ),
      ],
    );
    if (embedded) return content;
    return Container(
      padding: EdgeInsets.all(AppSpacing.space6),
      decoration: BoxDecoration(
        color: AppThemeUtils.getColorByKey(
          context,
          AppThemeKeys.itemBgColor4.name,
        ),
        borderRadius: AppRadius.brMd,
      ),
      child: content,
    );
  }

  Widget _amountWidget(BuildContext context) {
    if (controller != null) {
      return TextField(
        controller: controller,
        enabled: enabled,
        style: AppTypography.titleLg.copyWith(
          color: AppColorTokens.of(context).textItem,
          fontWeight: FontWeight.w400,
        ),
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          hintText: '0.00',
          hintStyle: AppTypography.titleLg.copyWith(
            color: AppThemeUtils.getColorByKey(
              context,
              AppThemeKeys.textFieldHintColor.name,
            ),
            fontWeight: FontWeight.w400,
          ),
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
    return Text(
      amountReadOnly ?? '—',
      style: AppTypography.titleLg.copyWith(
        color: AppColorTokens.of(context).textItem,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  Widget _tokenButton(BuildContext context) {
    final c = AppColorTokens.of(context);
    final hasToken = token != null;
    // 44pt hit area with visible ink around the pill. Unselected state keeps
    // the same shape (placeholder dot + label + chevron) so it reads as a
    // tappable selector rather than a stray piece of blue text.
    return AppTapArea(
      onTap: enabled ? onTokenTap : null,
      borderRadius: AppRadius.brPill,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space4,
        ),
        decoration: BoxDecoration(
          color: c.bgElevated,
          borderRadius: AppRadius.brPill,
          border: Border.all(color: c.border.withValues(alpha: 0.6)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: ScreenUtil().setWidth(36),
              height: ScreenUtil().setWidth(36),
              child: hasToken
                  ? ImageNetWork(
                      imageUrl: token!.logoUri,
                      placeholder: 'assets/img/list_default.png',
                    )
                  : CircleAvatar(
                      backgroundColor: c.brandFill,
                      child: Icon(
                        Icons.token_rounded,
                        size: ScreenUtil().setWidth(20),
                        color: c.brandOnTint,
                      ),
                    ),
            ),
            SizedBox(width: AppSpacing.space2),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: ScreenUtil().setWidth(180)),
              child: Text(
                hasToken ? token!.symbol : S.of(context).g_key_dex_select_token,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.body.copyWith(
                  color: hasToken ? c.textPrimary : c.textSubtitle,
                  fontWeight: hasToken ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ),
            SizedBox(width: AppSpacing.space2),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              color: c.textSubtitle,
              size: ScreenUtil().setWidth(36),
            ),
          ],
        ),
      ),
    );
  }
}
