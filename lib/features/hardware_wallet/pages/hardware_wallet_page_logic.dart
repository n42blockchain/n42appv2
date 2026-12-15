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
      builder: (ctx) => AlertDialog.adaptive(
        title: Text(s.g_key_hw_remove_device),
        content: SingleChildScrollView(
          child: Text(s.g_key_hw_remove_device_confirm(device.name)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(s.g_key_79),
          ),
          TextButton(
            onPressed: () {
              provider.removeDevice(device.id);
              Navigator.pop(ctx);
            },
            child: Text(
              s.g_key_hw_remove,
              style: TextStyle(color: AppColorTokens.of(context).danger),
            ),
          ),
        ],
      ),
    );
  }

  // ==================== Supported devices info ====================

  Widget _buildSupportedDevicesInfo(BuildContext context, S s) {
    final c = AppColorTokens.of(context);
    return Container(
      padding: EdgeInsets.all(AppSpacing.space6),
      decoration: BoxDecoration(
        color: c.bgSurface,
        borderRadius: AppRadius.brXl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.devices_other,
                color: c.brand,
                size: ScreenUtil().setWidth(32),
              ),
              SizedBox(width: AppSpacing.space4),
              Text(
                s.g_key_hw_supported_devices,
                style: AppTypography.headline.copyWith(
                  fontWeight: FontWeight.w600,
                  color: c.textPrimary,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space6),
          // Group devices by brand so the list scans instead of reading as a
          // flat table.
          _buildDeviceGroup(
            context,
            icon: Icons.bluetooth,
            brand: 'Ledger',
            devices: const [
              ('Ledger Nano X', 'Bluetooth'),
              ('Ledger Nano S Plus', 'Bluetooth'),
              ('Ledger Stax', 'Bluetooth'),
            ],
          ),
          SizedBox(height: AppSpacing.space4),
          _buildDeviceGroup(
            context,
            icon: Icons.usb,
            brand: 'Trezor',
            devices: const [('Trezor Model T', 'USB'), ('Trezor One', 'USB')],
          ),
          SizedBox(height: AppSpacing.space4),
          _buildDeviceGroup(
            context,
            icon: Icons.qr_code,
            brand: 'Keystone',
            devices: const [
              ('Keystone Essential', 'QR (Air-gap)'),
              ('Keystone Pro', 'QR (Air-gap)'),
            ],
          ),
          SizedBox(height: AppSpacing.space6),
          // Hint as a subtle info strip rather than loose grey text.
          Container(
            padding: EdgeInsets.all(AppSpacing.space4),
            decoration: BoxDecoration(
              color: c.brandSubtle,
              borderRadius: AppRadius.brMd,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline,
                  color: c.brand,
                  size: ScreenUtil().setWidth(28),
                ),
                SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: Text(
                    s.g_key_hw_ble_hint,
                    style: AppTypography.caption.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceGroup(
    BuildContext context, {
    required IconData icon,
    required String brand,
    required List<(String, String)> devices,
  }) {
    final c = AppColorTokens.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(icon, color: c.brand, size: ScreenUtil().setWidth(28)),
            SizedBox(width: AppSpacing.space2),
            Text(
              brand,
              style: AppTypography.caption.copyWith(
                fontWeight: FontWeight.w700,
                color: c.brand,
              ),
            ),
          ],
        ),
        SizedBox(height: AppSpacing.space2),
        ...devices.map(
          (device) => _buildDeviceInfoRow(context, device.$1, device.$2),
        ),
      ],
    );
  }

  Widget _buildDeviceInfoRow(
    BuildContext context,
    String name,
    String connection,
  ) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space2),
      child: Row(
        children: [
          Icon(
            Icons.check_circle,
            color: c.success,
            size: ScreenUtil().setWidth(24),
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              name,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.bodySm.copyWith(color: c.textPrimary),
            ),
          ),
          SizedBox(width: AppSpacing.space2),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space2,
              vertical: AppSpacing.space2,
            ),
            decoration: BoxDecoration(
              color: c.brandSubtle,
              borderRadius: AppRadius.brSm,
            ),
            child: Text(
              connection,
              style: AppTypography.caption.copyWith(color: c.brand),
            ),
          ),
        ],
      ),
    );
  }
}
