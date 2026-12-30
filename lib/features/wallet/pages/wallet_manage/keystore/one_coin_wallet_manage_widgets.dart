part of 'one_coin_wallet_manage.dart';

mixin _OneCoinWalletManageWidgetsMixin on ConsumerState<OneCoinWalletManage> {
  String? get mnemonic;
  String? get coinPath;
  set coinPath(String? value);
  String? get addrType;
  set addrType(String? value);
  String? get pk;
  int get pathIndex;
  List<dynamic> get pathList;
  Load get load;
  set load(Load value);
  String? get publicKey;
  void addPath();
  void removePath(int index);
  void chagePath(int index);
  Future<void> jumpExportKeystoreDescPage({String? password});
  void showChangeAddress();

  BoxDecoration get _sectionDecoration => BoxDecoration(
    color: AppColorTokens.of(context).bgSurface,
    borderRadius: AppRadius.brMd,
  );

  EdgeInsets get _sectionPadding => EdgeInsets.symmetric(
    vertical: AppSpacing.space8,
    horizontal: AppSpacing.space8,
  );

  EdgeInsets get _sectionMargin => EdgeInsets.symmetric(
    horizontal: AppSpacing.space8,
    vertical: AppSpacing.space4,
  );

  bool get _hasMnemonic =>
      !widget.walletInfo.watchOnly && widget.walletInfo.privateKey == null;

  // ── Wallet info section ────────────────────────────────────────────────────

  Widget _buildWalletInfo() {
    final isBtc =
        widget.model.config.blockchainType == BlockchainType.Bitcoin.name;
    final pathCount = isBtc
        ? (widget.model.coin['path'] as Map<String, dynamic>).length
        : 1;

    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: _sectionDecoration,
      padding: _sectionPadding,
      margin: _sectionMargin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCoinNameRow(),
          Divider(height: AppSpacing.space12),
          _buildAddressLabelRow(pathCount),
          SizedBox(height: AppSpacing.space4),
          EnsAddressDisplay(
            address: widget.model.address ?? "",
            coinType: _coinTypeForEns,
            style: EnsDisplayStyle.compact,
            showAvatar: true,
            showCopy: true,
            fontSize: AppTypography.body.fontSize,
          ),
          _buildPublicKeyRow(),
          if (_hasMnemonic) ...[
            Divider(height: AppSpacing.space12),
            _buildPathRow(),
            _buildPathList(),
          ],
        ],
      ),
    );
  }

  String get _coinTypeForEns {
    final coinType = widget.model.config.coinType;
    return coinType.isEmpty ? 'ETH' : coinType;
  }

  Widget _buildCoinNameRow() {
    return Row(
      children: [
        Text(
          widget.model.config.name,
          style: AppTypography.title.copyWith(
            color: AppColorTokens.of(context).textPrimary,
          ),
        ),
        Text(
          " (${widget.model.config.miniName})",
          style: AppTypography.body.copyWith(
            color: AppColorTokens.of(context).textSubtitle,
          ),
        ),
      ],
    );
  }

  Widget _buildAddressLabelRow(int pathCount) {
    return Row(
      children: [
        Expanded(
          child: Text(
            "${S.of(context).g_key_address}: ",
            style: AppTypography.headline.copyWith(
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
        ),
        if (pathCount > 1)
          AppTapArea(
            onTap: showChangeAddress,
            child: Container(
              margin: EdgeInsets.only(right: 10.0),
              child: Row(
                children: [
                  Text(
                    widget.model.addrType,
                    style: AppTypography.body.copyWith(
                      color: AppColorTokens.of(context).brand,
                    ),
                  ),
                  Icon(
                    Icons.keyboard_arrow_down_outlined,
                    size: 20.0,
                    color: AppColorTokens.of(context).brand,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildPathRow() {
    final coinInfo = widget.walletInfo.coinInfo![widget.model.config.coinType];
    final displayPath = coinPath == null
        ? ""
        : getPathWithIndex(coinPath!, coinInfo['pathIndex'] ?? 0);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(
            "${S.of(context).g_key_wallet_k53}:",
            overflow: TextOverflow.ellipsis,
            style: AppTypography.headline.copyWith(
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
        ),
        Expanded(
          child: Text(
            "($displayPath)",
            style: AppTypography.body.copyWith(
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
        ),
        AppTapArea(
          onTap: addPath,
          tooltip: S.of(context).g_a11y_add_path,
          customBorder: const CircleBorder(),
          child: Container(
            height: AppSpacing.space12,
            width: AppSpacing.space12,
            padding: EdgeInsets.all(AppSpacing.space2),
            child: Icon(
              Icons.add_circle_outline,
              color: AppColorTokens.of(context).brand,
              size: 20.0,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPathList() {
    final visibleCount = pathList.length > 4 ? 4 : pathList.length;
    return SizedBox(
      // Rows are AppTouch.scaled(100) tall plus a 1px divider.
      height: (AppTouch.scaled(100) + 0.5) * visibleCount,
      child: ListView.separated(
        itemCount: pathList.length,
        separatorBuilder: (_, _) => Divider(height: 0.5),
        itemBuilder: (context, int index) {
          final pIndex = pathList[index] as int;
          final path = getPathWithIndex(
            widget.model.config.pathForAddrType(widget.model.addrType)!,
            pIndex,
          );
          return _buildPathItem(index, pIndex, path);
        },
      ),
    );
  }

  Widget _buildPathItem(int index, int pIndex, String path) {
    final isSelected = pIndex == pathIndex;

    return Container(
      alignment: Alignment.centerLeft,
      height: AppTouch.scaled(100),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppTapArea(
            onTap: isSelected ? null : () => chagePath(index),
            semanticLabel: path,
            child: Container(
              margin: EdgeInsets.only(right: AppSpacing.space2),
              height: AppSpacing.space12,
              width: AppSpacing.space12,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColorTokens.of(context).brandFill
                    : AppColorTokens.of(context).disabledBg,
                borderRadius: AppRadius.brSm,
              ),
              child: isSelected
                  ? Icon(
                      Icons.check,
                      color: AppColorTokens.of(context).onBrandFill,
                      size: 20.0,
                    )
                  : null,
            ),
          ),
          Expanded(
            child: Text(
              path,
              style: AppTypography.body.copyWith(
                color: AppColorTokens.of(context).textSubtitle,
              ),
            ),
          ),
          if (pIndex != 0 && !isSelected)
            AppTapArea(
              onTap: () => removePath(index),
              tooltip: S.of(context).g_alert_remove,
              customBorder: const CircleBorder(),
              child: Container(
                padding: EdgeInsets.all(10.0),
                child: Icon(
                  Icons.remove,
                  color: AppColorTokens.of(context).textPrimary,
                  size: 20.0,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ── Public key row ──────────────────────────────────────────────────────────

  Widget _buildPublicKeyRow() {
    final pub = publicKey;
    if (pub == null || pub.isEmpty) return const SizedBox.shrink();
    final short = pub.length > 20
        ? '${pub.substring(0, 10)}…${pub.substring(pub.length - 8)}'
        : pub;
    return Padding(
      padding: EdgeInsets.only(top: AppSpacing.space4),
      child: Row(
        children: [
          Text(
            "${S.of(context).g_key_pubkey}: ",
            style: AppTypography.bodySm.copyWith(
              color: AppColorTokens.of(context).textSubtitle,
            ),
          ),
          Expanded(
            child: Text(
              short,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.bodySm.copyWith(
                color: AppColorTokens.of(context).textSubtitle,
              ),
            ),
          ),
          AppTapArea(
            tooltip: S.of(context).g_key_119,
            customBorder: const CircleBorder(),
            onTap: () async {
              await Clipboard.setData(ClipboardData(text: pub));
              if (!mounted) return;
              ToastUtils.show(S.of(context).copy);
            },
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.space2),
              child: Icon(
                Icons.copy_rounded,
                size: AppSpacing.space8,
                color: AppColorTokens.of(context).brand,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Sign message entry ──────────────────────────────────────────────────────

  Widget _buildSignMessageEntry() {
    // The section is painted with Ink so the pressed state shows on it.
    return Padding(
      padding: _sectionMargin,
      child: InkWell(
        onTap: _onSignMessageTap,
        borderRadius: AppRadius.brMd,
        child: Ink(
          width: MediaQuery.of(context).size.width,
          decoration: _sectionDecoration,
          padding: _sectionPadding,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                S.of(context).g_key_msgsign_title,
                style: AppTypography.headline.copyWith(
                  color: AppColorTokens.of(context).textPrimary,
                ),
              ),
              Icon(
                Icons.chevron_right,
                size: 20.0,
                color: AppColorTokens.of(context).textSubtitle,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _onSignMessageTap() {
    if (widget.walletInfo.watchOnly) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MessageSignPage(
          walletInfo: widget.walletInfo,
          model: widget.model,
          path: getPathWithIndex(coinPath ?? "", pathIndex),
          mnemonic: mnemonic,
          pk: pk,
        ),
      ),
    );
  }

  // ── Export section ──────────────────────────────────────────────────────────

  Widget _buildExport() {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: _sectionDecoration,
      padding: _sectionPadding,
      margin: _sectionMargin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_key_181,
            style: AppTypography.headline.copyWith(
              color: AppColorTokens.of(context).textPrimary,
            ),
          ),
          Divider(height: AppSpacing.space12),
          _buildExportKeystoreRow(),
          Divider(height: AppSpacing.space12),
          if (widget.walletInfo.password != "") _buildExportPrivateKeyRow(),
        ],
      ),
    );
  }

  Widget _buildExportKeystoreRow() {
    // AppTapArea: 44pt minimum and ink drawn above the section fill.
    return AppTapArea(
      onTap: _onExportKeystoreTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (load == Load.loading)
              SizedBox(
                height: 20.0,
                width: 20.0,
                child: CircularProgressIndicator(),
              ),
            Flexible(
              child: Text(
                S.of(context).g_key_ex_keystore,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.body.copyWith(
                  color: AppColorTokens.of(context).textPrimary,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_sharp,
              size: 20.0,
              color: AppColorTokens.of(context).textSubtitle,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onExportKeystoreTap() async {
    try {
      if (widget.walletInfo.watchOnly || load == Load.loading) return;
      if (mounted) {
        setState(() => load = Load.loading);
      }
      if (widget.walletInfo.password == "") {
        await _exportKeystoreWithNewPassword();
      } else {
        await _exportKeystoreWithExistingPassword();
      }
    } finally {
      if (mounted) {
        setState(() => load = Load.finish);
      }
    }
  }

  Future<void> _exportKeystoreWithNewPassword() async {
    final controller = TextEditingController();
    final controller2 = TextEditingController();
    try {
      final flag = await tipsDialog3(
        context,
        _buildNewPasswordDialog(controller, controller2),
        awaitDismissal: true,
      );
      if (!mounted) return;
      if (flag != true) return;

      final password = controller.text.trim();
      final password2 = controller2.text.trim();
      if (password.isEmpty) {
        ToastUtils.show(S.of(context).g_key_21);
        return;
      }
      if (!Regular().isPassword(password)) {
        ToastUtils.show(S.of(context).rest_Choose_password);
        return;
      }
      if (password2.isEmpty) {
        ToastUtils.show(S.of(context).g_key_21);
        return;
      }
      if (password != password2) {
        ToastUtils.show(S.of(context).g_key_25);
        return;
      }
      await jumpExportKeystoreDescPage(password: password);
    } finally {
      controller.dispose();
      controller2.dispose();
    }
  }

  Future<void> _exportKeystoreWithExistingPassword() async {
    final controller = TextEditingController();
    try {
      final flag = await tipsDialog4(
        context,
        S.of(context).g_key_ex_keystore_pwd_title,
        controller: controller,
        awaitDismissal: true,
      );
      if (!mounted) return;
      if (flag != true) return;
      final password = controller.text.trim();
      if (password != widget.walletInfo.password) {
        ToastUtils.show(S.of(context).g_key_146);
        return;
      }
      await jumpExportKeystoreDescPage();
    } finally {
      controller.dispose();
    }
  }

  Widget _buildNewPasswordDialog(
    TextEditingController controller,
    TextEditingController controller2,
  ) {
    final itemBg = AppColorTokens.of(context).bgSurface;
    return Container(
      decoration: BoxDecoration(borderRadius: AppRadius.brMd, color: itemBg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(AppSpacing.space8),
            alignment: Alignment.center,
            width: double.infinity,
            child: Text(
              S.of(context).g_key_21,
              style: AppTypography.headline.copyWith(
                color: AppColorTokens.of(context).textPrimary,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          _buildPasswordField(controller, S.of(context).rest_Choose_password),
          Container(
            margin: EdgeInsets.only(top: 10.0, bottom: AppSpacing.space8),
            child: _buildPasswordField(
              controller2,
              S.of(context).repeatPassword,
            ),
          ),
          Divider(height: 0.5),
          SizedBox(
            height: AppTouch.scaled(80),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildDialogButton(
                  S.of(context).g_key_79,
                  AppColorTokens.of(context).textPrimary,
                  () => Navigator.of(context).pop(false),
                ),
                Container(
                  color: AppColorTokens.of(context).brandSubtle,
                  width: 0.5,
                ),
                _buildDialogButton(
                  S.of(context).g_key_78,
                  AppColorTokens.of(context).brand,
                  () => Navigator.of(context).pop(true),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordField(TextEditingController ctrl, String hint) {
    return Container(
      height: 40.0,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      decoration: BoxDecoration(color: AppColorTokens.of(context).bgSurface),
      child: AppTextField(
        variant: AppTextFieldVariant.password,
        obscure: true,
        passwordToggle: true,
        hint: hint,
        controller: ctrl,
        maxLines: 1,
      ),
    );
  }

  Widget _buildDialogButton(String text, Color color, VoidCallback onTap) {
    // Transparent Material: the dialog card fill would hide the ink.
    return Expanded(
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          child: Container(
            alignment: Alignment.center,
            child: Text(
              text,
              style: AppTypography.headline.copyWith(
                color: color,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExportPrivateKeyRow() {
    return AppTapArea(
      onTap: _onExportPrivateKeyTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                S.of(context).g_key_ex_keystore_19,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.body.copyWith(
                  color: AppColorTokens.of(context).textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onExportPrivateKeyTap() async {
    if (widget.walletInfo.watchOnly) return;
    final controller = TextEditingController();
    try {
      final flag = await tipsDialog4(
        context,
        S.of(context).g_key_ex_pk_pwd_title,
        controller: controller,
        awaitDismissal: true,
      );
      if (!mounted) return;
      if (flag != true) return;
      final entered = controller.text.trim();
      if (entered != widget.walletInfo.password) {
        ToastUtils.show(S.of(context).g_key_146);
        return;
      }
    } finally {
      controller.dispose();
    }
    final pk = await Trustdart().getPrivateKey(
      mnemonic ?? "",
      widget.model.config.coinType,
      coinPath ?? "",
    );
    if (!mounted) return;
    try {
      final pkHex = decodeExportablePrivateKey(pk);
      await Clipboard.setData(ClipboardData(text: pkHex));
      if (!mounted) return;
      ToastUtils.show(S.of(context).copy);
      _scheduleClipboardClear(pkHex);
    } catch (_) {
      if (!mounted) return;
      ToastUtils.show(S.of(context).g_key_210);
    }
  }

  /// Auto-clears an exported secret from the system clipboard after a delay so
  /// the raw private key does not linger for background apps, clipboard
  /// history, or cross-device clipboard sync. Only clears when the clipboard
  /// still holds this exact value, to avoid wiping something the user copied
  /// afterwards. Mirrors the auto-clear used by ExportKeystorePage.
  void _scheduleClipboardClear(String secret) {
    Future.delayed(const Duration(seconds: 60), () async {
      final current = await Clipboard.getData(Clipboard.kTextPlain);
      if (current?.text == secret) {
        await Clipboard.setData(const ClipboardData(text: ''));
      }
    });
  }
}
