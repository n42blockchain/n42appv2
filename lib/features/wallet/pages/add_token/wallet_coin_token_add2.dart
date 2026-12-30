import 'dart:async';
import 'dart:convert';

import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/api/chain_data_api.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/add_token/token_list_widgets.dart';
import 'package:n42_wallet/features/wallet/widgets/transaction_rows_skeleton.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;

import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';

class WalletCoinTokenAdd2 extends ConsumerStatefulWidget {
  final CoinModel coinModel;
  final ChainDataApi? chainDataApi;
  @visibleForTesting
  final void Function(Map<String, dynamic>)? onAddToken;
  @visibleForTesting
  final void Function(Map<String, dynamic>)? onRemoveToken;

  const WalletCoinTokenAdd2(
    this.coinModel, {
    this.chainDataApi,
    this.onAddToken,
    this.onRemoveToken,
    super.key,
  });

  @override
  ConsumerState<WalletCoinTokenAdd2> createState() =>
      _WalletCoinTokenAdd2State();
}

class _WalletCoinTokenAdd2State extends ConsumerState<WalletCoinTokenAdd2> {
  final TextEditingController inputEditingController = TextEditingController();
  List<dynamic> coinlist = [];
  List<dynamic> coinlistSeach = [];
  Load load = Load.finish;
  List<String> symbols = [];
  String addSymbol = '';
  bool removeSymbol = false;

  Timer? _searchDebounce;
  // Whether coinlistSeach (query applied) is on screen.
  bool _filtering = false;
  // Why the list could not be loaded; null when it was.
  String? _loadError;

  @override
  void initState() {
    super.initState();
    getTokenList();
    init();
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    inputEditingController.dispose();
    super.dispose();
  }

  void init() {
    if (widget.coinModel.tokens.isNotEmpty) {
      symbols = widget.coinModel.tokens.keys.toList();
    }
  }

  bool checkSymbol(String symStr) {
    return symbols.any((e) => e.toUpperCase() == symStr.toUpperCase());
  }

  Future<void> addCoin(Map<String, dynamic> coinMap) async {
    if (coinMap['edit'] == true) return;
    setState(() => coinMap['edit'] = true);
    try {
      final baseToken = json.decode(
        json.encode(widget.coinModel.coin),
      ) as Map<String, dynamic>;
      baseToken
        ..['isContract'] = true
        ..['contract'] = coinMap['contract'].toString()
        ..['contract_test'] = ''
        ..['balance'] = '0'
        ..['balance_test'] = '0'
        ..['coinPrice'] = 0.0
        ..['percentage'] = 0.0
        ..['icon'] = coinMap['icon']
        ..['name'] = coinMap['fullname']
        ..['miniName'] = coinMap['coin_name'].toString()
        ..['mKey'] = coinMap['contract'].toString().toUpperCase()
        ..['unit'] = coinMap['coin_name'].toString()
        ..['decimals'] = coinMap['decimals']
        ..['decimals_verified'] = false
        ..['canEdit'] = true;
      addSymbol = '$addSymbol,${coinMap['coin_name']}';
      final onAddToken = widget.onAddToken;
      if (onAddToken == null) {
        ref.read(wapBridgeProvider).addWalletChainToken(baseToken);
      } else {
        onAddToken(baseToken);
      }
      setState(() {
        coinMap['isAdd'] = true;
        coinMap['edit'] = false;
      });
    } catch (e) {
      ToastUtils.show(e.toString());
      setState(() => coinMap['edit'] = false);
    }
  }

  Future<void> removeCoin(Map<String, dynamic> coinMap) async {
    if (coinMap['edit'] == true) return;
    setState(() => coinMap['edit'] = true);
    try {
      final onRemoveToken = widget.onRemoveToken;
      if (onRemoveToken == null) {
        ref.read(wapBridgeProvider).removeWalletChainToken(coinMap);
      } else {
        onRemoveToken(coinMap);
      }
      coinMap['isAdd'] = false;
      removeSymbol = true;
      setState(() => coinMap['edit'] = false);
    } catch (e) {
      ToastUtils.show(e.toString());
      setState(() => coinMap['edit'] = false);
    }
  }

  void _onSearchChanged(String text) {
    _searchDebounce?.cancel();
    if (text.isEmpty) {
      seachCoin();
      return;
    }
    _searchDebounce = Timer(const Duration(milliseconds: 300), seachCoin);
  }

