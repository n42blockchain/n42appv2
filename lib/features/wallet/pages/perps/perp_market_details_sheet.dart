import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/pages/perps/hyperliquid_service.dart';
import 'package:n42_wallet/generated/l10n.dart';

Future<void> showPerpMarketDetails(BuildContext context, PerpMarket market) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (context) {
      final s = S.of(context);
      final rows = <(String, String)>[
        (s.g_audit_mark_price, formatPerpPrice(market.markPrice)),
        (s.g_audit_oracle_price, formatPerpPrice(market.oraclePrice)),
        (s.g_audit_volume, '\$${market.volume24h.toStringAsFixed(2)}'),
        (s.g_audit_open_interest, '${market.openInterest} ${market.symbol}'),
        (
          s.g_audit_funding,
          '${(market.fundingRate * 100).toStringAsFixed(6)}%',
        ),
        (s.g_audit_max_leverage, '${market.maxLeverage}×'),
      ];
      final c = AppColorTokens.of(context);
      return SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.space12,
          0,
          AppSpacing.space12,
          AppSpacing.space16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              '${market.symbol}-PERP',
              style: AppTypography.titleLg.copyWith(color: c.textPrimary),
            ),
            SizedBox(height: AppSpacing.space2),
            Text(
              s.g_key_perps_read_only,
              style: AppTypography.footnote.copyWith(color: c.textSecondary),
            ),
            SizedBox(height: AppSpacing.space8),
            for (final row in rows)
              Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.space6),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  spacing: AppSpacing.space8,
                  runSpacing: AppSpacing.space2,
                  children: [
                    Text(
                      row.$1,
                      style: AppTypography.subheadline.copyWith(
                        color: c.textSecondary,
                      ),
                    ),
                    SelectableText(
                      row.$2,
                      style: AppTypography.subheadline.copyWith(
                        fontWeight: FontWeight.w600,
                        color: c.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      );
    },
  );
}
