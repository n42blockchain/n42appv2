// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/features/wallet/provider/legacy_wallet_adapter.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/staking/models/staking_models.dart';
import 'package:n42_wallet/features/staking/pages/staking_ui_helpers.dart';
import 'package:n42_wallet/features/staking/pages/validator_list_page.dart';
import 'package:n42_wallet/features/staking/provider/staking_provider.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/sender_factory.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/pages/dex_swap/dex_swap_home.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_security_verification.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart'
    show getPathWithIndex;
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

part 'stake_page_logic.dart';
part 'stake_page_forms.dart';
part 'stake_page_sections.dart';
part 'stake_page_widgets.dart';

/// A truly borderless [InputDecoration].
///
/// The app-wide InputDecorationTheme sets `enabledBorder`/`focusedBorder` to
/// an OutlineInputBorder, and those state-specific borders take precedence
/// over `border` after `applyDefaults`. Setting only `border: InputBorder.none`
/// is therefore not enough — every state border must be cleared explicitly,
/// otherwise a rounded outline leaks into borderless amount fields.
InputDecoration _borderlessInputDecoration({
  required String hintText,
  TextStyle? hintStyle,
}) {
  const none = InputBorder.none;
  return InputDecoration(
    hintText: hintText,
    hintStyle: hintStyle,
    border: none,
    enabledBorder: none,
    focusedBorder: none,
    disabledBorder: none,
    errorBorder: none,
    focusedErrorBorder: none,
  );
}

/// Stake 页面
///
/// 用于质押/解除质押操作
class StakePage extends StatefulWidget {
  final StakingProtocol protocol;
  final String? userAddress;

  /// Injected by widget tests to supply positions without network access.
  @visibleForTesting
  final StakingProvider? provider;

  const StakePage({
    super.key,
    required this.protocol,
    this.userAddress,
    this.provider,
  });

  @override
  State<StakePage> createState() => _StakePageState();
}

class _StakePageState extends State<StakePage>
    with
        SingleTickerProviderStateMixin,
        _StakeLogicMixin,
        _StakeFormsMixin,
        _StakeSectionsMixin,
        _StakeViewsMixin {
  @override
  late final TabController _tabController;
  @override
  late final StakingProvider _provider;
  @override
  final TextEditingController _amountController = TextEditingController();

  // 解质押专用控制器（与 stake 用的 _amountController 分开）
  @override
  final TextEditingController _unstakeAmountController =
      TextEditingController();

  @override
  bool _isLoading = false;
  @override
  BigInt? _balance;
  @override
  String _errorMessage = '';

  // 解质押相关状态
  @override
  List<StakingPosition> _activePositions = [];
  @override
  StakingPosition? _selectedPosition;
  @override
  bool _loadingPositions = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _provider = widget.provider ?? StakingProvider();
    _provider.selectProtocol(widget.protocol);

    // 加载验证者列表并同步更新实时 APY（所有链都执行）
    _provider.loadValidators();

    _loadBalance();

    // 非流动性质押：加载用户仓位，以便解质押选择
    if (!widget.protocol.isLiquid && widget.userAddress != null) {
      _loadActivePositions();
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _amountController.dispose();
    _unstakeAmountController.dispose();
    if (widget.provider == null) _provider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: widget.protocol.name),
      body: SafeArea(
        child: Column(
          children: [
            // 协议信息卡片
            _buildProtocolInfoCard(context),

            // Tab 栏
            _buildTabBar(context),

            // Tab 内容
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [_buildStakeTab(context), _buildUnstakeTab(context)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
