import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_security_verification.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/generated/l10n.dart';

class SwapAstSummary extends StatefulWidget {
  final String send;
  final String receive;
  final String balance;
  final String date;
  final String payCoin;
  const SwapAstSummary(
    this.send,
    this.receive,
    this.balance,
    this.date, {
    required this.payCoin,
    super.key,
  });

  @override
  State<SwapAstSummary> createState() => _SwapAstSummaryState();
}

class _SwapAstSummaryState extends State<SwapAstSummary> {
  /// Blocks a second confirm tap while the verification page is open.
  bool _verifying = false;

  Widget _amount(String label, String value) {
    final tokens = AppColorTokens.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.bodySm.copyWith(color: tokens.textSecondary),
        ),
        SizedBox(height: AppSpacing.space2),
        Text(
          value,
          style: AppTypography.displayLg.copyWith(
            color: tokens.textPrimary,
            fontWeight: FontWeight.w600,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }

  Widget _summaryRow(String label, String value) {
    final tokens = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: AppTypography.bodySm.copyWith(color: tokens.textSecondary),
            ),
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            flex: 2,
            child: Text(
              value,
              style: AppTypography.bodySm.copyWith(
                color: tokens.textPrimary,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final tokens = AppColorTokens.of(context);
    final noteStyle = AppTypography.footnote.copyWith(
      // Fee notes are informative text: tertiary (~1.7:1) is too faint.
      color: tokens.textSecondary,
    );

    return Scaffold(
      appBar: AppBarWidget(text: s.g_swap_key_28),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.space8),
        children: [
          AppCard(
            padding: EdgeInsets.all(AppSpacing.space8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _amount(s.g_key_48, '${widget.send} ${widget.payCoin}'),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.space6),
                  child: Icon(
                    Icons.arrow_downward_rounded,
                    size: 20,
                    color: tokens.textSecondary,
                  ),
                ),
                _amount(s.g_key_33, '${widget.receive} ${CoinType.N.name}'),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.space6),
          AppCard(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space8,
              vertical: AppSpacing.space6,
            ),
            child: Column(
              children: [
                _summaryRow(
                  s.g_swap_key_29,
                  '${widget.balance} ${CoinType.N.name}',
                ),
                _summaryRow(s.g_swap_key_30, widget.date),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.space12),
          Text(s.g_swap_key_31(CoinType.N.name), style: noteStyle),
          SizedBox(height: AppSpacing.space4),
          Text(s.g_swap_key_32, style: noteStyle),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: EdgeInsets.all(AppSpacing.space8),
        child: Row(
          children: [
            Expanded(
              child: AppButton(
                label: s.g_key_79,
                onPressed: () => Navigator.pop(context),
                variant: AppButtonVariant.secondary,
              ),
            ),
            SizedBox(width: AppSpacing.space6),
            Expanded(
              child: AppButton(
                label: s.g_key_78,
                onPressed: _verifying
                    ? null
                    : () async {
                        setState(() => _verifying = true);
                        final r = await Navigator.push<bool>(
                          context,
                          MaterialPageRoute(
                            builder: (_) => WalletSecurityVerification(),
                          ),
                        );
                        if (!context.mounted) return;
                        if (r == true) {
                          Navigator.pop(context, true);
                          return;
                        }
                        setState(() => _verifying = false);
                      },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
