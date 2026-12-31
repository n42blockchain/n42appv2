import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/core/security/goplus_security_result.dart';
import 'package:n42_wallet/core/security/goplus_security_service.dart';
import 'package:n42_wallet/core/security/tx_simulation_result.dart';
import 'package:n42_wallet/features/wallet/services/tx_simulation_service.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/features/wallet/models/btc_transaction_recode_model.dart';
import 'package:n42_wallet/features/wallet/models/transation_record_model.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_security_verification.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/widgets/ens_address_display.dart';
import 'package:n42_wallet/features/wallet/widgets/info_row.dart';
import 'package:n42_wallet/features/wallet/widgets/segmented_address.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/contract_security_card.dart';
import 'package:n42_wallet/features/widgets/tx_simulation_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:n42_wallet/generated/l10n.dart';

class WalletBaseSend extends StatefulWidget {
  final TransationRecordModel? transationRecordModel;
  final BtcTransactionRecodeModel? btcTransactionRecodeModel;
  final String mainCoinUnit;
  final bool isNft;
  const WalletBaseSend(
    this.transationRecordModel,
    this.btcTransactionRecodeModel,
    this.mainCoinUnit, {
    this.isNft = false,
    super.key,
  });

  @override
  State<WalletBaseSend> createState() => _WalletBaseSendState();
}

class _WalletBaseSendState extends State<WalletBaseSend> {
  Map<String, dynamic> coinInfo = {};
  String gasPrice = "";
  TxSimulationResult _simResult = TxSimulationResult.simulating();

  GoplusSecurityResult? _goplResult;
  bool _goplLoading = false;

  /// True while the security verification page is open (blocks double taps).
  bool _confirming = false;

  Map<String, dynamic> securityMap = {"email": false, "face": false};
  @override
  void initState() {
    super.initState();
    coinInfo =
        widget.transationRecordModel?.coin ??
        widget.btcTransactionRecodeModel?.coin ??
        {};
    init();
    initSecurity();
    _runSimulation();
    _runGoplusCheck();
  }

  static const Map<BlockchainType, int?> _gasDecimals = {
    BlockchainType.Bitcoin: 8,
    BlockchainType.Ethereum: 18,
    BlockchainType.Solana: 9,
    BlockchainType.Tron: 6,
    BlockchainType.Ripple: 6,
    BlockchainType.Algorand: 6,
    BlockchainType.Tezos: 6,
    BlockchainType.Cosmos: 6,
    BlockchainType.Filecoin: 18,
    BlockchainType.Polkadot: 10,
    BlockchainType.Aptos: 8,
    BlockchainType.Sui: 9,
    BlockchainType.TheOpenNetwork: 9,
    BlockchainType.Stellar: 7,
    BlockchainType.VeChain: 18,
    BlockchainType.IoTeX: 18,
    BlockchainType.Near: 24,
    BlockchainType.Zilliqa: 12,
    BlockchainType.Theta: 18,
    BlockchainType.Cardano: 6,
    BlockchainType.MultiversX: 18,
    BlockchainType.Starknet: 18,
    BlockchainType.EOSIO: null, // EOS uses resource model
    BlockchainType.Waves: 8,
    BlockchainType.Neo: 8,
    BlockchainType.Ontology: 9,
    BlockchainType.NEM: 6,
    BlockchainType.Nano: null, // Nano is feeless
    BlockchainType.Decred: 8,
    BlockchainType.ICON: 18,
    BlockchainType.IOST: 8,
    BlockchainType.Ark: 8,
    BlockchainType.Qtum: 8,
    BlockchainType.Hive: null, // Hive uses resource credits
  };

