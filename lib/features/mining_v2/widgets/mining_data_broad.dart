// Copyright 2021-2026 N42 Inc. All rights reserved.

import 'package:flutter/material.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/custom_popup_menu_wrap.dart';

/// One reward figure: label, value and an optional explanation.
class MiningDataBroad extends StatelessWidget {
  final String titleText;
  final String value;
  final bool showTips;
  final String? tipsText;

  const MiningDataBroad({
    super.key,
    required this.titleText,
    required this.value,
    this.showTips = false,
    this.tipsText,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titleText,
                style: AppTypography.footnote.copyWith(color: c.textSecondary),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: AppTypography.headline.copyWith(color: c.textPrimary),
              ),
            ],
          ),
        ),
        if (showTips)
          CustomPopupMenuWrap(
            key: ValueKey(titleText),
            verticalMargin: AppSpacing.space6,
            defView: SizedBox.square(
              dimension: 44,
              child: Icon(
                Icons.info_outline_rounded,
                size: 18,
                color: c.textTertiary,
              ),
            ),
            menuItemView: Container(
              decoration: BoxDecoration(
                borderRadius: AppRadius.brLg,
                color: c.bgElevated,
                border: Border.all(color: c.border, width: 0.5),
              ),
              margin: EdgeInsets.symmetric(horizontal: AppSpacing.space12),
              padding: EdgeInsets.all(AppSpacing.space6),
              child: Text(
                tipsText ?? '',
                style: AppTypography.footnote.copyWith(color: c.textPrimary),
              ),
            ),
          ),
      ],
    );
  }
}
