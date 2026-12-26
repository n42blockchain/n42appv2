// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/aa/models/smart_account.dart';
import 'package:n42_wallet/features/wallet/pages/aa/aa_account_create_page.dart';
import 'package:n42_wallet/features/wallet/pages/aa/aa_account_detail_page.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/smart_account_card.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

/// AA 账户列表页面
class AAAccountListPage extends StatefulWidget {
  final String walletAddress;
  final AAAccountInfo? accountInfo;

  /// 创建成功后由宿主持久化(与 AAHomePage.onAccountCreated 同链)。
  final Future<void> Function(SmartAccount account)? onAccountCreated;

  const AAAccountListPage({
    super.key,
    required this.walletAddress,
    this.accountInfo,
    this.onAccountCreated,
  });

  @override
  State<AAAccountListPage> createState() => _AAAccountListPageState();
}

class _AAAccountListPageState extends State<AAAccountListPage> {
  String _filterChain = 'all';
  SmartAccountState? _filterStatus;

  List<SmartAccount> get _allAccounts {
    if (widget.accountInfo == null) return [];
    return widget.accountInfo!.smartAccounts.values
        .expand((list) => list)
        .toList();
  }

  List<SmartAccount> get _filteredAccounts {
    var accounts = _allAccounts;

    // 按链筛选
    if (_filterChain != 'all') {
      final chainId = _getChainId(_filterChain);
      accounts = accounts.where((a) => a.chainId == chainId).toList();
    }

    // 按状态筛选
    if (_filterStatus != null) {
      accounts = accounts.where((a) => a.state == _filterStatus).toList();
    }

    return accounts;
  }

  int _getChainId(String symbol) {
    const chainIds = {
      'ETH': 1,
      'BASE': 8453,
      'ARB': 42161,
      'OP': 10,
      'MATIC': 137,
    };
    return chainIds[symbol] ?? 1;
  }

  void _navigateToCreate() {
    Navigator.push<SmartAccount>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            AAAccountCreatePage(ownerAddress: widget.walletAddress),
      ),
    ).then((account) async {
      if (!mounted) return;
      // 创建页 pop 返回的 SmartAccount 必须持久化——此前 (_) 直接丢弃,
      // 从「我的账户→+」创建的账户提示成功后凭空消失(接线复审 P1-7)。
      if (account != null) {
        if (widget.onAccountCreated != null) {
          await widget.onAccountCreated!(account);
        } else {
          widget.accountInfo?.addAccount(account);
        }
      }
      if (!mounted) return;
      setState(() {});
    });
  }

  void _navigateToDetail(SmartAccount account) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AAAccountDetailPage(
          account: account,
          walletAddress: widget.walletAddress,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final accounts = _filteredAccounts;
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_aa_my_accounts),
      body: SafeArea(
        child: Column(
          children: [
            _buildFilters(),
            Expanded(
              child: accounts.isEmpty
                  ? AppEmptyState(
                      icon: Icons.account_balance_wallet_outlined,
                      title: S.of(context).g_key_aa_no_accounts_filter,
                    )
                  : _buildAccountList(accounts),
            ),
            PageActionBar(
              child: AppButton(
                label: S.of(context).g_key_aa_create_account,
                icon: Icons.add,
                onPressed: _navigateToCreate,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilters() {
    final s = S.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildChipRow([
          _buildChainChip('all', s.g_key_nft_filter_all),
          _buildChainChip('ETH', 'Ethereum'),
          _buildChainChip('BASE', 'Base'),
          _buildChainChip('ARB', 'Arbitrum'),
          _buildChainChip('OP', 'Optimism'),
          _buildChainChip('MATIC', 'Polygon'),
        ]),
        SizedBox(height: AppSpacing.space4),
        _buildChipRow([
          _buildStatusChip(null, s.g_key_nft_filter_all),
          _buildStatusChip(SmartAccountState.deployed, s.g_key_aa_deployed),
          _buildStatusChip(
            SmartAccountState.notDeployed,
            s.g_key_aa_not_deployed,
          ),
          _buildStatusChip(SmartAccountState.deploying, s.g_key_aa_deploying),
        ]),
      ],
    );
  }

  Widget _buildChipRow(List<Widget> chips) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    padding: AppSpacing.pageHorizontal,
    child: Row(spacing: AppSpacing.space4, children: chips),
  );

  Widget _buildChainChip(String chain, String label) {
    return AppFilterChip(
      label: label,
      selected: _filterChain == chain,
      onSelected: (_) => setState(() => _filterChain = chain),
    );
  }

  Widget _buildStatusChip(SmartAccountState? status, String label) {
    return AppFilterChip(
      label: label,
      selected: _filterStatus == status,
      onSelected: (_) => setState(() => _filterStatus = status),
    );
  }

  Widget _buildAccountList(List<SmartAccount> accounts) {
    return ListView.separated(
      padding: EdgeInsets.all(AppSpacing.space8),
      itemCount: accounts.length,
      separatorBuilder: (_, _) => SizedBox(height: AppSpacing.space6),
      itemBuilder: (context, index) => SectionGroup(
        children: [
          SmartAccountCard(
            account: accounts[index],
            showDetails: true,
            onTap: () => _navigateToDetail(accounts[index]),
          ),
        ],
      ),
    );
  }
}
