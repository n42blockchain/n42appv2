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
    final isConnected = provider.isConnected;
    final device = provider.currentDevice;
    final itemBgColor = _themeColor(context, AppThemeKeys.itemBgColor);
    final subtitleColor = _themeColor(
      context,
      AppThemeKeys.itemSubtitleTextColor,
    );
    final mainTextColor = _themeColor(context, AppThemeKeys.mainTextColor);
    final c = AppColorTokens.of(context);
    final successColor = c.success;

    return Container(
      padding: EdgeInsets.all(AppSpacing.space6),
      decoration: BoxDecoration(
        color: isConnected ? successColor : itemBgColor,
        borderRadius: AppRadius.brXl,
        border: isConnected ? null : Border.all(color: c.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Status icon in a tinted round badge — reads as a state, not a
              // bare glyph floating next to text.
              Container(
                width: ScreenUtil().setWidth(64),
                height: ScreenUtil().setWidth(64),
                decoration: BoxDecoration(
                  color: isConnected ? Colors.white24 : c.brandSubtle,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    _statusIcon(isConnected, device),
                    color: isConnected ? Colors.white : c.brand,
                    size: ScreenUtil().setWidth(34),
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isConnected
                          ? s.g_key_hw_connected
                          : s.g_key_hw_not_connected_label,
                      style: AppTypography.headline.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isConnected ? Colors.white : mainTextColor,
                      ),
                    ),
                    SizedBox(height: AppSpacing.space2),
                    Text(
                      isConnected && device != null
                          ? device.typeDisplayName
                          : s.g_key_hw_not_connected,
                      style: AppTypography.bodySm.copyWith(
                        color: isConnected ? Colors.white70 : subtitleColor,
                      ),
                    ),
                  ],
                ),
              ),
              if (isConnected)
                ElevatedButton(
                  onPressed: () => provider.disconnect(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white24,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.space4,
                      vertical: AppSpacing.space4,
                    ),
                    shape: RoundedRectangleBorder(borderRadius: AppRadius.brSm),
                  ),
                  child: Text(s.g_key_hw_disconnect),
                ),
            ],
          ),

          // 已连接设备的操作按钮
          if (isConnected && device != null) ...[
            SizedBox(height: AppSpacing.space4),
            const Divider(color: Colors.white24),
            SizedBox(height: AppSpacing.space4),
            Row(
              children: [
                Expanded(
                  child: _buildActionButton(
                    context,
                    s.g_key_hw_view_accounts,
                    Icons.account_balance_wallet,
                    () => _navigateToAccounts(context),
                  ),
                ),
                if (!device.isKeystone) ...[
                  SizedBox(width: AppSpacing.space4),
                  Expanded(
                    child: _buildActionButton(
                      context,
                      s.g_key_hw_check_app,
                      Icons.apps,
                      () => _checkCurrentApp(context, provider),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }

  IconData _statusIcon(bool isConnected, HardwareWalletDevice? device) {
    if (isConnected) return Icons.check_circle;
    if (device?.isKeystone ?? false) return Icons.qr_code;
    return Icons.bluetooth_disabled;
  }

  Widget _buildActionButton(
    BuildContext context,
    String label,
    IconData icon,
    VoidCallback onTap,
  ) {
    // 44pt hit area (with ripple) around the unchanged ~30pt pill.
    return AppTapArea(
      onTap: onTap,
      borderRadius: AppRadius.brSm,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space4,
        ),
        decoration: BoxDecoration(
          color: Colors.white24,
          borderRadius: AppRadius.brSm,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: ScreenUtil().setWidth(28)),
            SizedBox(width: AppSpacing.space2),
            Flexible(
              child: Text(
                label,
                style: AppTypography.caption.copyWith(color: Colors.white),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== Saved device card ====================

  Widget _buildSavedDeviceCard(
    BuildContext context,
    S s,
    HardwareWalletProvider provider,
    HardwareWalletDevice device,
  ) {
    final isCurrentDevice = provider.currentDevice?.id == device.id;
    final isConnected = isCurrentDevice && provider.isConnected;
    final blueColor = _themeColor(context, AppThemeKeys.mainBlueColor);
    final mainTextColor = _themeColor(context, AppThemeKeys.mainTextColor);
    final subtitleColor = _themeColor(
      context,
      AppThemeKeys.itemSubtitleTextColor,
    );

    return Container(
      margin: EdgeInsets.only(bottom: ScreenUtil().setWidth(12)),
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        color: _themeColor(context, AppThemeKeys.itemBgColor),
        borderRadius: AppRadius.brMd,
        border: isConnected
            ? Border.all(color: AppColorTokens.of(context).success, width: 2)
            : null,
      ),
      child: Row(
        children: [
          // 设备图标
          Container(
            width: ScreenUtil().setWidth(56),
            height: ScreenUtil().setWidth(56),
            decoration: BoxDecoration(
              color: blueColor.withAlpha(30),
              borderRadius: AppRadius.brMd,
            ),
            child: Center(
              child: Icon(
                _deviceIcon(device.type),
                color: blueColor,
                size: ScreenUtil().setWidth(32),
              ),
            ),
          ),

          SizedBox(width: AppSpacing.space4),

          // 设备信息
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        device.name,
                        style: AppTypography.body.copyWith(
                          fontWeight: FontWeight.w600,
                          color: mainTextColor,
                        ),
                      ),
                    ),
                    if (isConnected)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.space2,
                          vertical: AppSpacing.space2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColorTokens.of(context).success
                              .withAlpha(30),
                          borderRadius: AppRadius.brSm,
                        ),
                        child: Text(
                          s.g_key_hw_connected,
                          style: AppTypography.captionSm.copyWith(
                            color: AppColorTokens.of(context).success,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
                SizedBox(height: AppSpacing.space2),
                Text(
                  device.typeDisplayName,
                  style: AppTypography.caption.copyWith(color: subtitleColor),
                ),
                if (device.lastConnectedAt != null) ...[
                  SizedBox(height: AppSpacing.space2),
                  Text(
                    s.g_key_hw_last_connected(
                      _formatDate(context, s, device.lastConnectedAt!),
                    ),
                    style: AppTypography.caption.copyWith(color: subtitleColor),
                  ),
                ],
              ],
            ),
          ),

          // 操作按钮（未连接时显示）
          if (!isConnected) ...[
            IconButton(
              tooltip: s.g_connect_key1,
              onPressed: () =>
                  _connectSavedDevice(context, s, provider, device),
              icon: Icon(_connectionIcon(device.type), color: blueColor),
            ),
            IconButton(
              tooltip: s.g_key_hw_remove_device,
              onPressed: () => _showDeleteDialog(context, s, provider, device),
              icon: Icon(
                Icons.delete_outline,
                color: AppColorTokens.of(context).danger,
              ),
            ),
          ],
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
        _buildSectionTitle(context, s.g_key_hw_connect_new_device),
        SizedBox(height: AppSpacing.space4),
        _buildConnectOption(
          context,
          icon: Icons.bluetooth,
          label: s.g_key_hw_connect_new_ledger,
          onTap: () => _navigateToLedgerScan(context),
        ),
        SizedBox(height: AppSpacing.space2),
        _buildConnectOption(
          context,
          icon: Icons.usb,
          label: s.g_key_hw_connect_new_trezor,
          onTap: () => _navigateToTrezorConnect(context),
        ),
        SizedBox(height: AppSpacing.space2),
        _buildConnectOption(
          context,
          icon: Icons.qr_code_scanner,
          label: s.g_key_hw_connect_new_keystone,
          onTap: () => _navigateToKeystonePair(context),
        ),
      ],
    );
  }

  Widget _buildConnectOption(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    final c = AppColorTokens.of(context);

    return Material(
      // Fill on the Material so the ripple is not hidden under it.
      color: c.bgSurface,
      borderRadius: AppRadius.brLg,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.brLg,
        child: Container(
          // Row grows to a full 44pt+ touch target.
          constraints: BoxConstraints(minHeight: AppTouch.target),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.space4,
            vertical: AppSpacing.space4,
          ),
          child: Row(
            children: [
              // Tinted square badge gives each connection method its own
              // visual anchor instead of a thin outlined form row.
              Container(
                width: ScreenUtil().setWidth(48),
                height: ScreenUtil().setWidth(48),
                decoration: BoxDecoration(
                  color: c.brandSubtle,
                  borderRadius: AppRadius.brMd,
                ),
                child: Center(
                  child: Icon(
                    icon,
                    color: c.brand,
                    size: ScreenUtil().setWidth(26),
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Text(
                  label,
                  style: AppTypography.bodyStrong.copyWith(
                    color: c.textPrimary,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: c.textTertiary,
                size: ScreenUtil().setWidth(28),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==================== Theme helper ====================

  Color _themeColor(BuildContext context, AppThemeKeys key) {
    return AppThemeUtils.getColorByKey(context, key.name);
  }
}
