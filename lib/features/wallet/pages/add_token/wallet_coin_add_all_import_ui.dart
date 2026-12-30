// ignore_for_file: invalid_use_of_protected_member

part of 'wallet_coin_add_all.dart';

/// Import-token-tab UI widgets for [_WalletCoinAddAllState].
///
/// Contains: coinListTokenWidget, coinItemToken, importTokenWidget,
/// importButtonWidget.
///
/// Form-field widgets (addressWidget, symbolWidget, decimalWidget,
/// _buildContractStateWidget) are in wallet_coin_add_all_import_form_ui.dart.
extension _WalletCoinAddAllImportUI on _WalletCoinAddAllState {
  Widget coinListTokenWidget() {
    if (coinlistToken.isEmpty || showImportWidget) {
      return importTokenWidget();
    }
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: coinlistToken.length,
            itemBuilder: (context, int index) =>
                coinItemToken(coinlistToken[index]),
          ),
        ),
        _bottomAction(
          AppButton(
            label: S.of(context).g_key_159,
            onPressed: () => updateView(() => showImportWidget = true),
            loading: load == Load.loading,
          ),
        ),
      ],
    );
  }

  Widget coinItemToken(Map<String, dynamic> rowValue) {
    return TokenListRow(
      iconUrl: rowValue['icon']?.toString() ?? '',
      name: rowValue['miniName'].toString(),
      detail: rowValue['contract']?.toString() ?? '',
      trailing: TokenToggleButton(
        added: true,
        busy: rowValue['edit'] == true,
        onTap: () => removeCustomerCoinToken(rowValue),
      ),
    );
  }

  Widget _bottomAction(Widget child) => Padding(
    padding: EdgeInsets.symmetric(vertical: AppSpacing.space6),
    child: child,
  );

  Widget importTokenWidget() {
    final c = AppColorTokens.of(context);
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                AppCard(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        Icons.warning_amber_rounded,
                        size: 20,
                        color: c.danger,
                      ),
                      SizedBox(width: AppSpacing.space4),
                      Expanded(
                        child: Text(
                          S.of(context).g_token_m_key_10,
                          style: AppTypography.footnote.copyWith(
                            color: c.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                addressWidget(),
                symbolWidget(),
                decimalWidget(),
              ],
            ),
          ),
        ),
        _bottomAction(importButtonWidget()),
      ],
    );
  }

  Widget importButtonWidget() {
    return Row(
      children: [
        if (showImportWidget) ...[
          Expanded(
            child: AppButton(
              label: S.of(context).g_key_79,
              variant: AppButtonVariant.secondary,
              onPressed: () => updateView(() => showImportWidget = false),
            ),
          ),
          SizedBox(width: AppSpacing.space4),
        ],
        Expanded(
          child: AppButton(
            label: S.of(context).g_token_m_key_9,
            onPressed: importButton,
            loading: load == Load.loading,
          ),
        ),
      ],
    );
  }
}
