import 'dart:async';
import 'dart:convert';

import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/component/pages/scan_page.dart';
import 'package:n42_wallet/features/utils/regular.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/eth_api.dart';
import 'package:n42_wallet/features/wallet/api/chain_api/ton_api.dart';
import 'package:n42_wallet/features/wallet/models/aggregated_token.dart';
import 'package:n42_wallet/features/wallet/utils/chain/ton_address.dart';
import 'package:n42_wallet/features/wallet/api/chain_data_api.dart';
import 'package:n42_wallet/core/wallet_sdk/trustdart.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/pages/add_token/token_list_widgets.dart';
import 'package:n42_wallet/features/wallet/widgets/transaction_rows_skeleton.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/sheet_bottom.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;

import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';

part 'wallet_coin_add_all_data.dart';
part 'wallet_coin_add_all_logic.dart';
part 'wallet_coin_add_all_search_ui.dart';
part 'wallet_coin_add_all_import_ui.dart';
part 'wallet_coin_add_all_import_form_ui.dart';
part 'wallet_coin_add_all_network_dialog.dart';

class WalletCoinAddAll extends ConsumerStatefulWidget {
  final String? coinType;
  final String seachStr;
  final ChainDataApi? chainDataApi;
  const WalletCoinAddAll(
    this.seachStr, {
    this.coinType,
    this.chainDataApi,
    super.key,
  });

  @override
  ConsumerState<WalletCoinAddAll> createState() => _WalletCoinAddAllState();
}

class _WalletCoinAddAllState extends ConsumerState<WalletCoinAddAll> {
  late final Regular regular = Regular();
  TextEditingController inputEditingController = TextEditingController();
  TextEditingController tokenEditingController = TextEditingController();
  TextEditingController symbolEditingController = TextEditingController();
  TextEditingController decimalEditingController = TextEditingController();
  FocusNode tokenFocusNode = FocusNode();
  FocusNode symbolFocusNode = FocusNode();
  FocusNode decimalFocusNode = FocusNode();
  int importType = 0;
  bool showImportWidget = false;
  List<dynamic> coinlist = [];
  // Rows of coinlist that are listed; the rest only serve lookups.
  List<dynamic> _visibleCoins = [];
  List<dynamic> coinlistSeach = [];
  List<dynamic> coinlistToken = [];
  Load load = Load.finish;
  Timer? _searchDebounce;
  // Whether coinlistSeach (query or network filter applied) is on screen.
  bool _filtering = false;

  String addSymbol = "";
  bool isEdit = false;
  late Map<String, dynamic> chainsToken;
  Map<String, dynamic>? chains;
  Map<String, dynamic> netChains = {};
  int networkIndex = -1;
  String networkName = "";
  int networkIndexToken = 0;
  String networkNameToken = "";

  static const _popularSymbolSet = {
    'USDT',
    'USDC',
    'DAI',
    'WBTC',
    'WETH',
    'UNI',
    'LINK',
    'AAVE',
    'SHIB',
    'PEPE',
    'ARB',
    'OP',
    'MATIC',
  };
  List<dynamic> _popularTokens = [];

  String _contractState = '';
  String _contractHint = '';
  Timer? _contractDebounce;
  // Incremented on every edit so an in-flight lookup can be discarded.
  int _contractLookupSeq = 0;

  String tokenErrorMessage = "";
  String symbolErrorMessage = "";
  String decimalErrorMessage = "";
  // Catalog load failure, already localized for display. Null means healthy.
  String? _catalogError;

  @override
  void initState() {
    super.initState();
    inputEditingController.text = widget.seachStr;
    init();
    getChainList();
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _contractDebounce?.cancel();
    inputEditingController.dispose();
    tokenEditingController.dispose();
    symbolEditingController.dispose();
    decimalEditingController.dispose();
    tokenFocusNode.dispose();
    symbolFocusNode.dispose();
    decimalFocusNode.dispose();
    super.dispose();
  }

  void updateView([VoidCallback? action]) {
    if (!mounted) return;
    setState(action ?? () {});
  }

  /// walletMap throws while the wallet list is being rebuilt; callers here
  /// only need a snapshot, so an empty map is a safe fallback.
  Map<String, dynamic> _readWalletMap() {
    try {
      return ref.read(wapBridgeProvider).walletMap;
    } catch (_) {
      return <String, dynamic>{};
    }
  }

  String get _currentNetworkLabel {
    if (importType == 1) return networkNameToken;
    return networkName.isEmpty ? S.of(context).g_token_m_key_4 : networkName;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        _pageBack();
      },
      child: Scaffold(
        appBar: AppBarWidget(
          // The whole title block opens the network picker: the network line
          // alone was too short to tap.
          titleWidget: InkWell(
            onTap: showChangeNetwork,
            borderRadius: AppRadius.brSm,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: AppTouch.minTarget),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    S.of(context).g_token_m_key_3,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.headline.copyWith(
                      color: AppColorTokens.of(context).textPrimary,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          _currentNetworkLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.footnote.copyWith(
                            color: AppColorTokens.of(context).textSecondary,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 16,
                        color: AppColorTokens.of(context).textSecondary,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        body: SafeArea(
          // Tapping outside a field closes the keyboard; not a button, so no
          // ink splash or button semantics on the whole page.
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: closeKeyboard,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: AppSpacing.space4),
                  tagWidget(),
                  SizedBox(height: AppSpacing.space6),
                  if (importType == 0) ...[
                    TokenSearchField(
                      controller: inputEditingController,
                      onChanged: _onSearchChanged,
                      onSubmitted: seachCoin,
                    ),
                    SizedBox(height: AppSpacing.space8),
                    Expanded(child: coinListWidget()),
                  ] else
                    Expanded(child: coinListTokenWidget()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget tagWidget() {
    return Wrap(
      spacing: AppSpacing.space4,
      runSpacing: AppSpacing.space4,
      children: [
        for (final (index, label) in [
          (0, S.of(context).search),
          (1, S.of(context).g_token_m_key_5),
        ])
          AppFilterChip(
            label: label,
            selected: importType == index,
            onSelected: (_) {
              if (importType != index) setState(() => importType = index);
            },
          ),
      ],
    );
  }
}
