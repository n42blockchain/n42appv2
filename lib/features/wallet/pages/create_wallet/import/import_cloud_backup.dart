import 'package:n42_wallet/generated/l10n.dart';

import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider, Consumer;

import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/features/wallet/utils/wallet_backup_crypto.dart';
import 'package:n42_wallet/features/wallet/utils/wallet_backup_payload.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/container_widget.dart';

/// 从 iCloud Drive / Google Drive 加密备份文件导入钱包。
///
/// 流程：
///   1. 通过系统文件选择器选取 .n42backup 文件
///      （iOS 自动支持 iCloud Drive；Android 自动支持 Google Drive）
///   2. 输入备份密码
///   3. 解密并批量恢复钱包
class ImportCloudBackup extends ConsumerStatefulWidget {
  const ImportCloudBackup({super.key});

  @override
  ConsumerState<ImportCloudBackup> createState() => _ImportCloudBackupState();
}

class _ImportCloudBackupState extends ConsumerState<ImportCloudBackup> {
  final _passwordController = TextEditingController();

  String? _selectedFileName;
  String? _backupContent;
  Load _load = Load.finish;
  String _error = '';

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  // ── 选择文件 ──────────────────────────────────────────────

  Future<void> _pickFile() async {
    setState(() => _error = '');

    List<PlatformFile> files;
    try {
      files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: const ['n42backup', 'json'],
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = S.of(context).g_ui_file_picker_failed);
      return;
    }

    if (!mounted || files.isEmpty) return;

    final file = files.first;
    final path = file.path;
    if (path == null) {
      if (!mounted) return;
      setState(() => _error = S.of(context).g_ui_backup_file_access);
      return;
    }

    try {
      final selected = File(path);
      if (await selected.length() > WalletBackupCrypto.maxBackupCharacters) {
        if (mounted) {
          setState(() => _error = S.of(context).g_ui_backup_invalid_file);
        }
        return;
      }
      final content = await selected.readAsString();
      if (!mounted) return;
      // 快速格式验证（不解密）
      final decoded = jsonDecode(content);
      if (decoded is! Map || decoded['app'] != 'N42Wallet') {
        setState(() => _error = S.of(context).g_ui_backup_invalid_file);
        return;
      }
      setState(() {
        _selectedFileName = file.name;
        _backupContent = content;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = S.of(context).g_ui_file_read_failed);
    }
  }

  // ── 导入 ──────────────────────────────────────────────────

  bool _walletAlreadyExists(dynamic wap, WalletInfo info) {
    if (info.watchOnly) {
      return wap.walletInfoLsit.any(
        (wallet) =>
            wallet.watchOnly &&
            wallet.watchAddress.toLowerCase() ==
                info.watchAddress.toLowerCase(),
      );
    }
    if (info.privateKey != null && info.privateKey!.isNotEmpty) {
      return wap.findWallet(pk: info.privateKey!) != null;
    }
    if (info.mnemonic != null && info.mnemonic!.isNotEmpty) {
      return wap.findWallet(mnemonic: info.mnemonic!) != null;
    }
    return false;
  }

