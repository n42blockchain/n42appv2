// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/pages/portfolio/portfolio_models.dart';
import 'package:n42_wallet/features/widgets/image_network.dart'
    show ImageNetWork;

// ─── Mover row ────────────────────────────────────────────────────────────────

class MoverRow extends StatelessWidget {
  final String label;
  final List<CoinRecord> records;
  final double Function(double, double) pnlFn;
  final String Function(double) fmtUsd;
  final Color textColor;

  const MoverRow({
    super.key,
    required this.label,
    required this.records,
    required this.pnlFn,
    required this.fmtUsd,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final isGainer = records.isNotEmpty && records.first.percentage >= 0;
    final labelColor = isGainer
        ? AppColorTokens.of(context).success
        : AppColorTokens.of(context).danger;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              isGainer
                  ? Icons.arrow_upward_rounded
                  : Icons.arrow_downward_rounded,
              size: 13.0,
              color: labelColor,
            ),
            SizedBox(width: AppSpacing.space2),
            Text(
              label,
              style: AppTypography.caption.copyWith(
                fontWeight: FontWeight.w600,
                color: labelColor,
              ),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.space2),
        for (final r in records)
          Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  child: r.icon.isNotEmpty
                      ? ImageNetWork(
                          imageUrl: r.icon,
                          width: AppSpacing.space12,
                          height: AppSpacing.space12,
                        )
                      : Container(
                          width: AppSpacing.space12,
                          height: AppSpacing.space12,
                          color: textColor.withAlpha(30),
                          child: Icon(
                            Icons.currency_bitcoin,
                            size: 14.0,
                            color: textColor.withAlpha(100),
                          ),
                        ),
                ),
                SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: Text(
                    r.symbol.toUpperCase(),
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.bodySm.copyWith(
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '${r.percentage >= 0 ? '+' : ''}${r.percentage.toStringAsFixed(2)}%',
                      style: AppTypography.bodySm.copyWith(
                        fontWeight: FontWeight.w600,
                        color: labelColor,
                      ),
                    ),
                    Text(
                      fmtUsd(pnlFn(r.value, r.percentage)),
                      style: AppTypography.caption.copyWith(
                        color: labelColor.withAlpha(200),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }
}
