import 'package:n42_wallet/shared/utils/in_app_browser.dart';
import 'package:n42_wallet/features/wallet/utils/browser/browser_txhash.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/sqlite/app_database.dart';
import 'package:n42_wallet/features/wallet/data/transaction_record_dao.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/api/transaction_api.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/models/transation_record_model.dart';
import 'package:n42_wallet/shared/domain/entities/message_model.dart';
import 'package:n42_wallet/features/wallet/pages/transactions/transaction_detail_widgets.dart';
import 'package:n42_wallet/features/wallet/pages/transactions/transaction_record_helpers.dart';
import 'package:n42_wallet/features/wallet/pages/transactions/visible_polling.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';

class TransactionDetailTrx extends StatefulWidget {
  final String txHash;
  final CoinModel coinModel;

  @visibleForTesting
  final Future<MessageModel> Function(String, {bool isTest})?
  transactionLookupForTesting;

  @visibleForTesting
  final Future<List<TransationRecordModel>> Function(String, String)?
  recordLoaderForTesting;

  const TransactionDetailTrx(
    this.coinModel,
    this.txHash, {
    super.key,
    this.transactionLookupForTesting,
    this.recordLoaderForTesting,
  });

  @override
  State<TransactionDetailTrx> createState() => _TransactionDetailTrxState();
}

bool shouldContinueTrxDetailPolling({
  required bool requestError,
  required Map<String, dynamic>? latestTransactionInfo,
  required Map<String, dynamic>? previousTransactionInfo,
}) {
  if (requestError || latestTransactionInfo == null) {
    return previousTransactionInfo != null;
  }
  return latestTransactionInfo['confirmed'] != true;
}