  Future<void> _import() async {
    if (_load == Load.loading) return;
    var completedWithExit = false;
    final wap = ref.read(wapBridgeProvider);
    final owner = wap.userUUID;
    bool ownsRestore() =>
        mounted &&
        identical(ref.read(wapBridgeProvider), wap) &&
        wap.userUUID == owner;
    if (_backupContent == null) {
      ToastUtils.show(S.of(context).g_ui_backup_select_file_first);
      return;
    }
    final password = _passwordController.text;
    if (password.isEmpty) {
      ToastUtils.show(S.of(context).g_ui_backup_enter_password);
      return;
    }

    setState(() {
      _load = Load.loading;
      _error = '';
    });

    try {
      final wallets = await WalletBackupCrypto.decrypt(
        _backupContent!,
        password,
      );
      if (!mounted) return;
      if (!ownsRestore()) throw StateError('Restore account changed');

      if (wallets.isEmpty) {
        setState(() => _error = S.of(context).g_ui_backup_empty);
        return;
      }

      int imported = 0;
      int skipped = 0;
      for (final w in wallets) {
        if (!ownsRestore()) throw StateError('Restore account changed');
        try {
          final info = walletInfoFromBackupPayload(
            Map<String, dynamic>.from(w),
            userUUID: owner,
          );
          if (_walletAlreadyExists(wap, info)) {
            skipped++;
            continue;
          }
          await wap.addWalletInfo(info);
          if (!mounted) return;
          if (!ownsRestore()) throw StateError('Restore account changed');
          imported++;
        } catch (e) {
          if (!ownsRestore()) rethrow;
          skipped++;
          AppLogger.w('ImportCloudBackup', 'skipping wallet payload: $e');
        }
      }

      if (imported == 0) {
        setState(() {
          _error = skipped > 0
              ? S.of(context).g_ui_backup_restore_none
              : S.of(context).g_ui_backup_empty;
        });
        return;
      }

      if (!mounted) return;
      final msg = S.of(context).g_ui_backup_import_result(imported, skipped);
      ToastUtils.show(msg);
      completedWithExit = true;
      Navigator.of(context).pop(true);
    } on WalletBackupException {
      if (!mounted) return;
      setState(() => _error = S.of(context).g_ui_backup_import_failed);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = S.of(context).g_ui_backup_import_failed);
    } finally {
      if (mounted && !completedWithExit) {
        setState(() => _load = Load.finish);
      }
    }
  }

  Color _color(AppThemeKeys key) => AppColorTokens.resolve(context, key.name);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_ui_backup_import),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(child: _buildBody()),
            Positioned(bottom: 0, left: 0, right: 0, child: _buildBottomBar()),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: 10.0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).g_ui_backup_restore_hint,
            style: AppTypography.body.copyWith(
              color: _color(AppThemeKeys.itemSubtitleTextColor),
            ),
          ),
          SizedBox(height: 20.0),

          _label(S.of(context).g_ui_backup_file),
          SizedBox(height: AppSpacing.space4),
          containerStyle1(
            context,
            padding: EdgeInsets.symmetric(horizontal: 10.0, vertical: 10.0),
            margin: EdgeInsets.only(bottom: AppSpacing.space8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _selectedFileName ?? S.of(context).g_ui_backup_no_file,
                    style: AppTypography.body.copyWith(
                      color: _color(
                        _selectedFileName != null
                            ? AppThemeKeys.mainTextColor
                            : AppThemeKeys.itemSubtitleTextColor,
                      ),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                _chip(S.of(context).g_key_dex_select_token, onTap: _pickFile),
              ],
            ),
            onTap: _pickFile,
          ),

          _label(S.of(context).g_ui_backup_password),
          containerStyle1(
            context,
            height: 60.0,
            padding: EdgeInsets.symmetric(horizontal: 10.0),
            margin: EdgeInsets.symmetric(vertical: 10.0),
            child: AppTextField(
              variant: AppTextFieldVariant.password,
              obscure: true,
              passwordToggle: true,
              hint: S.of(context).g_ui_backup_restore_password_hint,
              controller: _passwordController,
              maxLines: 1,
              style: AppTypography.bodySm.copyWith(
                color: _color(AppThemeKeys.mainTextColor),
              ),
            ),
          ),

          if (_error.isNotEmpty) ...[
            Container(
              padding: EdgeInsets.all(10.0),
              decoration: BoxDecoration(
                color: _color(AppThemeKeys.errorBgColor),
                borderRadius: BorderRadius.circular(AppSpacing.space2),
              ),
              child: Text(
                _error,
                style: AppTypography.bodySm.copyWith(
                  color: _color(AppThemeKeys.errorTextColor),
                ),
              ),
            ),
            SizedBox(height: AppSpacing.space4),
          ],

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.shield_outlined,
                size: AppSpacing.space8,
                color: _color(AppThemeKeys.mainBlueColor),
              ),
              SizedBox(width: 6.0),
              Expanded(
                child: Text(
                  S.of(context).g_ui_backup_encryption_hint,
                  style: AppTypography.caption.copyWith(
                    color: _color(AppThemeKeys.itemSubtitleTextColor),
                  ),
                ),
              ),
            ],
          ),

          // Room for the bottom bar: 48pt button + padding.
          SizedBox(height: kMinInteractiveDimension + 30.0),
        ],
      ),
    );
  }

  Widget _label(String text) => Text(
    text,
    style: AppTypography.headline.copyWith(
      color: _color(AppThemeKeys.mainTextColor),
      fontWeight: FontWeight.w600,
    ),
  );

  Widget _chip(String text, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space6,
          vertical: 6.0,
        ),
        decoration: BoxDecoration(
          color: AppColorTokens.of(context).brandFill,
          borderRadius: AppRadius.brMd,
        ),
        child: Text(
          text,
          style: AppTypography.bodySm.copyWith(
            color: AppColorTokens.of(context).onBrandFill,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    final bool isLoading = _load == Load.loading;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Divider(height: 0.5),
        // No fixed height: a 148px box clamped the button to 38pt at 320pt.
        Container(
          padding: EdgeInsets.all(AppSpacing.space8),
          width: double.infinity,
          color: _color(AppThemeKeys.backGroundColor),
          child: AppButton(
            label: S.of(context).g_ui_backup_import_wallets,
            onPressed: () => _import(),
            loading: isLoading,
          ),
        ),
      ],
    );
  }
}
