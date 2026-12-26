import 'package:flutter/material.dart';
import 'package:n42_wallet/generated/l10n.dart';

import 'package:n42_wallet/features/mining_v2/pages/mining_plans_v2.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

/// Invites a wallet without a stake to pick a mining plan.
class PlansWidget extends StatelessWidget {
  final VoidCallback? onTap;

  const PlansWidget({this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  S.of(context).g_mining_key_6,
                  style: AppTypography.body.copyWith(color: c.textPrimary),
                ),
              ),
              SizedBox(width: AppSpacing.space6),
              Image.asset('assets/mining/miningv3_coin.png', height: 64),
            ],
          ),
          SizedBox(height: AppSpacing.space8),
          AppButton(
            label: S.of(context).g_mining_key_7,
            onPressed:
                onTap ??
                () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MiningPlansV2()),
                ),
          ),
        ],
      ),
    );
  }
}
