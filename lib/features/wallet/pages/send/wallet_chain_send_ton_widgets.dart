part of 'wallet_chain_send_ton.dart';

/// UI widget build methods for [_WalletChainSendTonState].
///
/// Depends on [_TonSendLogicMixin] for all shared state and business methods.
mixin _TonSendWidgetsMixin on _TonSendLogicMixin {
  Widget toWidget() {
    return Container(
      margin: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_wallet_receiver_address,
            style: AppTypography.body.copyWith(
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.space4),
          AppTextField(
            variant: AppTextFieldVariant.standard,
            controller: toTextEditingController,
            focusNode: toNode,
            hint: S.of(context).g_key_155,
            onEditingComplete: () {
              FocusScope.of(context).requestFocus(valueNode);
              toAddressCheck(toTextEditingController.text.trim());
            },
            maxLines: 3,
            hintStyle: AppTypography.body.copyWith(
              color: AppColorTokens.of(context).textTertiary,
            ),
            minHeight: 96.0,
            errorMessage: toErrorMessage,
            actions: [
              AppFieldAction(
                child: buildSendIconBtn(context, Icons.qr_code_scanner),
                onTap: scanQR,
              ),
              AppFieldAction(
                child: buildSendIconBtn(context, Icons.paste_outlined),
                onTap: pasteAddress,
              ),
              AppFieldAction(
                child: buildSendIconBtn(context, Icons.menu_book_outlined),
                onTap: searchToAddressWidget,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget noteWidget() {
    final coin = widget.coinModel.coin;
    if (coin['blockchainType'] != BlockchainType.Ethereum.name ||
        coin['isContract'] != false) {
      return const SizedBox.shrink();
    }
    return Container(
      margin: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_key_wallet_k58,
            style: AppTypography.body.copyWith(
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
          SizedBox(height: AppSpacing.space4),
          AppTextField(
            variant: AppTextFieldVariant.standard,
            controller: noteTextEditingController,
            focusNode: noteNode,
            hint: S.of(context).nicknameMessage(100),
            errorMessage: noteErrorMessage,
            suffix: Text(
              '${noteTextEditingController.text.length}/100',
              style: AppTypography.captionSm.copyWith(
                color: AppColorTokens.of(context).textSubtitle,
              ),
            ),
            onEditingComplete: () {
              FocusScope.of(context).requestFocus(toNode);
            },
            onChanged: (String value) {
              noteErrorMessage = value.length > 100
                  ? S.of(context).nicknameMessage(100)
                  : '';
              setState(() {});
            },
            maxLines: 2,
          ),
        ],
      ),
    );
  }

  Widget amountWidget() {
    return Container(
      margin: EdgeInsets.all(AppSpacing.space8),
      child: AppCard(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(
                left: AppSpacing.space8,
                right: AppSpacing.space8,
                top: AppSpacing.space8,
              ),
              child: Row(
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 100.0),
                    child: Text(
                      S.of(context).g_key_44,
                      style: AppTypography.body.copyWith(
                        color: AppColorTokens.of(context).textPrimary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: AppSpacing.space4),
                  Expanded(child: amountBalanceWidget()),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 10.0),
              decoration: BoxDecoration(
                borderRadius: AppRadius.brMd,
                color: AppColorTokens.of(context).bgSurface,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF101828).withAlpha(0),
                    offset: const Offset(0, 1),
                    blurRadius: 2.0,
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTextField(
                    variant: AppTextFieldVariant.standard,
                    controller: valueTextEditingController,
                    focusNode: valueNode,
                    hint: S.of(context).g_key_44,
                    hintStyle: AppTypography.displayLg.copyWith(
                      color: AppColorTokens.of(context).textTertiary,
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    onChanged: (value) => amountCheck(value: value),
                    onEditingComplete: () {
                      amountCheck();
                      FocusScope.of(context).requestFocus(toNode);
                    },
                    fontSize: AppTypography.displayLg.fontSize,
                    textAlignVertical: TextAlignVertical.center,
                    errorMessage: amountErrorMessage,
                    actions: [
                      SendFormActions.max(context: context, onTap: maxTag),
                    ],
                  ),
                  Divider(
                    height: 0.5,
                    indent: AppSpacing.space8,
                    endIndent: AppSpacing.space8,
                  ),
                  ownerAddress(),
                  buildUsdEquivalent(
                    context,
                    valueTextEditingController.text,
                    widget.coinModel.coinPrice,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget amountBalanceWidget() {
    final String unit = widget.coinModel.coin['unit'].toString().toUpperCase();
    return Text(
      '${widget.coinModel.balanceStringAll()} $unit',
      style: AppTypography.body.copyWith(
        color: AppColorTokens.of(context).textPrimary,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: TextAlign.right,
    );
  }

  Widget ownerAddress() {
    final addr = dataUtils.addressFarmat(widget.coinModel.address.toString());
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: AppSpacing.space4,
        horizontal: AppSpacing.space8,
      ),
      child: Text(
        addr,
        style: AppTypography.body.copyWith(
          color: AppColorTokens.of(context).textSubtitle,
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget minerFeeWidget() {
    final coin = widget.coinModel.coin;
    final bool isContract = coin['isContract'] == true;
    final int decimals = isContract
        ? (chainModel?.coin['decimals'] ?? 0)
        : coin['decimals'] as int;
    final String title = coin['coinType']?.toString() ?? '';
    final String feeText =
        '${toEther(totalGasPrice.toString(), decimals)} $title';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isContract)
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space8,
              vertical: AppSpacing.space2,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    S.of(context).g_key_29,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.body.copyWith(
                      color: AppColorTokens.of(context).textSubtitle,
                    ),
                  ),
                ),
                Text(
                  '${chainModel?.balanceDoubleAll() ?? 0} ${(chainModel?.coin['unit'] ?? '').toString().toUpperCase()}',
                  style: AppTypography.body.copyWith(
                    color: AppColorTokens.of(context).brandFill,
                  ),
                ),
              ],
            ),
          ),
        NonEvmFeeCompact(feeText: feeText, onTap: null),
      ],
    );
  }

  Widget errorMessageWidget() {
    if (errorMessage.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: EdgeInsets.only(
        top: 10.0,
        left: AppSpacing.space8,
        right: AppSpacing.space8,
      ),
      padding: EdgeInsets.all(AppSpacing.space8),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(AppSpacing.space4)),
        color: AppColorTokens.of(context).dangerBg,
      ),
      child: Text(
        errorMessage,
        style: AppTypography.body.copyWith(
          color: AppColorTokens.of(context).danger,
        ),
      ),
    );
  }
}
