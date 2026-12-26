import 'package:n42_wallet/features/wallet/token_discovery/discovered_token.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Shows tokens discovered on-chain but not yet in the user's wallet.
/// Pops `true` if at least one token was added so the caller can clear
/// its discovery state.
class TokenDiscoveryPage extends ConsumerStatefulWidget {
  final List<DiscoveredToken> tokens;
  const TokenDiscoveryPage({required this.tokens, super.key});

  @override
  ConsumerState<TokenDiscoveryPage> createState() => _TokenDiscoveryPageState();
}

class _TokenDiscoveryPageState extends ConsumerState<TokenDiscoveryPage> {
  late List<DiscoveredToken> _tokens;
  bool _anyAdded = false;

  @override
  void initState() {
    super.initState();
    // Copy so we can mutate isSelected safely.
    _tokens = widget.tokens
        .map(
          (t) => DiscoveredToken(
            coinType: t.coinType,
            blockchainType: t.blockchainType,
            contractAddress: t.contractAddress,
            symbol: t.symbol,
            name: t.name,
            decimals: t.decimals,
            rawBalance: t.rawBalance,
            isSelected: true,
          ),
        )
        .toList();
  }

  List<DiscoveredToken> get _selected =>
      _tokens.where((t) => t.isSelected).toList();

  void _addToken(DiscoveredToken token) => _addTokens([token]);

  void _addTokens(List<DiscoveredToken> tokens) {
    final added = tokens.where(_addToWallet).toList();
    if (added.length < tokens.length) {
      ToastUtils.show(S.of(context).g_key_3); // "Chain not found"
    }
    if (added.isEmpty) return;
    setState(() {
      _tokens.removeWhere(added.contains);
      _anyAdded = true;
    });
    if (added.length == tokens.length) {
      ToastUtils.show(S.of(context).g_key_token_discovery_added);
    }
  }

  /// False when the wallet does not hold the token's chain.
  bool _addToWallet(DiscoveredToken token) {
    final wap = ref.read(wapBridgeProvider);
    final chainData = wap.walletMap[token.coinType];
    final baseInfo = chainData?['baseInfo'] as Map<String, dynamic>?;
    if (baseInfo == null) return false;
    wap.addWalletChainToken(token.toTokenMap(baseInfo));
    return true;
  }

  Future<void> _ignoreToken(DiscoveredToken token) async {
    final contract = token.coinType == 'SOL'
        ? token.contractAddress.trim()
        : token.contractAddress.toLowerCase();
    await SPUtil().addIgnoredTokenContract(contract);
    if (!mounted) return;
    setState(() => _tokens.remove(token));
  }

  void _popResult() {
    Navigator.of(context).pop(_anyAdded);
  }

  @override
  Widget build(BuildContext context) {
    // A system back must report additions too, not only the app-bar button.
    return PopScope<Object?>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _popResult();
      },
      child: Scaffold(
        appBar: AppBarWidget(
          text: S.of(context).g_key_token_discovery_title,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            tooltip: S.of(context).g_key_nft_220,
            onPressed: _popResult,
          ),
        ),
        body: SafeArea(
          child: _tokens.isEmpty
              ? AppEmptyState(
                  icon: Icons.check_circle_outline_rounded,
                  title: S.of(context).g_key_token_discovery_empty,
                )
              : Column(
                  children: [
                    Expanded(child: _buildList()),
                    _buildBottomBar(),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _buildList() {
    // Group by coinType: a chain name followed by its tokens.
    final grouped = <String, List<DiscoveredToken>>{};
    for (final t in _tokens) {
      grouped.putIfAbsent(t.coinType, () => []).add(t);
    }
    final rows = <Object>[
      for (final MapEntry(:key, :value) in grouped.entries) ...[key, ...value],
    ];

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
      itemCount: rows.length,
      itemBuilder: (context, index) => switch (rows[index]) {
        final DiscoveredToken token => _buildTokenRow(token),
        final chain => Padding(
          padding: EdgeInsets.only(
            top: AppSpacing.space8,
            bottom: AppSpacing.space4,
          ),
          child: Text(
            '$chain',
            style: AppTypography.footnote.copyWith(
              color: AppColorTokens.of(context).textSecondary,
            ),
          ),
        ),
      },
    );
  }

  Widget _buildTokenRow(DiscoveredToken token) {
    final c = AppColorTokens.of(context);
    final s = S.of(context);

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      child: AppCard(
        padding: EdgeInsetsDirectional.only(
          start: AppSpacing.space2,
          top: AppSpacing.space6,
          end: AppSpacing.space6,
          bottom: AppSpacing.space2,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Announced as a checkbox with the token's name.
            Semantics(
              checked: token.isSelected,
              label: token.displaySymbol,
              child: AppTapArea(
                onTap: () =>
                    setState(() => token.isSelected = !token.isSelected),
                customBorder: const CircleBorder(),
                child: Icon(
                  token.isSelected
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  size: 24,
                  color: token.isSelected ? c.brand : c.textSecondary,
                ),
              ),
            ),
            SizedBox(width: AppSpacing.space2),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // The balance moves below the symbol when both do not fit.
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    spacing: AppSpacing.space4,
                    children: [
                      Text(
                        token.displaySymbol,
                        style: AppTypography.headline.copyWith(
                          color: c.textPrimary,
                        ),
                      ),
                      Text(
                        token.humanBalance,
                        style: AppTypography.headline.copyWith(
                          color: c.textPrimary,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                  Text(
                    token.displayName,
                    style: AppTypography.footnote.copyWith(
                      color: c.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Wrap(
                    alignment: WrapAlignment.end,
                    spacing: AppSpacing.space8,
                    children: [
                      _textAction(
                        s.g_key_token_discovery_ignore,
                        c.textSecondary,
                        () => _ignoreToken(token),
                      ),
                      _textAction(
                        s.g_key_token_discovery_add,
                        c.brandOnTint,
                        () => _addToken(token),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _textAction(String label, Color color, VoidCallback onTap) =>
      AppTapArea(
        onTap: onTap,
        borderRadius: AppRadius.brSm,
        child: Text(
          label,
          style: AppTypography.subheadline.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
      );

  Widget _buildBottomBar() {
    final selectedCount = _selected.length;
    final allSelected = selectedCount == _tokens.length;
    final s = S.of(context);

    return Padding(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Row(
        children: [
          _textAction(
            allSelected
                ? s.g_key_token_discovery_deselect_all
                : s.g_key_token_discovery_select_all,
            AppColorTokens.of(context).brandOnTint,
            () => setState(() {
              for (final t in _tokens) {
                t.isSelected = !allSelected;
              }
            }),
          ),
          SizedBox(width: AppSpacing.space8),
          Expanded(
            child: AppButton(
              label: s.g_key_token_discovery_add_selected(selectedCount),
              onPressed: selectedCount > 0 ? () => _addTokens(_selected) : null,
            ),
          ),
        ],
      ),
    );
  }
}
