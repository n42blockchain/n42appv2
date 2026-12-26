part of 'create_finish.dart';

mixin _CreateFinishContentMixin on ConsumerState<CreateFinish> {
  // 以下字段由 _CreateFinishState 声明，mixin 通过 abstract getter 访问
  Load get load;
  bool get exportKeystore;
  set exportKeystore(bool value);
  String get pageName;

  bool get _isImport =>
      widget.createMetod == "Import" || widget.createMetod == "PrivateKey";

  void _leave() => Navigator.popUntil(context, ModalRoute.withName(pageName));

  Widget _page({
    required List<Widget> children,
    List<Widget> actions = const [],
    bool showSteps = false,
  }) {
    final steps = _isImport ? 2 : 4;
    return Scaffold(
      appBar: showSteps
          ? walletStepAppBar(
              context,
              step: steps,
              total: steps,
              leading: const SizedBox.shrink(),
            )
          : AppBar(
              backgroundColor: AppColorTokens.of(context).bgBase,
              automaticallyImplyLeading: false,
            ),
      body: SafeArea(
        child: ResponsiveContainer(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(AppSpacing.space8),
                    child: Column(children: children),
                  ),
                ),
              ),
              if (actions.isNotEmpty) WalletFlowActions(children: actions),
            ],
          ),
        ),
      ),
    );
  }

  Widget _title(String text) => Padding(
    padding: EdgeInsets.only(
      top: AppSpacing.space12,
      bottom: AppSpacing.space4,
    ),
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: AppTypography.displayLg.copyWith(
        color: AppColorTokens.of(context).textPrimary,
        fontWeight: FontWeight.w700,
      ),
    ),
  );

  Widget _body(String text) => Text(
    text,
    textAlign: TextAlign.center,
    style: AppTypography.body.copyWith(
      color: AppColorTokens.of(context).textSecondary,
    ),
  );

  Widget _buildContent() {
    final s = S.of(context);
    if (load == Load.loading) {
      return _page(
        showSteps: true,
        children: [
          const SizedBox.square(
            dimension: 48,
            child: CircularProgressIndicator(),
          ),
          _title(_isImport ? s.g_key_wallet_c13 : s.g_key_wallet_c14),
        ],
      );
    }
    if (load == Load.error) {
      return _page(
        showSteps: true,
        actions: [AppButton(label: s.g_key_79, onPressed: _leave)],
        children: [
          WalletFlowSymbol(
            Icons.error_outline_rounded,
            color: AppColorTokens.of(context).danger,
          ),
          _title(s.g_key_3),
        ],
      );
    }
    return _page(
      actions: [
        AppButton(label: s.g_key_wallet_c17, onPressed: _leave),
        if (widget.createMetod == "Create")
          AppButton(
            label: s.g_key_wallet_c24,
            variant: AppButtonVariant.text,
            onPressed: () => setState(() => exportKeystore = true),
          ),
      ],
      children: [
        WalletFlowSymbol(
          Icons.check_rounded,
          color: AppColorTokens.of(context).success,
        ),
        _title(_isImport ? s.g_key_wallet_c15 : s.g_key_wallet_c22),
        _body(_isImport ? s.g_key_wallet_c16 : s.g_key_wallet_c23),
      ],
    );
  }

  Widget _buildExportKeystoreGuide() {
    final s = S.of(context);
    return _page(
      actions: [
        AppButton(
          label: s.g_key_wallet_c30,
          onPressed: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => WalletList()),
            );
            if (!mounted) return;
            _leave();
          },
        ),
        AppButton(
          label: s.g_key_wallet_c31,
          variant: AppButtonVariant.text,
          onPressed: _leave,
        ),
      ],
      children: [
        const WalletFlowSymbol(Icons.lock_outline_rounded),
        _title(s.g_key_wallet_c25),
        _body(s.g_key_wallet_c26),
        SizedBox(height: AppSpacing.space12),
        WalletRowGroup(
          children: [
            WalletRow(title: s.g_key_wallet_c27),
            WalletRow(title: s.g_key_wallet_c28),
            WalletRow(title: s.g_key_wallet_c29),
          ],
        ),
      ],
    );
  }
}
