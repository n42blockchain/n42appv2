// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/hardware_wallet/models/hardware_wallet_models.dart';
import 'package:n42_wallet/features/hardware_wallet/provider/hardware_wallet_provider.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

/// Trezor USB 连接页面
///
/// 显示 USB 连接步骤指引，然后通过平台通道连接 Trezor 设备。
/// 连接成功后 pop 并将 [HardwareWalletDevice] 返回给调用方。
class TrezorConnectPage extends StatefulWidget {
  final HardwareWalletProvider provider;

  const TrezorConnectPage({super.key, required this.provider});

  @override
  State<TrezorConnectPage> createState() => _TrezorConnectPageState();
}

class _TrezorConnectPageState extends State<TrezorConnectPage>
    with SingleTickerProviderStateMixin {
  bool _isConnecting = false;
  String? _errorMessage;
  String? _statusMessage;

  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );
    _pulseAnimation = Tween<double>(begin: 0.9, end: 1.1).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _connectTrezor() async {
    setState(() {
      _isConnecting = true;
      _errorMessage = null;
      _statusMessage = S.of(context).g_key_hw_trezor_connecting;
    });
    if (!MediaQuery.disableAnimationsOf(context)) {
      _pulseController.repeat(reverse: true);
    }

    final device = await widget.provider.connectTrezor();

    if (!mounted) return;
    _pulseController.stop();

    if (device != null) {
      setState(() {
        _isConnecting = false;
        _statusMessage = S.of(context).g_key_hw_trezor_connected;
      });
      // Brief success feedback, then pop
      await Future<void>.delayed(const Duration(milliseconds: 800));
      if (mounted) Navigator.pop(context, device);
    } else {
      setState(() {
        _isConnecting = false;
        _errorMessage =
            widget.provider.errorMessage ??
            S.of(context).g_key_hw_trezor_connect_failed;
        _statusMessage = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Scaffold(
      appBar: AppBarWidget(text: s.g_key_hw_trezor_connect_title),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(AppSpacing.space8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: AppSpacing.space8),
                    Center(
                      child: ScaleTransition(
                        scale: _pulseAnimation,
                        child: const SectionIcon(Icons.usb, size: 96),
                      ),
                    ),
                    SizedBox(height: AppSpacing.space12),
                    Text(
                      s.g_key_hw_trezor_usb_hint,
                      textAlign: TextAlign.center,
                      style: AppTypography.subheadline.copyWith(
                        color: AppColorTokens.of(context).textSecondary,
                      ),
                    ),
                    SizedBox(height: AppSpacing.space12),
                    SectionGroup(
                      indent: 60,
                      children: [
                        for (final (i, text) in _stepTexts.indexed)
                          _buildStep(context, '${i + 1}', text),
                      ],
                    ),
                    if (_statusMessage != null || _errorMessage != null) ...[
                      SizedBox(height: AppSpacing.space6),
                      _buildStatus(context),
                    ],
                  ],
                ),
              ),
            ),
            PageActionBar(
              child: AppButton(
                label: s.g_key_hw_connect_new_trezor,
                onPressed: _isConnecting ? null : _connectTrezor,
                loading: _isConnecting,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatus(BuildContext context) {
    final c = AppColorTokens.of(context);
    final error = _errorMessage;
    if (error != null) {
      return SectionNote(error, tone: c.danger, icon: Icons.error_outline);
    }
    return SectionNote(
      _statusMessage!,
      tone: _isConnecting ? null : c.success,
      icon: _isConnecting ? Icons.usb : Icons.check_circle_outline,
    );
  }

  // Step text helpers (not i18n-key'd to reduce key explosion; these are
  // supplementary guidance text that matches Trezor's own wording)
  static const _stepTexts = [
    'Connect Trezor to your phone with a USB-OTG cable',
    'Enter your PIN on the Trezor device if prompted',
    'Tap "Connect" below to establish the connection',
  ];

  Widget _buildStep(BuildContext context, String number, String text) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space6,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 32,
            child: Text(
              number,
              style: AppTypography.headline.copyWith(color: c.brandOnTint),
            ),
          ),
          SizedBox(width: AppSpacing.space6),
          Expanded(
            child: Text(
              text,
              style: AppTypography.subheadline.copyWith(color: c.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
