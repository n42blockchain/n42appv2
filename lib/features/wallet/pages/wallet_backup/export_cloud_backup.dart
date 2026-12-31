import 'package:n42_wallet/generated/l10n.dart';

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;

import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/utils/wallet_backup_crypto.dart';
import 'package:n42_wallet/features/wallet/utils/wallet_backup_payload.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:share_plus/share_plus.dart';

/// 将选中的钱包加密后备份到 iCloud Drive / Google Drive。
///
/// 流程：
///   1. 勾选要备份的钱包
///   2. 设置备份密码（须二次确认）
///   3. 生成加密 .n42backup 文件
///   4. 通过系统分享面板保存
///      - iOS：「存储到文件」→ iCloud Drive / 本机
///      - Android：「保存到云端硬盘」等
///
/// 安全保证：
///   AES-256-CBC + PBKDF2-SHA256（60 万次）+ HMAC-SHA256 完整性校验。
///   备份文件中包含钱包恢复所需敏感字段，且仅受备份密码保护。
class ExportCloudBackup extends ConsumerStatefulWidget {
  const ExportCloudBackup({super.key});

  @override
  ConsumerState<ExportCloudBackup> createState() => _ExportCloudBackupState();
}

class _ExportCloudBackupState extends ConsumerState<ExportCloudBackup> {
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  final Set<int> _selectedIndexes = {};
  Load _load = Load.finish;
  String _error = '';

  List<WalletInfo> get _wallets => ref.read(wapBridgeProvider).walletInfoList;

  @override
  void initState() {
    super.initState();
    // 默认全选
    _selectedIndexes.addAll(List.generate(_wallets.length, (i) => i));
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  // ── 导出 ──────────────────────────────────────────────────

  Future<void> _export() async {
    if (_load == Load.loading) return;
    setState(() => _error = '');

    if (_selectedIndexes.isEmpty) {
      ToastUtils.show(S.of(context).g_ui_backup_select_wallet);
      return;
    }

    final password = _passwordController.text;
    if (password.length < 8) {
      setState(() => _error = S.of(context).g_ui_backup_password_min);
      return;
    }
    if (password != _confirmController.text) {
      setState(() => _error = S.of(context).g_ui_password_mismatch);
      return;
    }

    setState(() => _load = Load.loading);

    try {
      final wallets = _wallets;
      final selected = _selectedIndexes
          .where((i) => i >= 0 && i < wallets.length)
          .map((i) => wallets[i])
          .toList();

      if (selected.isEmpty) {
        setState(() => _error = S.of(context).g_ui_backup_no_selection);
        return;
      }

      final payload = selected.map(walletInfoToBackupPayload).toList();

      final encrypted = await WalletBackupCrypto.encrypt(payload, password);

      if (!mounted) return;

      final bytes = Uint8List.fromList(utf8.encode(encrypted));
      final ts = DateTime.now().millisecondsSinceEpoch;
      final fileName = 'n42wallet_backup_$ts.n42backup';

      await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile.fromData(
              bytes,
              name: fileName,
              mimeType: 'application/octet-stream',
            ),
          ],
          subject: S.of(context).g_ui_backup_share_subject,
        ),
      );
    } on WalletBackupException {
      if (!mounted) return;
      setState(() => _error = S.of(context).g_ui_backup_export_failed);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = S.of(context).g_ui_backup_export_failed);
    } finally {
      if (mounted) setState(() => _load = Load.finish);
    }
  }

  // ── Build ─────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final wallets = _wallets;
    return WalletFlowPage(
      appBar: AppBarWidget(text: s.g_ui_backup_export),
      actions: [
        AppButton(
          label: s.g_ui_backup_create_save,
          onPressed: _export,
          loading: _load == Load.loading,
        ),
      ],
      children: [
        WalletNotice(s.g_ui_backup_warning, tone: WalletNoticeTone.warning),
        SizedBox(height: AppSpacing.space12),
        if (wallets.isEmpty)
          AppEmptyState(
            icon: Icons.account_balance_wallet_outlined,
            title: s.g_key_132,
          )
        else
          WalletRowGroup(
            label: s.g_ui_backup_select_wallets,
            children: [
              for (final (i, wallet) in wallets.indexed) _walletTile(wallet, i),
            ],
          ),
        SizedBox(height: AppSpacing.space12),
        WalletFormField(
          label: s.g_ui_backup_password,
          hint: s.g_ui_backup_password_hint,
          secret: true,
          controller: _passwordController,
        ),
        SizedBox(height: AppSpacing.space6),
        WalletFormField(
          label: s.g_ui_confirm_password,
          hint: s.g_ui_backup_password_repeat,
          secret: true,
          controller: _confirmController,
        ),
        if (_error.isNotEmpty) ...[
          SizedBox(height: AppSpacing.space8),
          WalletNotice(_error, tone: WalletNoticeTone.danger),
        ],
      ],
    );
  }

  void _toggleSelection(int index) {
    setState(() {
      _selectedIndexes.contains(index)
          ? _selectedIndexes.remove(index)
          : _selectedIndexes.add(index);
    });
  }

  Widget _walletTile(WalletInfo wallet, int index) {
    final (icon, kind) = walletKind(context, wallet);
    return MergeSemantics(
      child: WalletRow(
        leading: WalletRowIcon(icon),
        title: wallet.walletName ?? S.of(context).g_ui_wallet_number(index + 1),
        subtitle: kind,
        trailing: Checkbox(
          value: _selectedIndexes.contains(index),
          onChanged: (_) => _toggleSelection(index),
        ),
        onTap: () => _toggleSelection(index),
      ),
    );
  }
}