  void seachCoin() {
    _searchDebounce?.cancel();
    final query = inputEditingController.text.trim().toLowerCase();
    setState(() {
      _filtering = query.isNotEmpty;
      if (!_filtering) return;
      coinlistSeach = coinlist.where((m) {
        return m['fullname'].toString().toLowerCase().contains(query) ||
            m['coin_name'].toString().toLowerCase().contains(query);
      }).toList();
    });
  }

  Future<void> getTokenList() async {
    setState(() {
      load = Load.loading;
      _loadError = null;
    });
    try {
      final chainDataApi = widget.chainDataApi ?? ChainDataApi();
      String fullname = widget.coinModel.config.name;
      if (fullname == 'AmazeToken') fullname = 'Amaze Chain';

      final coinsData = await chainDataApi.getTokenListFullname(fullname);
      if (!mounted) return;
      if (coinsData.error) {
        _loadError = coinsData.data?.toString() ?? '';
        return;
      }

      final tokens = <dynamic>[];
      for (final Map<String, dynamic> r in coinsData.data) {
        if (r['contract'] == '') continue;
        r['isAdd'] = checkSymbol(r['contract'].toString().toUpperCase());
        r['edit'] = false;
        if (r['isAdd'] as bool) {
          tokens.insert(0, r);
        } else {
          tokens.add(r);
        }
      }
      coinlist = tokens;
      if (_filtering) seachCoin();
    } catch (e) {
      AppLogger.w('WalletCoinTokenAdd2', 'token list failed: $e');
      _loadError = '';
    } finally {
      if (mounted) {
        setState(() => load = Load.finish);
      }
    }
  }

  void closeKeyboard() {
    FocusScope.of(context).unfocus();
  }

  Future<bool> _pageBack() {
    if (Navigator.canPop(context)) {
      final rValue = removeSymbol || addSymbol.isNotEmpty;
      Navigator.pop(context, rValue);
    } else {
      SystemNavigator.pop();
    }
    return Future.value(false);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _pageBack();
      },
      child: Scaffold(
        appBar: AppBarWidget(text: S.of(context).g_key_9),
        body: SafeArea(
          // Tapping outside a field closes the keyboard; not a button, so no
          // ink splash or button semantics on the whole page.
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: closeKeyboard,
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.space8,
                AppSpacing.space4,
                AppSpacing.space8,
                0,
              ),
              child: Column(
                children: [
                  TokenSearchField(
                    controller: inputEditingController,
                    onChanged: _onSearchChanged,
                    onSubmitted: seachCoin,
                  ),
                  SizedBox(height: AppSpacing.space8),
                  Expanded(child: _buildCoinList()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCoinList() {
    final s = S.of(context);
    if (load == Load.loading && coinlist.isEmpty) {
      return const SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: TransactionRowsSkeleton(rows: 8),
      );
    }
    if (_loadError != null && coinlist.isEmpty) {
      return SingleChildScrollView(
        child: AppEmptyState(
          icon: Icons.cloud_off_outlined,
          title: s.g_key_5,
          message: _loadError!.isEmpty ? s.g_key_error_19 : _loadError,
          action: AppButton(
            label: s.g_key_retry,
            variant: AppButtonVariant.secondary,
            expand: false,
            onPressed: getTokenList,
          ),
        ),
      );
    }

    final items = _filtering ? coinlistSeach : coinlist;
    if (items.isEmpty) {
      return AppEmptyState(
        icon: _filtering ? Icons.search_off_rounded : Icons.toll_outlined,
        title: _filtering ? s.g_market_no_results : s.g_key_132,
      );
    }
    final list = ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: items.length,
      itemBuilder: (_, index) => _buildCoinItem(items[index]),
    );
    if (_filtering) return list;
    return RefreshIndicator(
      onRefresh: () async {
        if (load == Load.finish) await getTokenList();
      },
      child: list,
    );
  }

  Widget _buildCoinItem(Map<String, dynamic> rowValue) {
    final coinName = rowValue['coin_name'].toString();
    final isAdded = rowValue['isAdd'] == true;
    return TokenListRow(
      iconUrl: switch (rowValue['fullname']) {
        'LoveCoin' => rowValue['icon']?.toString() ?? '',
        'N42' => 'assets/img/ast.png',
        _ => 'https://api.n42.world/market/v1/r/coinImage/$coinName.png',
      },
      name: (rowValue['fullname'] ?? coinName).toString(),
      detail: coinName,
      trailing: TokenToggleButton(
        added: isAdded,
        busy: rowValue['edit'] == true,
        onTap: () => isAdded ? removeCoin(rowValue) : addCoin(rowValue),
      ),
    );
  }
}
