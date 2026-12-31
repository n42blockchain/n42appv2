import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/features/mining_v2/widgets/n_level_widget.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';

class MiningBoardWidget extends StatelessWidget {
  final int nNum;

  /// Null while it is loading or could not be read.
  final int? cReward;

  const MiningBoardWidget({
    super.key,
    required this.nNum,
    required this.cReward,
  });

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final divider = Divider(
      height: 0.5,
      thickness: 0.5,
      indent: 0,
      endIndent: 0,
      color: c.border,
    );
    return Container(
      padding: EdgeInsets.all(AppSpacing.space8),
      decoration: BoxDecoration(
        color: c.bgSurface,
        borderRadius: AppRadius.brXl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            s.g_mining_key_62, // "Entry"
            style: AppTypography.headline.copyWith(color: c.textPrimary),
          ),
          SizedBox(height: AppSpacing.space8),
          NLevelSummary(nNum: nNum),
          SizedBox(height: AppSpacing.space8),
          divider,
          _buildItem(
            c,
            s.g_mining_key_33,
            cReward == null
                ? '—'
                : "${toEther('$cReward', 9)} ${CoinType.N.name}",
          ),
          divider,
          _buildItem(c, s.g_mining_key_36, s.g_mining_key_72),
          divider,
          _buildItem(c, s.g_mining_key_34, s.g_mining_key_74),
        ],
      ),
    );
  }

  Widget _buildItem(AppColorTokens c, String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: AppTypography.footnote.copyWith(color: c.textSecondary),
            ),
          ),
          SizedBox(width: AppSpacing.space6),
          Expanded(
            flex: 3,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: AppTypography.footnote.copyWith(color: c.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
