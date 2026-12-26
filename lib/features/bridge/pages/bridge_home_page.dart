// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/bridge/provider/bridge_provider.dart';
import 'package:n42_wallet/features/bridge/pages/bridge_home_page_logic.dart';
import 'package:n42_wallet/features/bridge/pages/bridge_home_page_widgets.dart';
import 'package:n42_wallet/features/bridge/pages/bridge_home_page_sections.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 跨链桥主页面
class BridgeHomePage extends ConsumerStatefulWidget {
  @visibleForTesting
  final BridgeProvider? providerForTesting;

  const BridgeHomePage({super.key, this.providerForTesting});

  @override
  ConsumerState<BridgeHomePage> createState() => _BridgeHomePageState();
}

class _BridgeHomePageState extends ConsumerState<BridgeHomePage>
    with BridgeHomeLogicMixin, BridgeHomeWidgetsMixin, BridgeHomeSectionsMixin {
  @override
  void initState() {
    super.initState();
    bridgeProvider = widget.providerForTesting ?? BridgeProvider();
    // 注册状态变化回调（在终态时弹出通知）
    bridgeProvider.onStatusChanged = handleStatusChange;
    bridgeProvider.initialize();
  }

  @override
  void dispose() {
    // 清除回调，防止 provider 在 widget 销毁后触发野回调
    bridgeProvider.onStatusChanged = null;
    amountController.dispose();
    bridgeProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        text: S.of(context).g_key_bridge_title,
        actions: [
          IconButton(
            onPressed: openHistory,
            tooltip: S.of(context).g_key_bridge_history,
            icon: Icon(
              Icons.history,
              color: AppColorTokens.of(context).textSecondary,
            ),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: bridgeProvider,
        builder: (context, _) {
          final provider = bridgeProvider;
          return SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(AppSpacing.space8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: provider.chains.isEmpty
                          ? [buildChainsPlaceholder(context, provider)]
                          : [
                              buildExchangeCard(context, provider),
                              if (hasVisibleError(provider)) ...[
                                SizedBox(height: AppSpacing.space6),
                                buildErrorMessage(context, provider),
                              ],
                              SizedBox(height: AppSpacing.space6),
                              buildSlippageSelector(context, provider),
                              if (provider.state ==
                                  BridgeState.loadingQuotes) ...[
                                SizedBox(height: AppSpacing.space12),
                                buildRouteSkeleton(context),
                              ],
                              if (provider.quoteResponse != null) ...[
                                SizedBox(height: AppSpacing.space12),
                                buildAllRoutesSection(context, provider),
                              ],
                            ],
                    ),
                  ),
                ),

                // 底部操作按钮
                buildBottomButton(context, provider),
              ],
            ),
          );
        },
      ),
    );
  }
}
