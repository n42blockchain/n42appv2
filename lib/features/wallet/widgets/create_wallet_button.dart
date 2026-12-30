// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:n42_wallet/features/wallet/pages/create_wallet/create_mpc_wallet.dart';
import 'package:n42_wallet/features/wallet/pages/create_wallet/import/import_cloud_backup.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_manage/add_watch_wallet_page.dart';
import 'package:n42_wallet/features/wallet/pages/wallet_manage/keystore/import_keystore.dart';

class CreateWalletButton extends StatefulWidget {
  final dynamic onTapBack;
  const CreateWalletButton({this.onTapBack, super.key});

  @override
  State<CreateWalletButton> createState() => _CreateWalletButtonState();
}

class _CreateWalletButtonState extends State<CreateWalletButton> {
  /// 导航到目标页面，返回后关闭当前页并回调
  Future<void> _navigateAndCallback(Future<dynamic> navigation) async {
    final result = await navigation;
    if (!mounted) return;
    Navigator.of(context).pop();
    // 观察钱包页面返回 bool，只在 true 时回调
    if (result is bool && !result) return;
    widget.onTapBack?.call();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: AppSpacing.pageHorizontal,
            child: Text(
              s.g_key_wallet_c32,
              textAlign: TextAlign.center,
              style: AppTypography.titleLg.copyWith(
                color: AppColorTokens.of(context).textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(height: AppSpacing.space4),
          // 创建钱包
          WalletRow(
            leading: const WalletRowIcon(Icons.create_new_folder_outlined),
            title: s.g_key_7,
            subtitle: s.g_key_wallet_c33,
            onTap: () => _navigateAndCallback(
              Navigator.pushNamed(context, '/CreateOne'),
            ),
          ),
          // MPC 无助记词创建
          WalletRow(
            leading: const WalletRowIcon(Icons.shield_outlined),
            title: s.g_ui_mpc_no_phrase,
            subtitle: s.g_ui_mpc_intro,
            onTap: () => _navigateAndCallback(
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const CreateMpcWallet()),
              ),
            ),
          ),
          // 导入助记词
          WalletRow(
            leading: const WalletRowIcon(Icons.import_contacts),
            title: s.g_token_m_key_9,
            subtitle: s.w_key_8,
            onTap: () => _navigateAndCallback(
              Navigator.pushNamed(context, '/ImportOne'),
            ),
          ),
          // 导入 Keystore
          WalletRow(
            leading: const WalletRowIcon(Icons.key),
            title: s.g_key_keystore_22,
            subtitle: s.g_key_ex_keystore_15,
            onTap: () => _navigateAndCallback(
              Navigator.of(context)
                  .push(MaterialPageRoute(builder: (_) => ImportKeystore())),
            ),
          ),
          // iCloud / Google Drive 加密备份导入
          WalletRow(
            leading: const WalletRowIcon(Icons.cloud_download_outlined),
            title: s.g_ui_backup_import,
            subtitle: s.g_ui_backup_restore_hint,
            onTap: () => _navigateAndCallback(
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ImportCloudBackup()),
              ),
            ),
          ),
          // 观察钱包
          WalletRow(
            leading: const WalletRowIcon(Icons.visibility_outlined),
            title: s.g_key_watch_wallet,
            subtitle: s.g_key_watch_wallet_desc,
            onTap: () => _navigateAndCallback(
              Navigator.of(context).push<bool>(
                MaterialPageRoute(builder: (_) => const AddWatchWalletPage()),
              ),
            ),
          ),
          // 导入私钥
          WalletRow(
            leading: const WalletRowIcon(Icons.key),
            title: s.g_key_209,
            onTap: () => _navigateAndCallback(
              Navigator.pushNamed(context, '/ImportPrivatekey'),
            ),
          ),
        ],
      ),
    );
  }
}
