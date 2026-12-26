// ignore_for_file: invalid_use_of_protected_member

part of 'wallet_coin_add_all.dart';

/// Import-token form-field widgets for [_WalletCoinAddAllState].
///
/// Contains: addressWidget, symbolWidget, decimalWidget,
/// _buildContractStateWidget.
extension _WalletCoinAddAllImportFormUI on _WalletCoinAddAllState {
  /// 带标签、输入框和可选错误信息的表单行
  Widget _formField({
    required String label,
    required TextEditingController controller,
    required FocusNode focusNode,
    required String hintText,
    required String errorMessage,
    TextInputType keyboardType = TextInputType.text,
    VoidCallback? onEditingComplete,
    ValueChanged<String>? onChanged,
    List<Widget> trailing = const [],
  }) {
    final c = AppColorTokens.of(context);
    // Plain style without a `height` multiplier: the non-collapsed decorator
    // handles vertical centering, and a height multiplier would offset the hint.
    final TextStyle fieldStyle = TextStyle(
      fontSize: AppTypography.headline.fontSize,
      fontFamily: AppTypography.headline.fontFamily,
      fontWeight: FontWeight.w400,
      letterSpacing: AppTypography.headline.letterSpacing,
      color: c.textPrimary,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.footnote.copyWith(color: c.textSecondary),
        ),
        Container(
          alignment: Alignment.center,
          padding: EdgeInsetsDirectional.only(
            start: AppSpacing.space8,
            end: AppSpacing.space2,
          ),
          margin: EdgeInsets.symmetric(vertical: AppSpacing.space4),
          decoration: BoxDecoration(
            borderRadius: AppRadius.brLg,
            color: c.bgSurface,
          ),
          constraints: const BoxConstraints(minHeight: 50),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: TextField(
                  style: fieldStyle,
                  controller: controller,
                  focusNode: focusNode,
                  textInputAction: TextInputAction.next,
                  keyboardType: keyboardType,
                  decoration: InputDecoration(
                    hintText: hintText,
                    hintStyle: fieldStyle.copyWith(color: c.textSecondary),
                    // Fill the whole grey field surface, with no decorator
                    // box drawn on top of it in any focus/error state.
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    focusedErrorBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    isCollapsed: false,
                    isDense: false,
                    contentPadding: EdgeInsets.zero,
                  ),
                  maxLines: 1,
                  onChanged: onChanged,
                  onEditingComplete: onEditingComplete,
                ),
              ),
              ...trailing,
            ],
          ),
        ),
        if (errorMessage.isNotEmpty)
          Container(
            alignment: Alignment.centerLeft,
            child: Text(
              errorMessage,
              style: AppTypography.footnote.copyWith(color: c.danger),
            ),
          ),
      ],
    );
  }

  // ── 公共 API ────────────────────────────────────────────────

  Widget addressWidget() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: AppSpacing.space6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _formField(
            label: S.of(context).g_token_m_key_6,
            controller: tokenEditingController,
            focusNode: tokenFocusNode,
            hintText: S.of(context).g_key_155,
            errorMessage: tokenErrorMessage,
            onChanged: _onContractAddressChanged,
            onEditingComplete: () {
              FocusScope.of(context).requestFocus(symbolFocusNode);
              addressCheck(tokenEditingController.text);
              updateView();
            },
            trailing: [
              // 扫码按钮
              AppTapArea(
                onTap: scanQR,
                tooltip: S.of(context).g_key_4,
                customBorder: const CircleBorder(),
                child: Icon(
                  Icons.qr_code_scanner_rounded,
                  size: 20,
                  color: AppColorTokens.of(context).textPrimary,
                ),
              ),
              // 粘贴按钮
              AppButton(
                label: S.of(context).g_key_166,
                variant: AppButtonVariant.text,
                expand: false,
                onPressed: () async {
                  final cd = await Clipboard.getData(Clipboard.kTextPlain);
                  if (!mounted) return;
                  final text = cd?.text;
                  if (text != null && text != "null") {
                    tokenEditingController.text = text;
                    // Same path as typing: drops the previous token's
                    // symbol and decimals, then looks the contract up.
                    _onContractAddressChanged(text);
                  }
                },
              ),
            ],
          ),
          // 合约校验状态提示
          _buildContractStateWidget(),
        ],
      ),
    );
  }

  Widget _buildContractStateWidget() {
    if (_contractState.isEmpty) return const SizedBox.shrink();

    const double iconSize = 16;
    final double gap = AppSpacing.space2;
    final c = AppColorTokens.of(context);
    final Color errorColor = c.danger;
    final Color warningColor = AppContrast.ensure(c.warning, [
      c.bgBase,
    ], darken: Theme.of(context).brightness != Brightness.dark);
    final Color successColor = AppContrast.ensure(c.success, [
      c.bgBase,
    ], darken: Theme.of(context).brightness != Brightness.dark);

    final content = switch (_contractState) {
      'loading' => Row(
        children: [
          SizedBox(
            width: AppSpacing.space6,
            height: AppSpacing.space6,
            child: CircularProgressIndicator(strokeWidth: 2, color: c.brand),
          ),
          SizedBox(width: gap),
          Text(
            S.of(context).g_ui_token_lookup,
            style: AppTypography.footnote.copyWith(color: c.textSecondary),
          ),
        ],
      ),
      'found' => Row(
        children: [
          Icon(Icons.check_circle_outline, color: successColor, size: iconSize),
          SizedBox(width: gap),
          Expanded(
            child: Text(
              S.of(context).g_ui_token_found(_contractHint),
              style: AppTypography.footnote.copyWith(color: successColor),
            ),
          ),
        ],
      ),
      'notFound' => Row(
        children: [
          Icon(Icons.info_outline, color: warningColor, size: iconSize),
          SizedBox(width: gap),
          Expanded(
            child: Text(
              S.of(context).g_ui_token_manual,
              style: AppTypography.footnote.copyWith(color: warningColor),
            ),
          ),
        ],
      ),
      // A failed lookup used to render nothing. When the field already has a
      // specific validation message it is shown there instead, to avoid a
      // duplicate line.
      'error' =>
        tokenErrorMessage.isEmpty
            ? Row(
                children: [
                  Icon(Icons.error_outline, color: errorColor, size: iconSize),
                  SizedBox(width: gap),
                  Expanded(
                    child: Text(
                      S.of(context).g_key_error_3,
                      style: AppTypography.footnote.copyWith(color: errorColor),
                    ),
                  ),
                ],
              )
            : const SizedBox.shrink(),
      _ => const SizedBox.shrink(),
    };

    return Padding(
      padding: EdgeInsets.only(top: AppSpacing.space2),
      child: content,
    );
  }

  Widget symbolWidget() {
    return _formField(
      label: S.of(context).g_token_m_key_7,
      controller: symbolEditingController,
      focusNode: symbolFocusNode,
      hintText: S.of(context).g_token_m_key_7,
      errorMessage: symbolErrorMessage,
      onEditingComplete: () {
        FocusScope.of(context).requestFocus(decimalFocusNode);
      },
    );
  }

  Widget decimalWidget() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: AppSpacing.space6),
      child: _formField(
        label: S.of(context).g_token_m_key_8,
        controller: decimalEditingController,
        focusNode: decimalFocusNode,
        hintText: S.of(context).g_token_m_key_8,
        errorMessage: decimalErrorMessage,
        keyboardType: TextInputType.numberWithOptions(decimal: true),
        onEditingComplete: () {
          FocusScope.of(context).requestFocus(tokenFocusNode);
        },
      ),
    );
  }
}
