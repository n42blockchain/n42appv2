// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/hardware_wallet/models/hardware_wallet_models.dart';
import 'package:n42_wallet/features/hardware_wallet/pages/device_scan_page.dart';
import 'package:n42_wallet/features/hardware_wallet/pages/hardware_wallet_accounts_page.dart';
import 'package:n42_wallet/features/hardware_wallet/pages/keystone_sign_page.dart';
import 'package:n42_wallet/features/hardware_wallet/pages/trezor_connect_page.dart';
import 'package:n42_wallet/features/hardware_wallet/provider/hardware_wallet_provider.dart';
import 'package:n42_wallet/features/hardware_wallet/service/keystone_service.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

part 'hardware_wallet_page_widgets.dart';
part 'hardware_wallet_page_logic.dart';

/// 硬件钱包管理页面
///
/// 支持三种设备类型：
/// - **Ledger**（蓝牙连接）: 扫描 BLE 设备
/// - **Trezor**（USB 连接）: USB-OTG / HID 平台通道
/// - **Keystone**（气隙 QR）: 扫描设备 xpub QR 完成配对，交易用 QR 签名
class HardwareWalletPage extends StatefulWidget {
  const HardwareWalletPage({super.key});

  @override
  State<HardwareWalletPage> createState() => _HardwareWalletPageState();
}

class _HardwareWalletPageState extends State<HardwareWalletPage> {
  late HardwareWalletProvider _provider;

  @override
  void initState() {
    super.initState();
    _provider = HardwareWalletProvider();
  }

  @override
  void dispose() {
    _provider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_audit_hardware),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: _provider,
          builder: (context, _) {
            final provider = _provider;
            return SingleChildScrollView(
              padding: EdgeInsets.all(AppSpacing.space8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: AppSpacing.space12,
                children: [
                  _buildConnectionStatusCard(context, s, provider),
                  if (provider.savedDevices.isNotEmpty)
                    Column(
                      children: [
                        SectionTitle(s.g_key_hw_saved_devices),
                        SectionGroup(
                          children: [
                            for (final device in provider.savedDevices)
                              _buildSavedDevice(context, s, provider, device),
                          ],
                        ),
                      ],
                    ),
                  _buildAddDeviceSection(context, s),
                  _buildSupportedDevicesInfo(context, s),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // ==================== Helpers ====================

  String _formatDate(BuildContext context, S s, DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inDays == 0) return s.g_key_hw_today;
    if (diff.inDays == 1) return s.g_key_hw_yesterday;
    if (diff.inDays < 7) return s.g_key_hw_days_ago(diff.inDays);
    return '${date.day}/${date.month}/${date.year}';
  }
}
