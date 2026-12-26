// Copyright 2021-2026 N42 Inc. All rights reserved.

import 'package:n42_wallet/features/wallet/pages/wallet_manage/keystore/export_keystore_page.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/widgets/wallet_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/generated/l10n.dart';

class ExportKeystoreDesc extends StatefulWidget {
  final String keystoreJson;
  const ExportKeystoreDesc({required this.keystoreJson, super.key});

  @override
  State<ExportKeystoreDesc> createState() => _ExportKeystoreDescState();
}

class _ExportKeystoreDescState extends State<ExportKeystoreDesc> {
  bool _riskAcknowledged = false;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    void toggle() => setState(() => _riskAcknowledged = !_riskAcknowledged);
    return WalletFlowPage(
      appBar: AppBarWidget(text: s.g_key_ex_keystore),
      title: s.g_key_ex_keystore_1,
      actions: [
        AppButton(
          label: s.next,
          onPressed: _riskAcknowledged
              ? () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ExportKeystorePage(keystoreJson: widget.keystoreJson),
                  ),
                )
              : null,
        ),
      ],
      children: [
        WalletNotice(s.g_key_ex_keystore_2, tone: WalletNoticeTone.danger),
        SizedBox(height: AppSpacing.space8),
        WalletRowGroup(
          children: [
            WalletRow(
              leading: const WalletRowIcon(Icons.inventory_2_outlined),
              title: s.g_key_ex_keystore_3,
            ),
            WalletRow(
              leading: const WalletRowIcon(Icons.key_off_outlined),
              title: s.g_key_ex_keystore_4,
            ),
          ],
        ),
        SizedBox(height: AppSpacing.space12),
        // One screen-reader element: the checkbox state plus its label.
        MergeSemantics(
          child: AppCard(
            padding: EdgeInsets.zero,
            child: WalletRow(
              leading: Checkbox(
                value: _riskAcknowledged,
                onChanged: (_) => toggle(),
              ),
              title: s.g_key_ex_keystore_confirm_risk,
              trailing: const SizedBox.shrink(),
              onTap: toggle,
            ),
          ),
        ),
      ],
    );
  }
}
