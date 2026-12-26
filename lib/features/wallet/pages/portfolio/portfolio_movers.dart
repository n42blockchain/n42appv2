// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/pages/portfolio/portfolio_models.dart';

// ─── Mover row ────────────────────────────────────────────────────────────────

class MoverRow extends StatelessWidget {
  final String label;
  final List<CoinRecord> records;

  const MoverRow({super.key, required this.label, required this.records});

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final isGainer = records.isNotEmpty && records.first.percentage >= 0;
    final valueStyle = AppTypography.subheadline.copyWith(
      color: c.textPrimary,
      fontWeight: FontWeight.w600,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          style: AppTypography.footnote.copyWith(color: c.textSecondary),
        ),
        for (final r in records)
          Padding(
            padding: EdgeInsets.only(top: AppSpacing.space4),
            child: Row(
              children: [
                Expanded(
                  child: Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: AppSpacing.space4,
                    children: [
                      Text(r.symbol.toUpperCase(), style: valueStyle),
                      Text(
                        fmtPnl(calcPnl(r.value, r.percentage)),
                        style: valueStyle,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                AppBadge(
                  label: fmtPercent(r.percentage),
                  tone: isGainer ? AppBadgeTone.success : AppBadgeTone.danger,
                ),
              ],
            ),
          ),
      ],
    );
  }
}
