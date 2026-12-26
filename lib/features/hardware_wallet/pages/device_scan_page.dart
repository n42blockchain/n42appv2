import 'package:n42_wallet/generated/l10n.dart';
// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:async';

import 'package:flutter/material.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/hardware_wallet/models/hardware_wallet_models.dart';
import 'package:n42_wallet/features/hardware_wallet/provider/hardware_wallet_provider.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

/// 设备扫描页面
class DeviceScanPage extends StatefulWidget {
  final HardwareWalletProvider provider;
  const DeviceScanPage({super.key, required this.provider});

  @override
  State<DeviceScanPage> createState() => _DeviceScanPageState();
}

class _DeviceScanPageState extends State<DeviceScanPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  String? _connectingId;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    widget.provider.addListener(_syncAnimation);

    // 开始扫描
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _startScan();
    });
  }

  @override
  void dispose() {
    widget.provider.removeListener(_syncAnimation);
    // Bluetooth must not keep scanning once the page is gone.
    if (widget.provider.isScanning) unawaited(widget.provider.stopScan());
    _animationController.dispose();
    super.dispose();
  }

  void _syncAnimation() {
    if (!mounted) return;
    final animate =
        widget.provider.isScanning && !MediaQuery.disableAnimationsOf(context);
    if (!animate) {
      _animationController.stop();
    } else if (!_animationController.isAnimating) {
      _animationController.repeat();
    }
  }

  Future<void> _startScan() async {
    final provider = widget.provider;

    // 检查蓝牙权限
    final hasPermission = await provider.requestPermissions();
    if (!mounted) return;
    if (!hasPermission) {
      _showPermissionDialog();
      return;
    }

    // 检查蓝牙是否可用
    final isAvailable = await provider.checkBluetoothAvailable();
    if (!mounted) return;
    if (!isAvailable) {
      _showBluetoothDisabledDialog();
      return;
    }

    await provider.startScan();
  }

  void _stopScan() => widget.provider.stopScan();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_hw_connect_new_device),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: widget.provider,
          builder: (context, _) {
            final provider = widget.provider;
            return Column(
              children: [
                // 扫描动画区域
                _buildScanAnimation(context, provider),

                // 设备列表
                Expanded(child: _buildDeviceList(context, provider)),

                // 底部按钮
                _buildBottomActions(context, provider),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildScanAnimation(
    BuildContext context,
    HardwareWalletProvider provider,
  ) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final isScanning = provider.isScanning;

    return Padding(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        children: [
          RepaintBoundary(
            child: CustomPaint(
              painter: isScanning
                  ? _RipplePainter(_animationController, c.brand)
                  : null,
              child: SizedBox.square(
                dimension: 144,
                child: Center(
                  child: SectionIcon(
                    isScanning ? Icons.bluetooth_searching : Icons.bluetooth,
                    size: 72,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: AppSpacing.space6),
          Text(
            isScanning ? s.g_ui3_hw_searching : s.g_ui3_hw_search_complete,
            style: AppTypography.titleLg.copyWith(color: c.textPrimary),
          ),
          SizedBox(height: AppSpacing.space2),
          Text(
            isScanning
                ? s.g_key_hw_ble_hint
                : s.g_ui3_hw_devices_found(provider.discoveredDevices.length),
            style: AppTypography.subheadline.copyWith(color: c.textSecondary),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceList(
    BuildContext context,
    HardwareWalletProvider provider,
  ) {
    final devices = provider.discoveredDevices;

    if (devices.isEmpty) {
      final error = provider.errorMessage;
      return SingleChildScrollView(
        padding: AppSpacing.pageHorizontal,
        child: error == null && provider.isScanning
            ? const SectionSkeleton(rows: 2)
            : AppEmptyState(
                icon: error == null
                    ? Icons.bluetooth_disabled
                    : Icons.error_outline,
                title: error ?? S.of(context).g_ui3_hw_no_devices,
              ),
      );
    }

    return SingleChildScrollView(
      padding: AppSpacing.pageHorizontal,
      child: SectionGroup(
        children: [
          for (final device in devices)
            _buildDeviceItem(context, provider, device),
        ],
      ),
    );
  }

  Widget _buildDeviceItem(
    BuildContext context,
    HardwareWalletProvider provider,
    BluetoothDeviceInfo device,
  ) {
    final c = AppColorTokens.of(context);
    final isConnecting =
        provider.connectionState == HardwareWalletConnectionState.connecting;

    return SectionRow(
      icon: Icons.bluetooth,
      title: device.name,
      subtitle: device.isLedger
          ? S.of(context).g_ui3_hw_ledger_device
          : S.of(context).g_ui3_unknown,
      onTap: isConnecting
          ? null
          : () => _connectDevice(context, provider, device),
      trailing: isConnecting && _connectingId == device.id
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: 2,
              children: [
                for (var i = 0; i < 4; i++)
                  Container(
                    width: 4,
                    height: 6.0 + i * 4,
                    decoration: BoxDecoration(
                      color: i < device.signalStrength
                          ? c.brandOnTint
                          : c.border,
                      borderRadius: AppRadius.brSm,
                    ),
                  ),
              ],
            ),
    );
  }

  Widget _buildBottomActions(
    BuildContext context,
    HardwareWalletProvider provider,
  ) {
    return PageActionBar(
      child: AppButton(
        label: provider.isScanning
            ? S.of(context).g_ui3_hw_stop_scan
            : S.of(context).g_ui3_hw_scan_again,
        variant: provider.isScanning
            ? AppButtonVariant.secondary
            : AppButtonVariant.primary,
        onPressed: provider.isScanning ? _stopScan : _startScan,
      ),
    );
  }

  Future<void> _connectDevice(
    BuildContext context,
    HardwareWalletProvider provider,
    BluetoothDeviceInfo device,
  ) async {
    _stopScan();
    _connectingId = device.id;

    final success = await provider.connectDevice(device);

    if (!context.mounted) return;

    if (success) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(S.of(context).g_ui_device_connected(device.name)),
          backgroundColor: AppColorTokens.of(context).success,
        ),
      );
    } else if (provider.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.errorMessage!),
          backgroundColor: AppColorTokens.of(context).danger,
        ),
      );
    }
  }

  void _showPermissionDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AppDialog(
        title: S.of(context).g_ui3_hw_bt_permission_title,
        message: S.of(context).g_ui3_hw_bt_permission_message,
        cancelText: S.of(context).g_key_79,
        confirmText: S.of(context).g_swap_key_6,
        onCancel: () => Navigator.pop(ctx),
        onConfirm: () {
          Navigator.pop(ctx);
          _startScan();
        },
      ),
    );
  }

  void _showBluetoothDisabledDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AppDialog(
        title: S.of(context).g_ui3_hw_bt_disabled_title,
        message: S.of(context).g_ui3_hw_bt_disabled_message,
        confirmText: S.of(context).g_key_78,
        onConfirm: () => Navigator.pop(ctx),
      ),
    );
  }
}

/// Rings that travel outwards while a scan is running.
class _RipplePainter extends CustomPainter {
  _RipplePainter(this.progress, this.color) : super(repaint: progress);

  final Animation<double> progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < 3; i++) {
      final value = (progress.value + i / 3) % 1.0;
      canvas.drawCircle(
        size.center(Offset.zero),
        36 + value * 36,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = color.withValues(alpha: 1 - value),
      );
    }
  }

  @override
  bool shouldRepaint(_RipplePainter old) =>
      old.color != color || old.progress != progress;
}
