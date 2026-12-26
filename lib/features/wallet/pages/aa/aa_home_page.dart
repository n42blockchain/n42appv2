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
import 'package:n42_wallet/features/wallet/pages/aa/aa_account_list_page.dart';
import 'package:n42_wallet/features/wallet/pages/aa/aa_send_page.dart';
import 'package:n42_wallet/features/wallet/pages/aa/aa_batch_transaction_page.dart';
import 'package:n42_wallet/features/wallet/pages/aa/session_key_manage_page.dart';
import 'package:n42_wallet/features/wallet/utils/feature_address_utils.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/smart_account_card.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

part 'aa_home_page_widgets.dart';

/// AA 功能主页
///
/// 提供 Account Abstraction 功能入口:
/// - 智能账户概览
/// - 创建新账户
/// - 发送交易
/// - 批量操作
class AAHomePage extends StatefulWidget {
  /// 当前钱包地址 (EOA)
  final String walletAddress;

  /// AA 账户信息
  final AAAccountInfo? accountInfo;

  /// Persists a newly created account in the owning wallet.
  final Future<void> Function(SmartAccount account)? onAccountCreated;

  const AAHomePage({
    super.key,
    required this.walletAddress,
    this.accountInfo,
    this.onAccountCreated,
  });

  @override
  State<AAHomePage> createState() => _AAHomePageState();
}

class _AAHomePageState extends State<AAHomePage> {
  List<SmartAccount> accounts = [];

  bool get _hasOwnerAddress =>
      FeatureAddressUtils.isValidEvmAddress(widget.walletAddress);

  bool _requireOwnerAddress() {
    if (_hasOwnerAddress) return true;
    if (!mounted) return false;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(S.of(context).g_key_bridge_chain_not_supported)),
    );
    return false;
  }

  @override
  void initState() {
    super.initState();
    _loadAccounts();
  }

  void _loadAccounts() {
    if (!mounted) return;
    accounts = [
      if (widget.accountInfo != null)
        for (final list in widget.accountInfo!.smartAccounts.values) ...list,
    ];
    setState(() {});
  }

  Future<void> _pushPage(Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  void navigateToCreateAccount() {
    if (!_requireOwnerAddress()) return;
    Navigator.push<SmartAccount>(
      context,
      MaterialPageRoute(
        builder: (_) => AAAccountCreatePage(ownerAddress: widget.walletAddress),
      ),
    ).then((account) async {
      if (!mounted) return;
      if (account == null) {
        _loadAccounts();
        return;
      }

      if (widget.onAccountCreated != null) {
        await widget.onAccountCreated!(account);
      } else {
        widget.accountInfo?.addAccount(account);
      }

      if (!mounted) return;
      setState(() {
        final existingIndex = accounts.indexWhere(
          (a) =>
              a.chainId == account.chainId &&
              a.address.toLowerCase() == account.address.toLowerCase(),
        );
        if (existingIndex == -1) {
          accounts.add(account);
        } else {
          accounts[existingIndex] = account;
        }
      });
    });
  }

  void navigateToAccountList() {
    if (!_requireOwnerAddress()) return;
    _pushPage(
      AAAccountListPage(
        walletAddress: widget.walletAddress,
        accountInfo: widget.accountInfo,
        onAccountCreated: widget.onAccountCreated,
      ),
    );
  }

  void navigateToAccountDetail(SmartAccount account) {
    if (!_requireOwnerAddress()) return;
    _pushPage(
      AAAccountDetailPage(
        account: account,
        walletAddress: widget.walletAddress,
      ),
    );
  }

  void navigateToSend(SmartAccount account) {
    if (!_requireOwnerAddress()) return;
    _pushPage(
      AASendPage(account: account, walletAddress: widget.walletAddress),
    );
  }

  void navigateToBatchTransaction(SmartAccount account) {
    if (!_requireOwnerAddress()) return;
    _pushPage(
      AABatchTransactionPage(
        account: account,
        walletAddress: widget.walletAddress,
      ),
    );
  }

  void navigateToSessionKeys(SmartAccount account) {
    if (!_requireOwnerAddress()) return;
    _pushPage(SessionKeyManagePage(account: account));
  }

  @override
  Widget build(BuildContext context) {
    final gap = SizedBox(height: AppSpacing.space12);
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_aa_title),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(AppSpacing.space8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: accounts.isEmpty
                      ? [
                          buildBenefits(),
                          gap,
                          buildAccountsSection(),
                          gap,
                          buildActions(),
                        ]
                      : [
                          buildAccountsSection(),
                          gap,
                          buildActions(),
                          gap,
                          buildBenefits(),
                        ],
                ),
              ),
            ),
            PageActionBar(
              child: AppButton(
                label: S.of(context).g_key_aa_create_account,
                icon: Icons.add,
                onPressed: navigateToCreateAccount,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
