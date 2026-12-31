part of 'aa_send_page.dart';

/// State fields and business logic mixin for [_AASendPageState].
mixin _AASendLogicMixin on State<AASendPage> {
  final TextEditingController toController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final FocusNode toFocusNode = FocusNode();
  final FocusNode amountFocusNode = FocusNode();

  final String selectedToken = 'ETH';
  PaymasterOption selectedPaymaster = PaymasterOption.none;
  bool isEstimating = false;
  bool isSending = false;
  bool _sendFlowActive = false;

  BigInt? estimatedGas;
  BigInt? maxFeePerGas;

  /// 智能账户地址上的真实原生币余额（wei）。null = 尚未查到 / 查询失败。
  /// 此前此页硬编码显示「1.5 ETH」——无资金账户也显示假余额，属误导，
  /// 现改为查智能账户地址的真实链上余额。
  BigInt? nativeBalance;

  Timer? _estimateDebounce;
  int _estimateRequest = 0;

  void disposeLogic() {
    _estimateDebounce?.cancel();
    toController.dispose();
    amountController.dispose();
    toFocusNode.dispose();
    amountFocusNode.dispose();
  }

  /// 查询智能账户地址在当前链上的原生币余额。复用钱包自身的余额链路
  /// （`ChainDataApi.getBalance`，chainSymbol 是真实 coinType，无需额外 RPC）。
  Future<void> loadBalance() async {
    try {
      final mm = await ChainDataApi().getBalance(
        BlockchainType.Ethereum.name,
        _chainSymbol(),
        widget.account.address,
        contract: '',
        // 测试网 AA 账户须查测试网 RPC——此前恒查主网,测试网账户会静默
        // 拿到主网同地址余额(复审 P2-4)。
        isTest: _isTestnetChain(),
      );
      if (!mounted) return;
      if (mm != null && !mm.error && mm.data is BigInt) {
        setState(() => nativeBalance = mm.data as BigInt);
      } else {
        // 查询失败保持 null → UI 显示 '—' 而非误报 '0'(复审 P2-5)。
        setState(() => nativeBalance = null);
      }
    } catch (_) {
      if (mounted) setState(() => nativeBalance = null);
    }
  }

  /// 该 AA 账户是否在测试网(chainId 命中 testnetConfigs)。
  bool _isTestnetChain() => AAConfig.testnetConfigs.values.any(
    (c) => c.chainId == widget.account.chainId,
  );

  /// 任意 wei 值的人类可读字符串（同 [formatNativeBalance] 规则）。
  String formatWei(BigInt wei) {
    final divisor = BigInt.from(10).pow(18);
    final intPart = wei ~/ divisor;
    final frac = wei.remainder(divisor).toString().padLeft(18, '0');
    final frac6 = frac.substring(0, 6).replaceAll(RegExp(r'0+$'), '');
    return frac6.isEmpty ? '$intPart' : '$intPart.$frac6';
  }

  /// 余额的人类可读字符串（最多 6 位小数，去尾零）。未查到显示 '—'。
  String formatNativeBalance() {
    final balance = nativeBalance;
    return balance == null ? '—' : formatWei(balance);
  }

  String _chainSymbol() {
    for (final e in AAConfig.chainIds.entries) {
      if (e.value == widget.account.chainId) return e.key;
    }
    // 测试网原生币均为 ETH(Sepolia/Base Sepolia/Arb Sepolia);主网未命中
    // 也兜底 ETH(与既有行为一致)。
    return 'ETH';
  }

  static final _addrRegex = RegExp(r'^0x[0-9a-fA-F]{40}$');

  /// 金额字符串 → 最小单位 BigInt(纯字符串拆分,不经 double)。
  /// 此前用 `double*1e18` 承接 >15 有效位输入会低位漂移(第三轮 P2)。
  BigInt _amountToWei(String text, int decimals) {
    final t = text.trim();
    if (t.isEmpty) return BigInt.zero;
    final parts = t.split('.');
    final whole =
        BigInt.tryParse(parts[0].isEmpty ? '0' : parts[0]) ?? BigInt.zero;
    var frac = parts.length > 1 ? parts[1] : '';
    if (frac.length > decimals) frac = frac.substring(0, decimals);
    frac = frac.padRight(decimals, '0');
    final fracBig = BigInt.tryParse(frac.isEmpty ? '0' : frac) ?? BigInt.zero;
    return whole * BigInt.from(10).pow(decimals) + fracBig;
  }

  Uint8List _buildCallData() {
    final toAddress = toController.text.trim();
    final amountWei = _amountToWei(amountController.text, 18);
    return CalldataBuilder.buildExecute(
      target: toAddress.isEmpty
          ? '0x0000000000000000000000000000000000000000'
          : toAddress,
      value: amountWei,
      data: Uint8List(0),
    );
  }

  bool get _hasInput =>
      toController.text.isNotEmpty && amountController.text.isNotEmpty;

  /// Waits for a pause in typing, and blocks sending until the estimate that
  /// belongs to the current input has arrived.
  void onInputChanged() {
    _estimateRequest++;
    _estimateDebounce?.cancel();
    setState(() => isEstimating = _hasInput);
    if (!_hasInput) return;
    _estimateDebounce = Timer(const Duration(milliseconds: 400), estimateGas);
  }

  Future<void> pickFromAddressBook() async {
    final address = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => AddressBookList(coinName: _chainSymbol()),
      ),
    );
    if (!mounted || address == null) return;
    toController.text = address;
    onInputChanged();
  }

  Future<void> estimateGas() async {
    _estimateDebounce?.cancel();
    final request = ++_estimateRequest;
    if (!_hasInput) return;

    setState(() => isEstimating = true);

    const defaultMaxFeePerGas = 22 * 1000000000;
    try {
      final chainSymbol = _chainSymbol();
      final bundler = BundlerClient.forChain(chainSymbol);

      final estimationOp = UserOpBuilder()
          .setSender(widget.account.address)
          .setNonce(BigInt.zero)
          .setCallData(_buildCallData())
          .buildForEstimation();

      final estimator = AAGasEstimator(bundler);
      final result = await estimator.estimate(estimationOp);

      if (!mounted || request != _estimateRequest) return;
      setState(() {
        estimatedGas = result.totalGas;
        maxFeePerGas = BigInt.from(defaultMaxFeePerGas);
      });
    } catch (e) {
      if (!mounted || request != _estimateRequest) return;
      setState(() {
        estimatedGas = BigInt.from(150000);
        maxFeePerGas = BigInt.from(defaultMaxFeePerGas);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).g_key_aa_gas_estimate_failed)),
      );
    } finally {
      if (mounted && request == _estimateRequest) {
        setState(() => isEstimating = false);
      }
    }
  }

  Future<void> selectPaymaster() async {
    final result = await Navigator.push<PaymasterOption>(
      context,
      MaterialPageRoute(
        builder: (_) => PaymasterSelectPage(
          currentOption: selectedPaymaster,
          chainId: widget.account.chainId,
        ),
      ),
    );
    if (!mounted || result == null) return;
    setState(() => selectedPaymaster = result);
    estimateGas();
  }

  Future<void> showTransactionPreview() async {
    if (_sendFlowActive) return;
    final toAddress = toController.text.trim();
    if (!_addrRegex.hasMatch(toAddress)) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(S.of(context).g_key_t_50)));
      return;
    }
    final amountText = amountController.text.trim();
    final amount = double.tryParse(amountText);
    if (amount == null || !amount.isFinite || amount <= 0) {
      return;
    }
    _sendFlowActive = true;
    try {
      final confirmed = await showAppSheet<bool>(
        context,
        builder: (context) => AATransactionPreview(
          data: AATransactionPreviewData(
            fromAddress: widget.account.address,
            toAddress: toAddress,
            amount: amountText,
            tokenSymbol: selectedToken,
            estimatedGas: estimatedGas,
            maxFeePerGas: maxFeePerGas,
            isGasSponsored: selectedPaymaster.type == PaymasterType.sponsored,
          ),
          onConfirm: () => Navigator.pop(context, true),
          onCancel: () => Navigator.pop(context, false),
        ),
      );
      if (mounted && confirmed == true) {
        await _sendTransaction(toAddress: toAddress, amount: amount);
      }
    } finally {
      _sendFlowActive = false;
    }
  }

  Future<void> _sendTransaction({
    required String toAddress,
    required double amount,
  }) async {
    // Paymaster 代付当前没有真实的 pm_getPaymasterData 集成（见
    // paymaster_select_page 的探测逻辑）——选了代付却静默按自付 gas 发送
    // 会让用户被扣费。在此如实拦截，而不是假装代付生效。
    if (selectedPaymaster.type != PaymasterType.none) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(S.of(context).g_key_aa_paymaster_unavailable)),
      );
      setState(() => selectedPaymaster = PaymasterOption.none);
      return;
    }

    // 签名并广播 UserOperation 前必须过身份验证，与普通转账
    // （wallet_base_send 的 WalletSecurityVerification 门禁）对齐。此前 AA
    // 转账只弹预览即签名发送，绕过了钱包密码/生物识别。
    final verified = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const WalletSecurityVerification()),
    );
    if (!mounted || verified != true) return;

    setState(() => isSending = true);

    // 与批量交易页同一真实通道：AATransferHandler 构建 UserOperation →
    // bundler 估 gas → 签名 → eth_sendUserOperation → 等待回执。
    final handler = AATransferHandler(_chainSymbol());
    final result = await handler.transfer(
      AATransferParams(
        chainSymbol: _chainSymbol(),
        fromAddress: widget.walletAddress,
        toAddress: toAddress,
        value: amount,
        smartAccount: widget.account,
      ),
    );

    if (!mounted) return;
    setState(() => isSending = false);

    if (!result.error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(S.of(context).g_key_140),
          backgroundColor: AppColorTokens.of(context).success,
        ),
      );
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.data?.toString() ?? S.of(context).g_key_aa_send_failed,
          ),
          backgroundColor: AppColorTokens.of(context).danger,
        ),
      );
    }
  }

  String formatGasCost() {
    if (estimatedGas == null || maxFeePerGas == null) return '-';
    final cost = estimatedGas! * maxFeePerGas!;
    final ethValue = cost / BigInt.from(10).pow(18);
    return '${ethValue.toStringAsFixed(6)} ETH';
  }
}
