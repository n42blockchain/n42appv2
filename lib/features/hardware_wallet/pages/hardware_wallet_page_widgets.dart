// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

part of 'hardware_wallet_page.dart';

/// Widget 构建方法扩展
///
/// 包含连接状态卡片、已保存设备卡片、添加设备区域、支持设备信息等 UI 组件。
extension _HardwareWalletPageWidgets on _HardwareWalletPageState {
  // ==================== Connection status card ====================

  Widget _buildConnectionStatusCard(
    BuildContext context,
    S s,
    HardwareWalletProvider provider,
  ) {
    final device = provider.currentDevice;
    final c = AppColorTokens.of(context);
    if (!provider.isConnected) {
      return SectionGroup(
        children: [
          SectionRow(
            leading: SectionIcon(
              Icons.bluetooth_disabled,
              tone: c.textSecondary,
            ),
            title: s.g_key_hw_not_connected_label,
            subtitle: s.g_key_hw_not_connected,
          ),
        ],
      );
    }
    return SectionGroup(
      children: [
        SectionRow(
          leading: SectionIcon(Icons.check_circle_outline, tone: c.success),
          title: s.g_key_hw_connected,
          subtitle: device?.typeDisplayName ?? s.g_key_hw_not_connected,
        ),
        if (device != null)
          SectionRow(
            icon: Icons.account_balance_wallet_outlined,
            title: s.g_key_hw_view_accounts,
            onTap: () => _navigateToAccounts(context),
          ),
        if (device != null && !device.isKeystone)
          SectionRow(
            icon: Icons.apps,
            title: s.g_key_hw_check_app,
            onTap: () => _checkCurrentApp(context, provider),
          ),
        SectionRow(
          leading: SectionIcon(Icons.link_off, tone: c.danger),
          title: s.g_key_hw_disconnect,
          onTap: () => provider.disconnect(),
        ),
      ],
    );
  }

  // ==================== Saved device card ====================

  Widget _buildSavedDevice(
    BuildContext context,
    S s,
    HardwareWalletProvider provider,
    HardwareWalletDevice device,
  ) {
    final isConnected =
        provider.currentDevice?.id == device.id && provider.isConnected;
    final c = AppColorTokens.of(context);

    return SectionRow(
      icon: _deviceIcon(device.type),
      title: device.name,
      detail: device.typeDisplayName,
      subtitle: device.lastConnectedAt == null
          ? null
          : s.g_key_hw_last_connected(
              _formatDate(context, s, device.lastConnectedAt!),
            ),
      trailing: isConnected
          ? AppBadge(label: s.g_key_hw_connected, tone: AppBadgeTone.success)
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: s.g_connect_key1,
                  onPressed: () =>
                      _connectSavedDevice(context, s, provider, device),
                  icon: Icon(
                    _connectionIcon(device.type),
                    color: c.brandOnTint,
                  ),
                ),
                IconButton(
                  tooltip: s.g_key_hw_remove_device,
                  onPressed: () =>
                      _showDeleteDialog(context, s, provider, device),
                  icon: Icon(Icons.delete_outline, color: c.danger),
                ),
              ],
            ),
    );
  }

  IconData _deviceIcon(HardwareWalletType type) {
    switch (type) {
      case HardwareWalletType.ledgerNanoX:
      case HardwareWalletType.ledgerNanoSPlus:
      case HardwareWalletType.ledgerStax:
        return Icons.bluetooth;
      case HardwareWalletType.trezorModelT:
      case HardwareWalletType.trezorOne:
        return Icons.usb;
      case HardwareWalletType.keystoneModel:
        return Icons.qr_code;
    }
  }

  IconData _connectionIcon(HardwareWalletType type) {
    switch (type) {
      case HardwareWalletType.trezorModelT:
      case HardwareWalletType.trezorOne:
        return Icons.usb;
      case HardwareWalletType.keystoneModel:
        return Icons.qr_code_scanner;
      case HardwareWalletType.ledgerNanoX:
      case HardwareWalletType.ledgerNanoSPlus:
      case HardwareWalletType.ledgerStax:
        return Icons.bluetooth_connected;
    }
  }

  // ==================== Add device section ====================

  Widget _buildAddDeviceSection(BuildContext context, S s) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(s.g_key_hw_connect_new_device),
        SectionGroup(
          children: [
            SectionRow(
              icon: Icons.bluetooth,
              title: s.g_key_hw_connect_new_ledger,
              onTap: () => _navigateToLedgerScan(context),
            ),
            SectionRow(
              icon: Icons.usb,
              title: s.g_key_hw_connect_new_trezor,
              onTap: () => _navigateToTrezorConnect(context),
            ),
            SectionRow(
              icon: Icons.qr_code_scanner,
              title: s.g_key_hw_connect_new_keystone,
              onTap: () => _navigateToKeystonePair(context),
            ),
          ],
        ),
      ],
    );
  }
}
