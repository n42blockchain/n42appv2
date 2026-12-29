import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/storage/sp_util.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/features/wallet/token_discovery/discovered_token.dart';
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

  Future<void> _addToken(DiscoveredToken token) async {
    final wap = ref.read(wapBridgeProvider);
    final chainData = wap.walletMap[token.coinType];
    if (chainData == null) {
      ToastUtils.show(S.of(context).g_key_3); // "Chain not found"
      return;
    }
    final baseInfo = chainData['baseInfo'] as Map<String, dynamic>?;
    if (baseInfo == null) return;
    wap.addWalletChainToken(token.toTokenMap(baseInfo));
    setState(() {
      _tokens.remove(token);
      _anyAdded = true;
    });
    ToastUtils.show(S.of(context).g_key_token_discovery_added);
  }

  Future<void> _addSelected() async {
    for (final token in _selected) {
      await _addToken(token);
    }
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
    return Scaffold(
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
            ? _buildEmpty()
            : Column(
                children: [
                  Expanded(child: _buildList()),
                  _buildBottomBar(),
                ],
              ),
      ),
    );
  }

  Widget _buildEmpty() {
    return AppEmptyState(
      icon: Icons.inventory_2_outlined,
      title: S.of(context).g_key_token_discovery_empty,
    );
  }

  Widget _buildList() {
    // Group by coinType.
    final grouped = <String, List<DiscoveredToken>>{};
    for (final t in _tokens) {
      grouped.putIfAbsent(t.coinType, () => []).add(t);
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      itemCount: grouped.length,
      itemBuilder: (context, index) {
        final chainType = grouped.keys.elementAt(index);
        final chainTokens = grouped[chainType]!;
        return _buildChainSection(chainType, chainTokens);
      },
    );
  }

  Widget _buildChainSection(String chainType, List<DiscoveredToken> tokens) {
    final c = AppColorTokens.of(context);
    final selectedInChain = tokens.where((t) => t.isSelected).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: AppSpacing.space4,
            bottom: AppSpacing.space4,
          ),
          child: Row(
            children: [
              AppBadge(label: chainType, tone: AppBadgeTone.neutral),
              SizedBox(width: AppSpacing.space4),
              Text(
                '$selectedInChain/${tokens.length}',
                style: AppTypography.caption.copyWith(color: c.textSecondary),
              ),
            ],
          ),
        ),
        ...tokens.map(
          (t) => Padding(
            padding: EdgeInsets.only(bottom: AppSpacing.space4),
            child: _buildTokenRow(t),
          ),
        ),
      ],
    );
  }

  Widget _buildTokenRow(DiscoveredToken token) {
    final c = AppColorTokens.of(context);
    final s = S.of(context);

    return AppCard(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space6,
        vertical: AppSpacing.space4,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              // 20pt box, 44pt hit area; announced as a checkbox.
              Semantics(
                checked: token.isSelected,
                label: token.displaySymbol,
                child: AppTapArea(
                  onTap: () =>
                      setState(() => token.isSelected = !token.isSelected),
                  borderRadius: AppRadius.brSm,
                  child: Container(
                    width: 20.0,
                    height: 20.0,
                    decoration: BoxDecoration(
                      color: token.isSelected ? c.brandFill : c.disabledBg,
                      borderRadius: AppRadius.brSm,
                    ),
                    child: token.isSelected
                        ? Icon(
                            Icons.check_rounded,
                            color: c.onBrandFill,
                            size: AppSpacing.space6,
                          )
                        : null,
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      token.displaySymbol,
                      style: AppTypography.headline.copyWith(
                        fontWeight: FontWeight.w600,
                        color: c.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: AppSpacing.space2),
                    Text(
                      token.displayName,
                      style: AppTypography.caption.copyWith(
                        color: c.textSubtitle,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              // Balance scales down to fit instead of wrapping into two lines
              // on long values (e.g. SHIB 154629.71451).
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerRight,
                  child: Text(
                    token.humanBalance,
                    style: AppTypography.body.copyWith(
                      fontWeight: FontWeight.w500,
                      color: c.textPrimary,
                    ),
                    maxLines: 1,
                  ),
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppButton(
                  label: s.g_key_token_discovery_ignore,
                  variant: AppButtonVariant.text,
                  expand: false,
                  onPressed: () => _ignoreToken(token),
                ),
                SizedBox(width: AppSpacing.space2),
                AppButton(
                  label: s.g_key_token_discovery_add,
                  variant: AppButtonVariant.primary,
                  expand: false,
                  onPressed: () => _addToken(token),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    final selectedCount = _selected.length;
    final allSelected = selectedCount == _tokens.length;
    final s = S.of(context);
    final c = AppColorTokens.of(context);

    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space4,
      ),
      decoration: BoxDecoration(
        color: c.bgBase,
        boxShadow: [
          BoxShadow(
            color: AppColorTokens.shadow.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Flexible(
            child: AppButton(
              label: allSelected
                  ? s.g_key_token_discovery_deselect_all
                  : s.g_key_token_discovery_select_all,
              variant: AppButtonVariant.text,
              expand: false,
              onPressed: () => setState(() {
                for (final t in _tokens) {
                  t.isSelected = !allSelected;
                }
              }),
            ),
          ),
          SizedBox(width: AppSpacing.space4),
          AppButton(
            label: s.g_key_token_discovery_add_selected(selectedCount),
            expand: false,
            onPressed: selectedCount > 0 ? _addSelected : null,
          ),
        ],
      ),
    );
  }
}
