part of 'wallet_coin_add_all.dart';

extension _WalletCoinAddAllNetworkDialog on _WalletCoinAddAllState {
  void showChangeNetwork() {
    if (load == Load.loading) return;

    final itemCount = importType == 0
        ? netChains.length + 1
        : chainsToken.length;

    sheetBottom(
      context,
      "",
      SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.5,
        child: ListView.builder(
          itemCount: itemCount,
          itemBuilder: (context, int index) {
            if (importType == 0 && index == 0) {
              return _buildAllNetworkItem(networkIndex == -1);
            }
            return _buildChainItem(context, index);
          },
        ),
      ),
    );
  }

  Widget _buildAllNetworkItem(bool selected) {
    return _networkRowWrapper(
      onTap: () {
        setNetworkIndex(-1, "");
        Navigator.pop(context);
      },
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: Text(
              S.of(context).g_token_m_key_4,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.body.copyWith(
                color: AppColorTokens.of(context).textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (selected) _checkIcon(),
        ],
      ),
    );
  }

  Widget _buildChainItem(BuildContext context, int index) {
    final bool selected;
    final Map<String, dynamic>? coinInfo;

    if (importType == 0) {
      selected = networkIndex == index - 1;
      coinInfo = netChains[netChains.keys.toList()[index - 1]];
    } else {
      selected = networkIndexToken == index;
      // The Custom Token tab lists wallet chains (chainsToken), not the
      // catalog keyed by coin name (netChains). Reading the other map left
      // custom networks with no row in this picker.
      coinInfo = chainsToken[chainsToken.keys.toList()[index]];
    }

    if (coinInfo == null) return const SizedBox.shrink();

    final baseInfo =
        (coinInfo['baseInfo'] as Map?)?.cast<String, dynamic>() ?? const {};
    final coinSymbol = (baseInfo['miniName'] ?? baseInfo['coinType'] ?? '')
        .toString()
        .trim();
    final coinName = (baseInfo['name'] ?? coinSymbol).toString().trim();
    final iconUrl = baseInfo['icon']?.toString().trim() ?? '';
    final isN42 = coinSymbol == CoinType.N.name;
    final symbolStr = isN42
        ? CoinType.N.name
        : (coinSymbol.isEmpty ? '--' : coinSymbol);
    final nameStr = isN42 ? "N42" : coinName;
    final image = isN42
        ? Image.asset('assets/img/ast.png', width: 36, height: 36)
        : TokenIcon(iconUrl, size: 36);

    return _networkRowWrapper(
      onTap: () {
        final adjustedIndex = importType == 0 ? index - 1 : index;
        setNetworkIndex(adjustedIndex, coinName);
        Navigator.pop(context);
      },
      child: Row(
        children: [
          image,
          SizedBox(width: AppSpacing.space6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  symbolStr,
                  style: AppTypography.body.copyWith(
                    color: AppColorTokens.of(context).textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  nameStr,
                  style: AppTypography.footnote.copyWith(
                    color: AppColorTokens.of(context).textSecondary,
                  ),
                ),
              ],
            ),
          ),
          if (selected) _checkIcon(),
        ],
      ),
    );
  }

  Widget _networkRowWrapper({
    required VoidCallback onTap,
    required Widget child,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.brMd,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 56),
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: AppSpacing.space4,
            horizontal: AppSpacing.space4,
          ),
          child: child,
        ),
      ),
    );
  }

  Widget _checkIcon() {
    return Icon(
      Icons.check,
      size: 20.0,
      color: AppColorTokens.of(context).brand,
    );
  }
}
