part of 'wallet_receive_qr.dart';

const double _qrSize = 264;

extension _WalletReceiveQrContent on _WalletReceiveQrState {
  Widget buildChainSelector() {
    // The provider mutates its list in place, so watch the usable chains only.
    ref.watch(
      wapBridgeProvider.select(
        (wallet) => wallet.coinModels
            .where(_WalletReceiveQrState._hasAddress)
            .map((cm) => cm.config.coinType)
            .join(','),
      ),
    );
    final available = ref
        .read(wapBridgeProvider)
        .coinModels
        .where(_WalletReceiveQrState._hasAddress)
        .toList();
    if (available.length <= 1) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space6),
      child: SizedBox(
        height: AppTouch.target,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
          itemCount: available.length,
          separatorBuilder: (_, _) => SizedBox(width: AppSpacing.space4),
          itemBuilder: (_, i) {
            final cm = available[i];
            return AppFilterChip(
              label: cm.config.coinType,
              selected: cm.config.coinType == coinType,
              onSelected: (_) => _switchChain(cm),
            );
          },
        ),
      ),
    );
  }

  Widget buildQrCard() {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    final secondary = AppTypography.subheadline.copyWith(
      color: c.textSecondary,
    );
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ImageNetWork(
                imageUrl: logoUrl,
                width: AppSpacing.space12,
                height: AppSpacing.space12,
                placeholder: 'assets/img/list_default.png',
              ),
              SizedBox(width: AppSpacing.space4),
              Flexible(
                child: Text(
                  network.isEmpty ? coinType : network,
                  style: AppTypography.headline.copyWith(color: c.textPrimary),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space6),
          SizedBox.square(dimension: _qrSize, child: _buildQr()),
          SizedBox(height: AppSpacing.space6),
          if (_amount.isNotEmpty && qrData.isNotEmpty) ...[
            Text(
              s.g_key_receive_request_line(_amount, symbol, network),
              textAlign: TextAlign.center,
              style: AppTypography.headline.copyWith(color: c.textPrimary),
            ),
            SizedBox(height: AppSpacing.space4),
          ],
          FutureBuilder<String?>(
            key: ValueKey('$coinType:$address'),
            future: _ensName,
            builder: (_, snapshot) => snapshot.data?.isNotEmpty == true
                ? Text(snapshot.data!, style: secondary)
                : const SizedBox.shrink(),
          ),
          if (address.isNotEmpty)
            SegmentedAddress(address, textAlign: TextAlign.center),
          SizedBox(height: AppSpacing.space6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.warning_amber_rounded,
                size: AppSpacing.space8,
                color: c.warning,
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Text(
                  s.g_app_share_key_1,
                  style: AppTypography.footnote.copyWith(
                    color: c.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Never paints a code without content: an empty QR still scans.
  Widget _buildQr() {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    if (qrData.isNotEmpty) {
      return Semantics(
        label: s.g_key_receive_payment_request,
        child: ClipRRect(
          borderRadius: AppRadius.brLg,
          child: QrImageView(
            backgroundColor: Colors.white,
            padding: EdgeInsets.all(AppSpacing.space8),
            data: qrData,
            version: QrVersions.auto,
          ),
        ),
      );
    }
    if (_deriving) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: c.disabledBg,
          borderRadius: AppRadius.brLg,
        ),
      );
    }
    if (address.isEmpty) {
      return AppEmptyState(
        icon: Icons.qr_code_2,
        title: s.g_key_5,
        action: AppButton(
          label: s.g_key_retry,
          variant: AppButtonVariant.secondary,
          expand: false,
          onPressed: _hydrateMissingAddress,
        ),
      );
    }
    return AppEmptyState(
      icon: Icons.qr_code_2,
      title: _amount.isEmpty ? s.g_key_ens_unavailable : s.g_ui3_invalid_amount,
    );
  }

  Widget buildAmountField() {
    return AppTextField(
      controller: amountCtrl,
      label: '${S.of(context).g_key_44} ($symbol)',
      hint: '0.0',
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(_amountInputRegex),
        DecimalPlacesInputFormatter(
          (_selectedTokenModel ?? _selectedChainModel).config.decimals,
        ),
      ],
      suffix: _amount.isNotEmpty
          ? IconButton(
              tooltip: S.of(context).g_a11y_clear,
              icon: const Icon(Icons.clear, size: 18),
              onPressed: amountCtrl.clear,
            )
          : null,
    );
  }

  Widget buildActions() {
    final s = S.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space8,
      ),
      child: Row(
        children: [
          Expanded(
            child: AppButton(
              label: s.g_key_share_link,
              variant: AppButtonVariant.secondary,
              onPressed: qrData.isEmpty ? null : shareLink,
            ),
          ),
          SizedBox(width: AppSpacing.space6),
          Expanded(
            child: AppButton(
              label: s.g_key_119,
              icon: Icons.copy_outlined,
              onPressed: address.isEmpty ? null : copyAddress,
            ),
          ),
        ],
      ),
    );
  }
}
