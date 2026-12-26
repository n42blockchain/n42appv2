part of 'one_coin_wallet_manage.dart';

mixin _OneCoinWalletManageWidgetsMixin on ConsumerState<OneCoinWalletManage> {
  String? get mnemonic;
  String? get coinPath;
  set coinPath(String? value);
  String? get addrType;
  set addrType(String? value);
  String? get pk;
  int get pathIndex;

  /// Path of the address on the page. One that is picked but not saved doesn't
  /// count.
  String get _savedPath => getPathWithIndex(
    coinPath ?? "",
    widget.walletInfo.coinInfo![widget.model.config.coinType]['pathIndex'] ?? 0,
  );
  List<dynamic> get pathList;
  Load get load;
  set load(Load value);
  String? get publicKey;
  void addPath();
  void removePath(int index);
  void chagePath(int index);
  Future<void> jumpExportKeystoreDescPage({String? password});
  void showChangeAddress();

  bool get _hasMnemonic =>
      !widget.walletInfo.watchOnly && widget.walletInfo.privateKey == null;

  // ── Wallet info section ────────────────────────────────────────────────────

  Widget _buildWalletInfo() {
    final isBtc =
        widget.model.config.blockchainType == BlockchainType.Bitcoin.name;
    final pathCount = isBtc ? (widget.model.config.pathMap?.length ?? 1) : 1;

    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCoinNameRow(),
          SizedBox(height: AppSpacing.space6),
          _buildAddressLabelRow(pathCount),
          EnsAddressDisplay(
            address: widget.model.address ?? "",
            coinType: _coinTypeForEns,
            style: EnsDisplayStyle.compact,
            showAvatar: true,
            showCopy: true,
            fontSize: AppTypography.body.fontSize,
          ),
          _buildPublicKeyRow(),
        ],
      ),
    );
  }

  String get _coinTypeForEns {
    final coinType = widget.model.config.coinType;
    return coinType.isEmpty ? 'ETH' : coinType;
  }

  Widget _buildCoinNameRow() {
    final c = AppColorTokens.of(context);
    final config = widget.model.config;
    return Row(
      children: [
        config.miniName == CoinType.N.name
            ? Image.asset('assets/img/ast.png', width: 40, cacheWidth: 120)
            : ImageNetWork(
                imageUrl: config.icon,
                width: 40,
                height: 40,
                placeholder: 'assets/img/list_default.png',
              ),
        SizedBox(width: AppSpacing.space6),
        Flexible(
          child: Text(
            config.name,
            style: AppTypography.titleLg.copyWith(
              color: c.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Text(
          " (${config.miniName})",
          style: AppTypography.bodySm.copyWith(color: c.textSecondary),
        ),
      ],
    );
  }

  Widget _buildAddressLabelRow(int pathCount) {
    final c = AppColorTokens.of(context);
    return Row(
      children: [
        Expanded(
          child: Text(
            S.of(context).g_key_address,
            style: AppTypography.bodySm.copyWith(color: c.textSecondary),
          ),
        ),
        if (pathCount > 1)
          AppTapArea(
            onTap: showChangeAddress,
            borderRadius: AppRadius.brMd,
            child: Row(
              children: [
                Text(
                  widget.model.addrType,
                  style: AppTypography.bodySm.copyWith(color: c.brandOnTint),
                ),
                Icon(
                  Icons.keyboard_arrow_down_outlined,
                  size: 20,
                  color: c.brandOnTint,
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildPathSection() {
    final c = AppColorTokens.of(context);
    final coinInfo = widget.walletInfo.coinInfo![widget.model.config.coinType];
    final displayPath = coinPath == null
        ? ""
        : getPathWithIndex(coinPath!, coinInfo['pathIndex'] ?? 0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            SizedBox(width: AppSpacing.space8),
            Expanded(
              child: Text.rich(
                TextSpan(
                  text: '${S.of(context).g_key_wallet_k53}  ',
                  children: [
                    WidgetSpan(
                      alignment: PlaceholderAlignment.baseline,
                      baseline: TextBaseline.alphabetic,
                      child: Text(
                        "($displayPath)",
                        style: AppTypography.footnote.copyWith(
                          color: c.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
                style: AppTypography.footnote.copyWith(color: c.textSecondary),
              ),
            ),
            AppTapArea(
              onTap: addPath,
              tooltip: S.of(context).g_a11y_add_path,
              customBorder: const CircleBorder(),
              child: Icon(Icons.add_circle_outline, color: c.brand),
            ),
          ],
        ),
        WalletRowGroup(
          children: [
            for (final (i, value) in pathList.indexed)
              _buildPathItem(
                i,
                value as int,
                getPathWithIndex(
                  widget.model.config.pathForAddrType(widget.model.addrType)!,
                  value,
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildPathItem(int index, int pIndex, String path) {
    final c = AppColorTokens.of(context);
    final isSelected = pIndex == pathIndex;
    return Semantics(
      selected: isSelected,
      child: WalletRow(
        title: path,
        onTap: isSelected ? null : () => chagePath(index),
        trailing: isSelected
            ? Icon(Icons.check, color: c.brand)
            : pIndex != 0
            ? AppTapArea(
                onTap: () => removePath(index),
                tooltip: S.of(context).g_alert_remove,
                customBorder: const CircleBorder(),
                child: Icon(Icons.remove, size: 20, color: c.textSecondary),
              )
            : const SizedBox.shrink(),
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
        spacing: AppSpacing.space4,
        children: [
          Text(
            S.of(context).g_key_pubkey,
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

  Widget _buildSignMessageEntry() => WalletRowGroup(
    children: [
      WalletRow(
        title: S.of(context).g_key_msgsign_title,
        onTap: _onSignMessageTap,
      ),
    ],
  );

  void _onSignMessageTap() {
    if (widget.walletInfo.watchOnly) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MessageSignPage(
          walletInfo: widget.walletInfo,
          model: widget.model,
          path: _savedPath,
          mnemonic: mnemonic,
          pk: pk,
        ),
      ),
    );
  }

  // ── Export section ──────────────────────────────────────────────────────────

  Widget _buildExport() => WalletRowGroup(
    label: S.of(context).g_key_181,
    children: [
      WalletRow(
        title: S.of(context).g_key_ex_keystore,
        trailing: load == Load.loading
            ? const SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : null,
        onTap: _onExportKeystoreTap,
      ),
      if (widget.walletInfo.password != "")
        WalletRow(
          title: S.of(context).g_key_ex_keystore_19,
          trailing: Icon(
            Icons.content_copy_outlined,
            size: 20,
            color: AppColorTokens.of(context).textTertiary,
          ),
          onTap: _onExportPrivateKeyTap,
        ),
    ],
  );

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
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    return Material(
      color: c.bgElevated,
      borderRadius: AppRadius.brLg,
      child: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.space8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              s.g_key_21,
              style: AppTypography.headline.copyWith(color: c.textPrimary),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSpacing.space6),
            WalletFormField(
              controller: controller,
              hint: s.rest_Choose_password,
              secret: true,
            ),
            SizedBox(height: AppSpacing.space4),
            WalletFormField(
              controller: controller2,
              hint: s.repeatPassword,
              secret: true,
            ),
            SizedBox(height: AppSpacing.space8),
            AppButton(
              label: s.g_key_78,
              onPressed: () => Navigator.of(context).pop(true),
            ),
            AppButton(
              label: s.g_key_79,
              variant: AppButtonVariant.text,
              onPressed: () => Navigator.of(context).pop(false),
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
      _savedPath,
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
