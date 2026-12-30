import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';

class TaskValueBar extends StatelessWidget {
  const TaskValueBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).disabledBg,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppRadius.xl),
          topRight: Radius.circular(AppRadius.xl),
        ),
      ),
      child: Row(
        // mainAxisAlignment:MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            flex: 1,
            child: Padding(
              padding: EdgeInsets.only(left: AppSpacing.space12),
              child: Text(
                S.current.g_key_wallet_k54,
                style: AppTypography.footnote.copyWith(
                  color: AppColorTokens.of(context).textSecondary,
                ),
                textAlign: TextAlign.left,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              // "Reward",
              S.of(context).g_mining_key_48,
              style: AppTypography.footnote.copyWith(
                color: AppColorTokens.of(context).textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding: EdgeInsets.only(right: AppSpacing.space12),
              child: Text(
                // "Time",
                S.of(context).g_key_wallet_k25,
                style: AppTypography.footnote.copyWith(
                  color: AppColorTokens.of(context).textSecondary,
                ),
                textAlign: TextAlign.right,
              ),
            ),
          ),
          // Text("status"),
        ],
      ),
    );
  }
}
