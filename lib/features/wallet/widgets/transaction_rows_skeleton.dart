import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Loading placeholder shaped like [WalletChainInfoTransactionsItem] rows.
/// Static on purpose: a looping shimmer keeps the GPU busy while waiting.
class TransactionRowsSkeleton extends StatelessWidget {
  const TransactionRowsSkeleton({super.key, this.rows = 4});

  final int rows;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    Widget bar(double width, double height) => Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: c.disabledBg,
        borderRadius: AppRadius.brSm,
      ),
    );
    return Semantics(
      label: S.of(context).g_key_106.trim(),
      liveRegion: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < rows; i++)
            Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.space4),
              child: AppCard(
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: c.disabledBg,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: AppSpacing.space6),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        bar(72, 16),
                        SizedBox(height: AppSpacing.space4),
                        bar(112, 12),
                      ],
                    ),
                    const Spacer(),
                    bar(80, 16),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
