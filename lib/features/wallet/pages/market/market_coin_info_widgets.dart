import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/features/widgets/eso_image_cachemanager.dart';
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

/// Neutral segmented control. Leaves the accent to the page's main button.
class CoinInfoSegments extends StatelessWidget {
  const CoinInfoSegments({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
    this.expand = false,
    this.itemKeys,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  /// Fills the width with equal segments.
  final bool expand;
  final List<Key>? itemKeys;

  @override
  Widget build(BuildContext context) {
    final colors = AppColorTokens.of(context);
    Widget item(int i) {
      final selected = i == selectedIndex;
      return Semantics(
        key: itemKeys?[i],
        button: true,
        selected: selected,
        child: InkWell(
          onTap: () => onChanged(i),
          borderRadius: AppRadius.brPill,
          child: Container(
            constraints: const BoxConstraints(minHeight: AppTouch.minTarget),
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space6),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? colors.bgSurface : Colors.transparent,
              borderRadius: AppRadius.brPill,
            ),
            child: Text(
              labels[i],
              style: AppTypography.footnote.copyWith(
                color: selected ? colors.textPrimary : colors.textSecondary,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: colors.disabledBg,
        borderRadius: AppRadius.brPill,
      ),
      child: Row(
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        children: [
          for (var i = 0; i < labels.length; i++)
            if (expand) Expanded(child: item(i)) else item(i),
        ],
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
  return Padding(
    padding: EdgeInsets.only(
      top: AppSpacing.space12,
      left: AppSpacing.space8,
      right: AppSpacing.space8,
    ),
    child: AppCard(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space6,
      ),
      child: title != null
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    bottom: AppSpacing.space2,
                    top: AppSpacing.space2,
                  ),
                  child: coinInfoSectionTitle(context, title),
                ),
                child,
              ],
            )
          : child,
    ),
  );
}

Widget coinInfoSectionTitle(BuildContext context, String title) => Text(
  title,
  style: AppTypography.headline.copyWith(
    color: AppColorTokens.of(context).textPrimary,
  ),
);

TextStyle _labelStyle(BuildContext context) => AppTypography.subheadline
    .copyWith(color: AppColorTokens.of(context).textSecondary);

/// A label-value row with accent-colored value text.
Widget coinInfoStatRow(BuildContext context, String label, String value) {
  return ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 40),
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
            style: AppTypography.subheadline.copyWith(
              color: AppColorTokens.of(context).textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    ),
  );
}

/// A compact metric used by the market stats card.
Widget coinInfoMetricCard(
  BuildContext context, {
  required String label,
  required String value,
  String? caption,
  double? progress,
}) {
  final colors = AppColorTokens.of(context);
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: AppTypography.footnote.copyWith(color: colors.textSecondary),
      ),
      Text(
        value,
        style: AppTypography.headline.copyWith(color: colors.textPrimary),
      ),
      if (caption != null && caption.isNotEmpty)
        Text(
          caption,
          style: AppTypography.footnote.copyWith(color: colors.textSecondary),
        ),
      if (progress != null)
        Padding(
          padding: EdgeInsets.only(top: AppSpacing.space2),
          child: ClipRRect(
            borderRadius: AppRadius.brPill,
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 4,
              color: colors.brand,
              backgroundColor: colors.disabledBg,
            ),
          ),
        ),
    ],
  );
}

/// A label-percentage row where value color reflects positive/negative trend.
Widget coinInfoStatRowColored(BuildContext context, String label, double pct) {
  return ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 40),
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
          style: AppTypography.subheadline.copyWith(
            color: pctColor(pct, context),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    ),
  );
}

/// A vertically stacked label/value cell used inside the P&L card.
Widget pnlStat(String label, String value, Color valueColor, Color labelColor) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: AppTypography.footnote.copyWith(color: labelColor)),
      Text(value, style: AppTypography.headline.copyWith(color: valueColor)),
    ],
  );
}
