// Copyright 2021-2026 N42 Inc. All rights reserved.

import 'dart:async';

import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Keystore JSON 展示页。
///
/// 安全特性：
/// - 复制后自动在 [_kAutoClrSeconds] 秒内清除系统剪贴板（倒计时可见）
/// - 用户也可以手动提前清除
/// - 页面 dispose 时强制清除剪贴板（防止用户直接返回而剪贴板残留）
class ExportKeystorePage extends StatefulWidget {
  final String keystoreJson;
  const ExportKeystorePage({required this.keystoreJson, super.key});

  @override
  State<ExportKeystorePage> createState() => _ExportKeystorePageState();
}

class _ExportKeystorePageState extends State<ExportKeystorePage> {
  static const int _kAutoClrSeconds = 60;

  Timer? _clipTimer;

  /// Seconds until the clipboard is wiped; listened to by the action area
  /// only, so a tick does not rebuild the page.
  final _countdown = ValueNotifier(0);

  @override
  void dispose() {
    _stopTimer();
    _countdown.dispose();
    Clipboard.setData(const ClipboardData(text: ''));
    super.dispose();
  }

  void _copyToClipboard() {
    Clipboard.setData(ClipboardData(text: widget.keystoreJson));
    if (mounted) ToastUtils.show(S.of(context).g_key_ex_keystore_11);
    _startClearCountdown();
  }

  void _startClearCountdown() {
    _stopTimer();
    _countdown.value = _kAutoClrSeconds;
    _clipTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_countdown.value > 1) {
        _countdown.value--;
      } else {
        _clearClipboard(fromTimer: true);
      }
    });
  }

  void _stopTimer() {
    _clipTimer?.cancel();
    _clipTimer = null;
  }

  void _clearClipboard({bool fromTimer = false}) {
    _stopTimer();
    Clipboard.setData(const ClipboardData(text: ''));
    if (!mounted) return;
    _countdown.value = 0;
    if (!fromTimer) ToastUtils.show(S.of(context).g_key_ex_keystore_12);
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    return WalletFlowPage(
      appBar: AppBarWidget(text: s.g_key_ex_keystore),
      actions: [
        ValueListenableBuilder(
          valueListenable: _countdown,
          builder: (context, seconds, _) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (seconds > 0)
                Padding(
                  padding: EdgeInsets.only(bottom: AppSpacing.space6),
                  child: WalletNotice(
                    s.g_ui_clipboard_clear(seconds),
                    icon: Icons.timer_outlined,
                  ),
                ),
              AppButton(
                label: seconds > 0
                    ? '${s.g_key_ex_keystore_12} (${seconds}s)'
                    : s.g_key_119,
                onPressed: seconds > 0 ? _clearClipboard : _copyToClipboard,
              ),
            ],
          ),
        ),
      ],
      children: [
        // g_key_ex_keystore_7 / _8 are left out: they tell the user to send
        // the keystore over the network, the opposite of safe advice.
        WalletRowGroup(
          children: [
            WalletRow(
              leading: const WalletRowIcon(Icons.cloud_off_rounded),
              title: s.g_key_ex_keystore_5,
              subtitle: s.g_key_ex_keystore_6,
            ),
            WalletRow(
              leading: const WalletRowIcon(Icons.password_rounded),
              title: s.g_key_ex_keystore_9,
              subtitle: s.g_key_ex_keystore_10,
            ),
          ],
        ),
        SizedBox(height: AppSpacing.space12),
        WalletGroupLabel(s.g_key_ex_keystore_17),
        AppCard(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: Text(
            widget.keystoreJson,
            style: AppTypography.footnote.copyWith(color: c.textPrimary),
          ),
        ),
      ],
    );
  }
}
