import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';

/// 链管理页面 — 支持拖拽重排链顺序 & 切换链显示/隐藏
class ManageChainsPage extends ConsumerWidget {
  const ManageChainsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wap = ref.watch(wapBridgeProvider);

    return Scaffold(
      key: const ValueKey<String>('manage_chains_page'),
      appBar: AppBar(
        title: Text(
          S.of(context).g_key_manage_chains,
          style: AppTypography.headline.copyWith(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: ReorderableListView.builder(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
        itemCount: wap.coinModels.length,
        // onReorderItem 取代 onReorder（Flutter 3.41 后弃用）：新回调给出的
        // newIndex 已按"移除 oldIndex 之后"计算，reorderChain 内部的
        // newIndex-- 补偿随之移除。
        onReorderItem: (oldIndex, newIndex) {
          wap.reorderChain(oldIndex, newIndex);
        },
        itemBuilder: (context, i) {
          final cm = wap.coinModels[i];
          final coinType = cm.config.coinType;
          final name = cm.config.name.isNotEmpty ? cm.config.name : coinType;
          final icon = cm.config.icon;

          Widget image;
          if (coinType == 'N') {
            image = Image.asset(
              'assets/img/ast.png',
              width: ScreenUtil().setWidth(40),
              height: ScreenUtil().setWidth(40),
            );
          } else if (icon.isEmpty) {
            image = Image.asset(
              'assets/img/list_default.png',
              width: ScreenUtil().setWidth(40),
              height: ScreenUtil().setWidth(40),
            );
          } else {
            image = ImageNetWork(
              imageUrl: icon,
              placeholder: 'assets/img/list_default.png',
              width: ScreenUtil().setWidth(40),
              height: ScreenUtil().setWidth(40),
            );
          }

          return ListTile(
            key: ValueKey(coinType),
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space6,
              vertical: AppSpacing.space2,
            ),
            leading: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ReorderableDragStartListener(
                  index: i,
                  child: Padding(
                    padding: EdgeInsets.only(right: ScreenUtil().setWidth(12)),
                    child: Icon(
                      Icons.drag_handle_rounded,
                      size: ScreenUtil().setWidth(36),
                      color: AppColorTokens.of(context).textSubtitle,
                    ),
                  ),
                ),
                ClipRRect(borderRadius: AppRadius.brMd, child: image),
              ],
            ),
            title: Text(
              coinType,
              style: AppTypography.body.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColorTokens.of(context).textPrimary,
              ),
            ),
            subtitle: Text(
              name,
              style: AppTypography.caption.copyWith(
                color: AppColorTokens.of(context).textSubtitle,
              ),
            ),
            // Unsupported chains stay off: they have no address or signer.
            trailing: Switch.adaptive(
              value: cm.showList && !kUnsupportedChains.contains(coinType),
              activeThumbColor: AppColorTokens.of(context).brand,
              onChanged: kUnsupportedChains.contains(coinType)
                  ? null
                  : (_) => wap.toggleChainVisibility(cm),
            ),
          );
        },
      ),
    );
  }
}