  void init() {
    final bt = BlockchainType.values.firstWhere(
      (e) => e.name == coinInfo['blockchainType'],
    );
    final int? decimals = bt == BlockchainType.Cosmos
        ? (coinInfo['decimals'] as num?)?.toInt() ?? 6
        : _gasDecimals[bt];
    if (decimals == null) {
      gasPrice = '0';
      return;
    }
    final rawGas = bt == BlockchainType.Bitcoin
        ? widget.btcTransactionRecodeModel!.gasPrice.toString()
        : widget.transationRecordModel!.gasPrice.toString();
    gasPrice = '${toEther(rawGas, decimals)} ${widget.mainCoinUnit}';
  }

  Future<void> initSecurity() async {
    final s = await SPUtil().getSecurity();
    if (s == null) return;
    final userSecurityMap = s[AppGlobals.userInfo?.uuid ?? ""];
    if (!mounted) return;
    if (userSecurityMap != null) {
      setState(() => securityMap = userSecurityMap);
    }
  }

  Future<void> _runSimulation() async {
    final bt = coinInfo['blockchainType'] as String? ?? '';
    final m = widget.transationRecordModel;
    // Only EVM chains with a valid model support eth_call simulation
    if (bt != 'Ethereum' || m == null) {
      if (mounted) {
        setState(() => _simResult = TxSimulationResult.unavailable());
      }
      return;
    }

    final coinType = coinInfo['coinType'] as String? ?? '';
    final isTest = m.isTest == 1;
    final data = _buildCalldata(m);
    // Native transfer: forward value (m.price is already BigInt).
    // Token transfer: value stays null — amount is encoded in calldata.
    final BigInt? value = (m.contract.isEmpty && m.price > BigInt.zero)
        ? m.price
        : null;

    final result = await TxSimulationService.simulate(
      coinType: coinType,
      from: m.from1,
      to: m.to1,
      data: data,
      value: value,
      isTest: isTest,
    );
    if (mounted) setState(() => _simResult = result);
  }

  Future<void> _runGoplusCheck() async {
    final bt = coinInfo['blockchainType'] as String? ?? '';
    if (bt != 'Ethereum') return;

    final m = widget.transationRecordModel;
    if (m == null || m.contract.isEmpty) return;

    final coinType = coinInfo['coinType'] as String? ?? '';
    if (!GoplusSecurityService.supportsChain(coinType)) return;

    if (mounted) setState(() => _goplLoading = true);

    final result = await GoplusSecurityService.checkToken(coinType, m.contract);
    if (mounted) {
      setState(() {
        _goplResult = result;
        _goplLoading = false;
      });
    }
  }

  String _buildCalldata(TransationRecordModel m) {
    if (m.contract.isEmpty || widget.isNft) return '0x';

    final raw = m.to1.toLowerCase();
    final toAddress = (raw.startsWith('0x') ? raw.substring(2) : raw).padLeft(
      64,
      '0',
    );
    final paddedAmount = m.price.toRadixString(16).padLeft(64, '0');
    return '0xa9059cbb$toAddress$paddedAmount';
  }

  void closeKeyboard() => FocusScope.of(context).unfocus();

