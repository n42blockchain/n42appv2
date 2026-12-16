import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:n42_wallet/features/widgets/eso_image_cachemanager.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import 'market_coin_info_helpers.dart';

/// Coin avatar with an initial-letter fallback for broken/missing logos.
class CoinInfoAvatar extends StatelessWidget {
  final String imageUrl;
  final String symbol;
  final double size;

  const CoinInfoAvatar({
    super.key,
    required this.imageUrl,
    required this.symbol,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColorTokens.of(context);
    final trimmed = symbol.trim();
    final letter = trimmed.isEmpty ? '?' : trimmed[0].toUpperCase();
    final fallback = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: colors.brandSubtle,
        shape: BoxShape.circle,
        border: Border.all(color: colors.border.withAlpha(60), width: 0.5),
      ),
      alignment: Alignment.center,
      child: Text(
        letter,
        style: AppTypography.body.copyWith(
          color: colors.brandOnTint,
          fontWeight: FontWeight.w600,
        ),
      ),
    );

    if (imageUrl.isEmpty) return fallback;
    return ClipOval(
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        width: size,
        height: size,
        fit: BoxFit.cover,
        placeholder: (_, _) => fallback,
        errorWidget: (_, _, _) => fallback,
        cacheManager: EsoImageCacheManager(),
      ),
    );
  }
}

/// A themed rounded card with optional [title] rendered above [child].
Widget coinInfoCard(
  BuildContext context, {
  required Widget child,
  String? title,
}) {
  return Container(
    margin: EdgeInsets.only(
      top: ScreenUtil().setWidth(24),
      left: ScreenUtil().setWidth(30),
      right: ScreenUtil().setWidth(30),
    ),
    padding: EdgeInsets.symmetric(
      horizontal: AppSpacing.space8,
      vertical: AppSpacing.space2,
    ),
    decoration: BoxDecoration(
      color: AppColorTokens.of(context).bgSurface,
      borderRadius: AppRadius.brMd,
    ),
    child: title != null
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  bottom: ScreenUtil().setWidth(10),
                  top: ScreenUtil().setWidth(6),
                ),
                child: coinInfoSectionTitle(context, title),
              ),
              child,
            ],
          )
        : child,
  );
}

Widget coinInfoSectionTitle(BuildContext context, String title) => Text(
  title,
  style: AppTypography.body.copyWith(
    color: AppThemeUtils.getColorByKey(
      context,
      AppThemeKeys.mainButtonBgColor.name,
    ),
    fontWeight: FontWeight.w600,
  ),
);

TextStyle _labelStyle(BuildContext context) =>
    AppTypography.body.copyWith(color: AppColorTokens.of(context).textPrimary);

/// A label-value row with accent-colored value text.
Widget coinInfoStatRow(BuildContext context, String label, String value) {
  return SizedBox(
    height: ScreenUtil().setWidth(80),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          fit: FlexFit.loose,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: _labelStyle(context),
          ),
        ),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            maxLines: 2,
            style: AppTypography.body.copyWith(
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
        ),
      ],
    ),
  );
}

/// A compact metric tile used by the market stats card.
Widget coinInfoMetricCard(
  BuildContext context, {
  required String label,
  required String value,
  String? caption,
  double? progress,
}) {
  final colors = AppColorTokens.of(context);
  return Container(
    padding: EdgeInsets.all(AppSpacing.space4),
    decoration: BoxDecoration(
      color: colors.bgBase,
      borderRadius: AppRadius.brMd,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.captionSm.copyWith(color: colors.textSecondary),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: AppSpacing.space2),
        Text(
          value,
          style: AppTypography.body.copyWith(
            color: colors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (caption != null && caption.isNotEmpty) ...[
          SizedBox(height: 2.h),
          Text(
            caption,
            style: AppTypography.captionSm.copyWith(
              color: colors.textSecondary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
        if (progress != null)
          Padding(
            padding: EdgeInsets.only(top: AppSpacing.space2),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(2.r),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 3.h,
                color: colors.brand,
                backgroundColor: colors.border.withAlpha(60),
              ),
            ),
          ),
      ],
    ),
  );
}

/// A label-percentage row where value color reflects positive/negative trend.
Widget coinInfoStatRowColored(BuildContext context, String label, double pct) {
  return SizedBox(
    height: ScreenUtil().setWidth(80),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: _labelStyle(context),
          ),
        ),
        Text(
          fmtPct(pct),
          style: AppTypography.body.copyWith(
            color: pctColor(pct, context),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}

/// A vertically stacked label/value cell used inside the P&L card.
Widget pnlStat(String label, String value, Color valueColor, Color labelColor) {
  return Expanded(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTypography.captionSm.copyWith(color: labelColor)),
        SizedBox(height: AppSpacing.space2),
        Text(
          value,
          style: AppTypography.caption.copyWith(
            fontWeight: FontWeight.w600,
            color: valueColor,
          ),
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
  );
}
