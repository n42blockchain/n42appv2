import 'package:n42_wallet/features/wallet/models/dex/dex_quote_model.dart';
import 'package:n42_wallet/features/wallet/pages/dex_swap/dex_swap_form_widgets.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_security_verification.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/generated/l10n.dart';

class DexSwapConfirm extends StatefulWidget {
  final DexQuoteModel quote;
  const DexSwapConfirm({required this.quote, super.key});

  @override
  State<DexSwapConfirm> createState() => _DexSwapConfirmState();
}

class _DexSwapConfirmState extends State<DexSwapConfirm> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_dex_confirm_title),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: _summary(),
        ),
      ),
      bottomNavigationBar: SafeArea(
        minimum: EdgeInsets.all(AppSpacing.space8),
        child: _actionRow(),
      ),
    );
  }

  Widget _summary() {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final q = widget.quote;
    final impact = q.priceImpactNum;
    final padding = EdgeInsets.symmetric(
      horizontal: AppSpacing.space8,
      vertical: AppSpacing.space6,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _amount(s.g_key_dex_you_pay, '${q.amountIn} ${q.tokenInSymbol}'),
              Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.space6),
                child: Icon(
                  Icons.arrow_downward_rounded,
                  size: 20,
                  color: c.textSecondary,
                ),
              ),
              _amount(
                s.g_key_dex_you_receive,
                '${q.amountOut} ${q.tokenOutSymbol}',
              ),
            ],
          ),
        ),
        if (impact >= 3.0) ...[
          SizedBox(height: AppSpacing.space6),
          DexErrorBanner(message: s.g_key_dex_price_impact_high(q.priceImpact)),
        ],
        SizedBox(height: AppSpacing.space6),
        AppCard(
          padding: padding,
          child: Column(
            children: [
              _row(
                s.g_key_dex_min_received,
                '${q.minAmountOut} ${q.tokenOutSymbol}',
              ),
              _row(
                s.g_key_dex_price_impact,
                q.priceImpact.isEmpty ? '—' : q.priceImpact,
                valueColor: switch (impact) {
                  >= 3.0 => c.textOnTintOf(c.danger),
                  >= 1.0 => c.textOnTintOf(c.warning),
                  _ => null,
                },
              ),
              _row(
                s.g_key_dex_gas_estimate,
                q.gasEstimate.isEmpty ? '—' : q.gasEstimate,
              ),
              _row(s.g_key_dex_best_source, q.source.isEmpty ? '—' : q.source),
              _row(s.g_key_dex_chain, q.chain),
            ],
          ),
        ),
        if (q.accountAddress.isNotEmpty) ...[
          SizedBox(height: AppSpacing.space6),
          AppCard(
            padding: padding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.g_dex_spending_account, style: _labelStyle),
                SizedBox(height: AppSpacing.space2),
                Text(
                  q.accountAddress,
                  style: AppTypography.bodySm.copyWith(color: c.textPrimary),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  TextStyle get _labelStyle => AppTypography.bodySm.copyWith(
    color: AppColorTokens.of(context).textSecondary,
  );

  /// Wraps rather than truncates: this is the amount being signed for.
  Widget _amount(String label, String value) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: _labelStyle),
      SizedBox(height: AppSpacing.space2),
      Text(
        value,
        style: AppTypography.displayLg.copyWith(
          color: AppColorTokens.of(context).textPrimary,
          fontWeight: FontWeight.w600,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    ],
  );

  Widget _row(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label, style: _labelStyle)),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            flex: 2,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: AppTypography.bodySm.copyWith(
                color: valueColor ?? AppColorTokens.of(context).textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionRow() {
    return Row(
      children: [
        Expanded(
          child: AppButton(
            label: S.of(context).g_key_79,
            variant: AppButtonVariant.secondary,
            onPressed: () => Navigator.pop(context, null),
          ),
        ),
        SizedBox(width: AppSpacing.space8),
        Expanded(
          child: AppButton(
            label: S.of(context).g_key_78,
            onPressed: () async {
              // Ignore a second tap while verification is already open.
              if (ModalRoute.of(context)?.isCurrent != true) return;
              final nav = Navigator.of(context);
              final bool? verified = await nav.push(
                MaterialPageRoute(builder: (_) => WalletSecurityVerification()),
              );
              if (verified == true) {
                nav.pop(true);
              }
            },
          ),
        ),
      ],
    );
  }
}