  Future<bool> _pageBack() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context, false);
    } else {
      SystemNavigator.pop();
    }
    return Future.value(false);
  }

  @override
  Widget build(BuildContext context) {
    final String from;
    final String to;
    final String price;
    final unit = coinInfo['unit'] ?? '';

    if (widget.transationRecordModel case final m?) {
      from = m.from1;
      to = m.to1;
      price = widget.isNft
          ? '${int.parse(m.priceDouble().toString())}'
          : '${toEther(m.price.toString(), m.coin['decimals'])} $unit';
    } else if (widget.btcTransactionRecodeModel case final btc?) {
      from = btc.address;
      to = btc.to1;
      price = '${toEther(btc.price.toString(), btc.coin['decimals'])} $unit';
    } else {
      from = '';
      to = '';
      price = '';
    }
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _pageBack();
      },
      child: Scaffold(
        appBar: AppBarWidget(text: S.of(context).s_key_3),
        body: SafeArea(
          child: GestureDetector(
            onTap: closeKeyboard,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.space8,
                      AppSpacing.space8,
                      AppSpacing.space8,
                      AppSpacing.space12,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildAmount(price),
                        SizedBox(height: AppSpacing.space12),
                        AppCard(
                          padding: EdgeInsets.symmetric(
                            vertical: AppSpacing.space4,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _buildAddress(
                                S.of(context).g_wallet_receiver_address,
                                to,
                                recipient: true,
                              ),
                              // Exchanges credit deposits by tag/memo; the
                              // user must be able to check it before signing.
                              if (_destinationTag != null)
                                InfoRow(
                                  label: S.of(context).g_ui_destination_tag,
                                  value: '$_destinationTag',
                                ),
                              if (_memo.isNotEmpty)
                                InfoRow(
                                  label: S.of(context).g_ui_memo,
                                  value: _memo,
                                ),
                              Divider(
                                height: AppSpacing.space8,
                                thickness: 0.5,
                                indent: AppSpacing.space8,
                                endIndent: AppSpacing.space8,
                                color: AppColorTokens.of(context).border,
                              ),
                              _buildAddress(
                                S.of(context).g_wallet_sender_address,
                                from,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: AppSpacing.space6),
                        AppCard(
                          padding: EdgeInsets.symmetric(
                            vertical: AppSpacing.space2,
                          ),
                          child: InfoRow(
                            label: S.of(context).g_key_t_16,
                            value: gasPrice,
                          ),
                        ),
                        SizedBox(height: AppSpacing.space6),
                        TxSimulationCard(result: _simResult),
                        if (_goplLoading) ...[
                          SizedBox(height: AppSpacing.space4),
                          const ContractSecurityCard.loading(),
                        ] else if (_goplResult != null) ...[
                          SizedBox(height: AppSpacing.space4),
                          ContractSecurityCard.result(result: _goplResult!),
                        ],
                      ],
                    ),
                  ),
                ),
                Padding(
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
                          label: S.of(context).g_key_79,
                          variant: AppButtonVariant.secondary,
                          onPressed: () => Navigator.pop(context, false),
                        ),
                      ),
                      SizedBox(width: AppSpacing.space6),
                      Expanded(
                        child: AppButton(
                          label: S.of(context).g_key_t_31,
                          loading: _confirming,
                          onPressed: () async {
                            if (_confirming) return;
                            setState(() => _confirming = true);
                            final r = await Navigator.push<bool>(
                              context,
                              MaterialPageRoute(
                                builder: (_) => WalletSecurityVerification(),
                              ),
                            );
                            if (!context.mounted) return;
                            setState(() => _confirming = false);
                            if (r == true) Navigator.pop(context, true);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAmount(String price) {
    final c = AppColorTokens.of(context);
    return Column(
      children: [
        Text(
          S.of(context).g_key_44,
          style: AppTypography.subheadline.copyWith(color: c.textSecondary),
        ),
        SizedBox(height: AppSpacing.space2),
        Text(
          price,
          textAlign: TextAlign.center,
          style: AppTypography.displayXl.copyWith(color: c.textPrimary),
        ),
      ],
    );
  }

  /// The recipient also shows its full address: a preview of both ends is not
  /// enough to spot a look-alike before signing.
  Widget _buildAddress(String title, String address, {bool recipient = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTypography.footnote.copyWith(
              color: AppColorTokens.of(context).textSecondary,
            ),
          ),
          SizedBox(height: AppSpacing.space2),
          EnsAddressDisplay(
            address: address,
            coinType: coinInfo['coinType'] ?? 'ETH',
            style: EnsDisplayStyle.full,
            showAvatar: true,
            showCopy: true,
            fontSize: AppTypography.body.fontSize,
          ),
          if (recipient && address.length > 18) ...[
            SizedBox(height: AppSpacing.space2),
            SegmentedAddress(address),
          ],
        ],
      ),
    );
  }

  int? get _destinationTag {
    final other = widget.transationRecordModel?.other;
    return other is RippleTrModel ? other.destinationTag : null;
  }

  String get _memo => widget.transationRecordModel?.message?.trim() ?? '';
}
