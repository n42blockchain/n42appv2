// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

part of 'hardware_wallet_page.dart';

/// 业务逻辑扩展
///
/// 包含导航、设备连接、应用检查、删除对话框等交互逻辑。
extension _HardwareWalletPageLogic on _HardwareWalletPageState {
  // ==================== Navigation ====================

  void _navigateToLedgerScan(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DeviceScanPage(provider: _provider),
      ),
    );
  }

  void _navigateToTrezorConnect(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TrezorConnectPage(provider: _provider),
      ),
    );
  }

  void _navigateToKeystonePair(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => KeystonePairPage(
          onPaired: (xpub, fingerprint) async {
            final accountInfo = KeystoneAccountInfo(
              xpub: xpub,
              masterFingerprint: fingerprint,
              deviceName: 'Keystone',
            );
            await _provider.registerKeystone(accountInfo);
            if (context.mounted) {
              Navigator.pop(context);
              // 配对成功，提示用户
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(S.of(context).g_ui_keystone_paired),
                  backgroundColor: AppColorTokens.of(context).success,
                ),
              );
            }
          },
        ),
      ),
    );
  }

  void _navigateToAccounts(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HardwareWalletAccountsPage(provider: _provider),
      ),
    );
  }

  // ==================== App check ====================

  Future<void> _checkCurrentApp(
    BuildContext context,
    HardwareWalletProvider provider,
  ) async {
    final s = S.of(context);
    final app = await provider.getCurrentApp();
    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          app != null
              ? s.g_key_hw_current_app_label(app.name)
              : s.g_key_hw_no_app_open,
        ),
        backgroundColor: app != null
            ? AppColorTokens.of(context).success
            : AppColorTokens.of(context).warning,
      ),
    );
  }

  // ==================== Connect saved device ====================

  Future<void> _connectSavedDevice(
    BuildContext context,
    S s,
    HardwareWalletProvider provider,
    HardwareWalletDevice device,
  ) async {
    if (device.isKeystone) {
      // Keystone 是气隙设备，直接激活无需物理连接
      await provider.reconnectDevice(device);
      return;
    }

    if (device.isTrezor) {
      // 导航到 Trezor 连接页
      if (!context.mounted) return;
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => TrezorConnectPage(provider: provider),
        ),
      );
      return;
    }

    // Ledger BLE 重连
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog.adaptive(
        content: SingleChildScrollView(
          child: Row(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(width: 20),
              Expanded(child: Text(s.g_key_hw_connecting)),
            ],
          ),
        ),
      ),
    );

    final success = await provider.reconnectDevice(device);

    if (!context.mounted) return;
    Navigator.pop(context); // 关闭 loading 对话框

    if (!success && provider.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.errorMessage!),
          backgroundColor: AppColorTokens.of(context).danger,
        ),
      );
    }
  }

  // ==================== Delete dialog ====================

  void _showDeleteDialog(
    BuildContext context,
    S s,
    HardwareWalletProvider provider,
    HardwareWalletDevice device,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AppDialog(
        title: s.g_key_hw_remove_device,
        message: s.g_key_hw_remove_device_confirm(device.name),
        cancelText: s.g_key_79,
        confirmText: s.g_key_hw_remove,
        danger: true,
        onCancel: () => Navigator.pop(ctx),
        onConfirm: () {
          provider.removeDevice(device.id);
          Navigator.pop(ctx);
        },
      ),
    );
  }

  // ==================== Supported devices info ====================

  Widget _buildSupportedDevicesInfo(BuildContext context, S s) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(s.g_key_hw_supported_devices),
        SectionGroup(
          children: [
            _buildDeviceGroup(context, Icons.bluetooth, 'Bluetooth', const [
              'Ledger Nano X',
              'Ledger Nano S Plus',
              'Ledger Stax',
            ]),
            _buildDeviceGroup(context, Icons.usb, 'USB', const [
              'Trezor Model T',
              'Trezor One',
            ]),
            _buildDeviceGroup(context, Icons.qr_code, 'QR (Air-gap)', const [
              'Keystone Essential',
              'Keystone Pro',
            ]),
          ],
        ),
        SizedBox(height: AppSpacing.space6),
        SectionNote(s.g_key_hw_ble_hint),
      ],
    );
  }

  Widget _buildDeviceGroup(
    BuildContext context,
    IconData icon,
    String connection,
    List<String> names,
  ) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space6,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionIcon(icon, tone: c.textSecondary),
          SizedBox(width: AppSpacing.space6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final name in names)
                  Text(
                    name,
                    style: AppTypography.subheadline.copyWith(
                      color: c.textPrimary,
                    ),
                  ),
                Text(
                  connection,
                  style: AppTypography.footnote.copyWith(
                    color: c.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
