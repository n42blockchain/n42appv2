// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:n42_wallet/features/wallet/pages/ens/ens_search_page.dart';
import 'package:n42_wallet/shared/utils/in_app_browser.dart';
import 'package:n42_wallet/features/wallet/services/ens_expiry_reminder_service.dart';
import 'package:n42_wallet/features/wallet/services/ens_registration_service.dart';
import 'package:n42_wallet/features/wallet/utils/feature_address_utils.dart';
import 'package:n42_wallet/features/wallet/widgets/ens/ens_owned_list_item.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';

// 引入链配置
export 'package:n42_wallet/features/wallet/pages/ens/ens_chain_config.dart'
    show EnsChainConfig;

part 'ens_home_page_logic.dart';
part 'ens_home_page_widgets.dart';

/// ENS 功能主页
///
/// 提供 ENS 功能入口:
/// - 搜索和注册新域名
/// - 查看已拥有的域名列表
/// - 管理域名记录和续费
class EnsHomePage extends StatefulWidget {
  /// 当前钱包地址
  final String walletAddress;

  const EnsHomePage({super.key, required this.walletAddress});

  @override
  State<EnsHomePage> createState() => _EnsHomePageState();
}

class _EnsHomePageState extends State<EnsHomePage>
    with _EnsHomeLogicMixin, _EnsHomeWidgetsMixin {
  @override
  void initState() {
    super.initState();
    loadOwnedNames();
    // 进入 ENS 首页时检查所有域名的到期提醒
    EnsExpiryReminderService.checkAndNotify();
  }

  @override
  void didUpdateWidget(covariant EnsHomePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.walletAddress != oldWidget.walletAddress) {
      ownedNames = [];
      loadOwnedNames();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        text: S.of(context).g_key_ens_title,
        actions: [
          TextButton(
            onPressed: () =>
                InAppBrowser.open(context, 'https://n42.world/names/'),
            child: const Text('.n42'),
          ),
        ],
      ),
      // Mirror the wallet home page: keep the whole body out of display
      // cutouts/status-bar regions (e.g. iPhone Duo's right-side inset).
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: loadOwnedNames,
          child: _buildContent(),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _hasWalletAddress ? navigateToSearch : _showUnsupportedSnack,
        backgroundColor: AppColorTokens.of(context).brandFill,
        icon: const Icon(Icons.search, color: Colors.white),
        label: Text(
          S.of(context).g_key_ens_search,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return ListView(
      padding: EdgeInsets.all(AppSpacing.space6),
      children: [
        ListTile(
          title: const Text('Ethereum · .eth'),
          subtitle: const Text('app.ens.domains'),
          trailing: const Icon(Icons.open_in_new),
          onTap: openDashboard,
        ),
        SizedBox(height: AppSpacing.space4),

        // 顶部说明卡片
        buildHeaderCard(),
        SizedBox(height: AppSpacing.space6),

        // 功能快捷入口
        buildQuickActions(),
        SizedBox(height: AppSpacing.space6),

        // 已拥有的域名列表
        buildOwnedNamesSection(),
      ],
    );
  }
}
