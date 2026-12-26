part of 'wallet_chain_send_xrp.dart';

/// UI widget build methods for [_WalletChainSendXrpState].
///
/// Depends on [_XrpSendLogicMixin] for all shared state and business methods.
mixin _XrpSendWidgetsMixin on _XrpSendLogicMixin {
  List<String> balanceLines() {
    final s = S.of(context);
    final unit = widget.coinModel.config.unit;
    if (widget.coinModel.config.blockchainType != BlockchainType.Ripple.name) {
      return [
        s.g_ui_balance_value('${widget.coinModel.balanceStringAll()} $unit'),
      ];
    }

    final double tBalance = widget.coinModel.balanceDoubleAll();
    dec.Decimal uBalance = dec.Decimal.zero;
    if (tBalance > lockValue.toDouble()) {
      uBalance = dec.Decimal.parse(tBalance.toString()) - lockValue;
    }
    return [
      '${s.g_key_29}: ${dec.Decimal.parse(tBalance.toString())} $unit',
      '${s.g_key_xml_0}: $lockValue $unit',
      '${s.g_key_43}: $uBalance $unit',
    ];
  }

  /// Offers to check whether the recipient account exists on the ledger.
  Widget recipientAccountCard() {
    if (accountXrp['address'] == "") return const SizedBox.shrink();
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.only(top: AppSpacing.space8),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              S.of(context).g_key_t_46,
              style: AppTypography.footnote.copyWith(color: c.textSecondary),
            ),
            if (accountXrp['account'] != '')
              Text(
                accountXrp['account'],
                style: AppTypography.subheadline.copyWith(color: c.textPrimary),
              ),
            SendFieldError(accountXrp['error']),
            AppButton(
              label: S.of(context).g_key_t_47,
              variant: AppButtonVariant.text,
              loading: accountXrp['load'] == Load.loading,
              onPressed: () => checkAccountXRP(toTextEditingController.text),
            ),
          ],
        ),
      ),
    );
  }
}