class _TransactionDetailTrxState extends State<TransactionDetailTrx>
    with VisiblePolling {
  late final TransactionApi transactionApi = TransactionApi();
  late final AppDatabase db = AppDatabase();

  final searchEditingController = TextEditingController();
  Load load = Load.finish;
  String errorMessage = "";
  TransationRecordModel trm = TransationRecordModel();
  late String _txHash;
  int _requestGeneration = 0;
  late String _explorerUrl;

  @override
  void initState() {
    super.initState();
    _txHash = widget.txHash;
    searchEditingController.text = _txHash;
    _explorerUrl = getBrowserTxHash(
      widget.coinModel.config.coinType,
      _txHash,
      isTest: widget.coinModel.isTest,
    );
    init();
  }

  @override
  void dispose() {
    searchEditingController.dispose();
    super.dispose();
  }

  Map<String, dynamic>? transactionInfo;
  String resultStr = "Pending";
  String value = '';
  String gasPrice = '';
  bool owner = true;

  Future<void> init() async {
    final generation = ++_requestGeneration;
    cancelPoll();
    transactionInfo = null;
    resultStr = "Pending";
    errorMessage = "";
    _txHash = searchEditingController.text.trim();
    _explorerUrl = _txHash.isEmpty
        ? ''
        : getBrowserTxHash(
            widget.coinModel.config.coinType,
            _txHash,
            isTest: widget.coinModel.isTest,
          );
    if (_txHash.isEmpty) {
      owner = false;
      if (mounted) setState(() => load = Load.finish);
      return;
    }
    if (mounted) setState(() => load = Load.loading);

    final recordLoader = widget.recordLoaderForTesting;
    final trModelList = recordLoader == null
        ? await db.selectTransationRecordTxHash(
            _txHash,
            widget.coinModel.address,
          )
        : await recordLoader(_txHash, widget.coinModel.address.toString());
    if (!mounted || generation != _requestGeneration) return;
    if (trModelList.isNotEmpty) {
      trm = trModelList[0];
    } else {
      trm = buildFallbackTransactionRecord(widget.coinModel);
    }

    final ok = await getTransactionByHash();
    if (!mounted || generation != _requestGeneration) return;
    setState(() => load = ok ? Load.finish : Load.error);
  }

  Future<bool> getTransactionByHash() async {
    final generation = _requestGeneration;
    final previousTransactionInfo = transactionInfo;
    final lookup = widget.transactionLookupForTesting;
    final rData = lookup == null
        ? await transactionApi.trxTransactionInfoHash(
            _txHash,
            isTest: widget.coinModel.isTest,
          )
        : await lookup(_txHash, isTest: widget.coinModel.isTest);
    // The page was closed or another hash was searched meanwhile.
    if (!mounted || generation != _requestGeneration) return false;
    if (rData.error) {
      errorMessage = rData.data.toString();
      if (shouldContinueTrxDetailPolling(
        requestError: true,
        latestTransactionInfo: null,
        previousTransactionInfo: previousTransactionInfo,
      )) {
        _startPolling();
        return true;
      }
      owner = false;
      return false;
    }
    if (rData.data == null) {
      errorMessage = "Not found";
      if (shouldContinueTrxDetailPolling(
        requestError: false,
        latestTransactionInfo: null,
        previousTransactionInfo: previousTransactionInfo,
      )) {
        _startPolling();
        return true;
      }
      owner = false;
      return false;
    }

    transactionInfo = rData.data;
    errorMessage = "";
    populateTrxTransactionRecordFromInfo(
      record: trm,
      transactionInfo: transactionInfo!,
    );
    trm.gas = transactionInfo?['cost']?['net_fee_cost'] ?? 0;
    trm.gasPriceValue = BigInt.from(transactionInfo?['cost']?['fee'] ?? 0);

    final confirmed = transactionInfo?['confirmed'] == true;
    // A confirmed transaction can still have reverted or run out of energy.
    final contractResult = transactionInfo?['contractRet']?.toString() ?? '';
    final reverted = contractResult.isNotEmpty && contractResult != 'SUCCESS';
    resultStr = !confirmed
        ? "Pending"
        : reverted
        ? "Failed"
        : "Success";
    if (confirmed && reverted) errorMessage = contractResult;
    if (shouldContinueTrxDetailPolling(
      requestError: false,
      latestTransactionInfo: transactionInfo,
      previousTransactionInfo: previousTransactionInfo,
    )) {
      _startPolling();
    }

    final unit = widget.coinModel.config.unit;
    final decimals = widget.coinModel.config.decimals;
    value = '${toEther(trm.price.toString(), decimals)} $unit';
    // The network fee is always paid in TRX (6 decimals), also for tokens.
    gasPrice = transactionInfo?['cost']?['fee'] == null
        ? '—'
        : '${toEther(trm.gasPriceValue.toString(), 6)} TRX';
    owner =
        trm.from1.toLowerCase() ==
        (transactionInfo?['ownerAddress'] ?? transactionInfo?['from'] ?? "")
            .toString()
            .toLowerCase();
    return true;
  }

  void _startPolling() {
    schedulePoll(const Duration(seconds: 3), () async {
      final generation = _requestGeneration;
      await getTransactionByHash();
      if (mounted && generation == _requestGeneration) setState(() {});
    });
  }

  void closeKeyboard() {
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        text: S.of(context).s_key_3,
        actions: _explorerUrl.isNotEmpty
            ? [
                IconButton(
                  icon: const Icon(Icons.open_in_browser_outlined),
                  tooltip: S.of(context).g_key_196,
                  onPressed: () => InAppBrowser.open(context, _explorerUrl),
                ),
              ]
            : null,
      ),
      body: bodyWidget(),
    );
  }

  Widget bodyWidget() {
    return SafeArea(
      child: Column(
        children: [
          TxHashSearchField(
            controller: searchEditingController,
            onSearch: _searchAndReload,
          ),
          Expanded(
            child: load == Load.error
                ? TxLookupError(
                    reason: txDisplayText(S.of(context), errorMessage),
                    onRetry: init,
                  )
                : txDataWidget(),
          ),
        ],
      ),
    );
  }

  Widget txDataWidget() {
    final s = S.of(context);
    if (load == Load.loading) return const TxDetailSkeleton();
    if (transactionInfo == null) {
      return AppEmptyState(icon: Icons.search_rounded, title: s.g_key_132);
    }
    final info = transactionInfo!;
    final coinType = widget.coinModel.config.coinType;
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      child: Column(
        children: [
          TxSummary(
            amount: value,
            status: txDisplayText(s, resultStr),
            outcome: switch (resultStr) {
              'Success' => TxOutcome.success,
              'Failed' => TxOutcome.failed,
              _ => TxOutcome.pending,
            },
            hint: txDisplayText(s, errorMessage),
          ),
          TxFactCard(
            rows: [
              txAddressFact(
                context,
                s.g_key_75,
                info['ownerAddress']?.toString(),
                coinType: coinType,
              ),
              txAddressFact(context, s.g_key_38, trm.to1, coinType: coinType),
            ],
          ),
          TxFactCard(
            rows: [
              txFact(context, s.g_key_t_15, gasPrice),
              txFact(context, s.g_key_wallet_k54, info['block']?.toString()),
              txCopyFact(context, s.g_key_wallet_k37, info['hash']?.toString()),
            ],
          ),
          SizedBox(height: AppSpacing.space12),
        ],
      ),
    );
  }

  void _searchAndReload() {
    closeKeyboard();
    init();
  }
}
