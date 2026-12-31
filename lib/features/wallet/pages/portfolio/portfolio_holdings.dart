// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/pages/portfolio/portfolio_models.dart';
import 'package:n42_wallet/features/wallet/pages/portfolio/portfolio_widgets.dart';

class HoldingRow extends StatelessWidget {
  final CoinRecord record;
  final double totalValue;

  const HoldingRow({super.key, required this.record, required this.totalValue});

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    // Without a price neither the value, share nor gain can be stated.
    final priced = record.value > 0;
    final share = priced && totalValue > 0
        ? record.value / totalValue * 100
        : null;
    final isUp = record.percentage >= 0;

    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space6),
      child: Row(
        children: [
          CoinLogo(url: record.icon, symbol: record.symbol),
          SizedBox(width: AppSpacing.space6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // The amount moves to its own line when both do not fit.
                _pair(
                  Text(
                    record.symbol.toUpperCase(),
                    style: AppTypography.headline.copyWith(
                      color: c.textPrimary,
                    ),
                  ),
                  Text(
                    priced ? fmtUsd(record.value) : '—',
                    style: AppTypography.headline.copyWith(
                      color: c.textPrimary,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                _pair(
                  Text(
                    share == null ? '—' : '${share.toStringAsFixed(1)}%',
                    style: AppTypography.footnote.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
                  Text(
                    priced
                        ? '${fmtPnl(calcPnl(record.value, record.percentage))}'
                              ' (${fmtPercent(record.percentage)})'
                        : '—',
                    style: AppTypography.footnote.copyWith(
                      color: priced
                          ? AppContrast.ensure(
                              isUp ? c.success : c.danger,
                              [c.bgSurface],
                              darken:
                                  Theme.of(context).brightness !=
                                  Brightness.dark,
                            )
                          : c.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pair(Widget start, Widget end) => Wrap(
    alignment: WrapAlignment.spaceBetween,
    crossAxisAlignment: WrapCrossAlignment.center,
    spacing: AppSpacing.space4,
    children: [start, end],
  );
}
