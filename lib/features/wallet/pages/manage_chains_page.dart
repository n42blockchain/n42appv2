import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/widgets/transaction_rows_skeleton.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';

/// 链管理页面 — 支持拖拽重排链顺序 & 切换链显示/隐藏
class ManageChainsPage extends ConsumerWidget {
  const ManageChainsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wap = ref.watch(wapBridgeProvider);
    final s = S.of(context);
    final chains = wap.coinModels;

    return Scaffold(
      key: const ValueKey<String>('manage_chains_page'),
      appBar: AppBarWidget(text: s.g_key_manage_chains),
      body: chains.isEmpty
          ? wap.buildwallet
                ? Padding(
                    padding: EdgeInsets.all(AppSpacing.space8),
                    child: const SingleChildScrollView(
                      child: TransactionRowsSkeleton(rows: 6),
                    ),
                  )
                : AppEmptyState(
                    icon: Icons.hub_outlined,
                    title: wap.walletInfoList.isEmpty
                        ? s.g_ui_no_wallet
                        : s.g_key_132,
                  )
          : ReorderableListView.builder(
              padding: EdgeInsets.all(AppSpacing.space8),
              buildDefaultDragHandles: false,
              itemCount: chains.length,
              // onReorderItem 取代 onReorder（Flutter 3.41 后弃用）：新回调给出的
              // newIndex 已按"移除 oldIndex 之后"计算，reorderChain 内部的
              // newIndex-- 补偿随之移除。
              onReorderItem: wap.reorderChain,
              itemBuilder: (context, i) => _ChainRow(
                key: ValueKey(chains[i].config.coinType),
                coin: chains[i],
                index: i,
                onToggle: () => wap.toggleChainVisibility(chains[i]),
              ),
            ),
    );
  }
}

class _ChainRow extends StatelessWidget {
  const _ChainRow({
    super.key,
    required this.coin,
    required this.index,
    required this.onToggle,
  });

  final CoinModel coin;
  final int index;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final config = coin.config;
    final coinType = config.coinType;
    // Unsupported chains stay off: they have no address or signer.
    final supported = !kUnsupportedChains.contains(coinType);
    const placeholder = 'assets/img/list_default.png';
    final icon = coinType == 'N'
        ? 'assets/img/ast.png'
        : config.icon.isEmpty
        ? placeholder
        : config.icon;

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      child: AppCard(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.space6,
          AppSpacing.space4,
          0,
          AppSpacing.space4,
        ),
        child: Row(
          children: [
            ClipOval(
              child: ImageNetWork(
                imageUrl: icon,
                placeholder: placeholder,
                width: 40,
                height: 40,
              ),
            ),
            SizedBox(width: AppSpacing.space6),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    coinType,
                    style: AppTypography.headline.copyWith(
                      color: c.textPrimary,
                    ),
                  ),
                  Text(
                    config.name.isNotEmpty ? config.name : coinType,
                    style: AppTypography.footnote.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Semantics(
              label: coinType,
              child: Switch.adaptive(
                value: coin.showList && supported,
                activeTrackColor: c.brand,
                onChanged: supported ? (_) => onToggle() : null,
              ),
            ),
            ReorderableDragStartListener(
              index: index,
              child: SizedBox.square(
                dimension: AppTouch.minTarget,
                child: Icon(
                  Icons.drag_handle_rounded,
                  size: 20,
                  color: c.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
