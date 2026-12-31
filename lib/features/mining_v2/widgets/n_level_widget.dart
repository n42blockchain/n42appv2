import 'package:flutter/material.dart';

import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// The stake of a plan and when it unlocks.
class NLevelWidget extends StatelessWidget {
  final int nNum;

  const NLevelWidget({super.key, required this.nNum});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: NLevelSummary(nNum: nNum),
    );
  }
}

class NLevelSummary extends StatelessWidget {
  final int nNum;

  const NLevelSummary({super.key, required this.nNum});

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Row(
      children: [
        Image.asset("assets/mining/ast_50.png", width: 72, height: 72),
        SizedBox(width: AppSpacing.space8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    "$nNum",
                    style: AppTypography.displayXl.copyWith(
                      color: c.textPrimary,
                    ),
                  ),
                  SizedBox(width: AppSpacing.space2),
                  Text(
                    CoinType.N.name,
                    style: AppTypography.headline.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppSpacing.space2),
              Text(
                S.of(context).g_mining_unlock_period,
                style: AppTypography.footnote.copyWith(color: c.textSecondary),
              ),
              Text(
                S.of(context).g_mining_unlockable_anytime,
                style: AppTypography.footnote.copyWith(color: c.textPrimary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
