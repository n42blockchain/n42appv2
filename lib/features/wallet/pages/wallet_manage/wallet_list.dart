import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;

import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_manage/wallet_manage.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_manage/wallet_manage_flags_utils.dart';
import 'package:n42_wallet/features/wallet/widgets/create_wallet_button.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/dialog_widget/tips_dialog_4.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';

part 'wallet_list_tiles.dart';
part 'wallet_list_actions.dart';

class WalletList extends ConsumerStatefulWidget {
  const WalletList({super.key, this.autoOpenAddWallet = false});

  /// 打开页面后自动弹出「添加钱包」弹层——供切换钱包弹层的
  /// Add Wallet 按钮跳转过来时使用，避免二次点击。
  final bool autoOpenAddWallet;

  @override
  ConsumerState<WalletList> createState() => _WalletListState();
}

class _WalletListState extends ConsumerState<WalletList>
    with _WalletListActionsMixin, _WalletListTilesMixin {
  List<WalletInfo> walletList = [];
  String? _selectedTag;
  List<String> _cachedTags = [];

  @override
  void initState() {
    super.initState();
    initData();
    if (widget.autoOpenAddWallet) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _openAddWalletSheet();
      });
    }
  }

  void _openAddWalletSheet() {
    showAppSheet(
      context,
      builder: (_) => CreateWalletButton(onTapBack: initData),
    );
  }

  Future<void> initData() async {
    walletList = ref.read(wapBridgeProvider).walletInfoLsit;
    _rebuildTagCache();
    setState(() {});
  }

  void _rebuildTagCache() {
    final tags = <String>{};
    for (final w in walletList) {
      tags.addAll(w.tags);
    }
    _cachedTags = tags.toList()..sort();
  }

  /// Filter wallets by selected tag
  List<WalletInfo> get _filteredWalletList {
    if (_selectedTag == null) return walletList;
    return walletList.where((w) => w.tags.contains(_selectedTag)).toList();
  }

  Widget _buildTagFilter() {
    return SizedBox(
      // Chips grow with the text size, so the strip must as well.
      height: MediaQuery.textScalerOf(context).scale(AppTouch.target),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: AppSpacing.pageHorizontal,
        children: [
          for (final tag in [null, ..._cachedTags])
            Padding(
              padding: EdgeInsets.only(right: AppSpacing.space4),
              child: AppFilterChip(
                label: tag ?? S.of(context).g_audit_all,
                selected: _selectedTag == tag,
                onSelected: (_) => setState(() => _selectedTag = tag),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        text: S.of(context).g_key_wallet_manage,
        actions: [
          AppTapArea(
            onTap: _openAddWalletSheet,
            tooltip: S.of(context).g_key_wallet_c32,
            child: Icon(
              Icons.add_circle_outline,
              color: AppColorTokens.of(context).brand,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            if (_cachedTags.isNotEmpty)
              SliverToBoxAdapter(child: _buildTagFilter()),
            _buildList(),
            SliverToBoxAdapter(child: SizedBox(height: AppSpacing.space12)),
          ],
        ),
      ),
    );
  }
}
