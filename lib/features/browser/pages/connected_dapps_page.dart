// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/browser/presentation/providers/browser_providers.dart';
import 'package:n42_wallet/features/wallet_connect/pages/wc_session_list_page.dart';
import 'package:n42_wallet/features/wallet_connect/presentation/providers/wallet_connect_providers.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Central place to review and revoke DApp access granted by the in-browser
/// EIP-1193 provider, plus a shortcut to WalletConnect session management.
class ConnectedDAppsPage extends ConsumerWidget {
  const ConnectedDAppsPage({super.key});

  String _shortAddress(String address) {
    if (address.length <= 12) return address;
    return '${address.substring(0, 6)}…${address.substring(address.length - 4)}';
  }

  Future<void> _confirmRevoke(
    BuildContext context,
    WidgetRef ref, {
    String? origin,
  }) async {
    final s = S.of(context);
    final confirmed = await AppDialog.confirm(
      context,
      title: origin ?? s.g_wc_disconnect_all,
      message: origin != null
          ? s.g_browser_revoke_origin_confirm
          : s.g_browser_revoke_all_confirm,
      danger: true,
    );
    if (!confirmed || !context.mounted) return;
    final provider = ref.read(browserNotifierProvider);
    if (origin != null) {
      await provider.revokeDAppConnection(origin);
    } else {
      await provider.revokeAllDAppConnections();
    }
    if (!context.mounted) return;
    ToastUtils.showSuccess(s.g_key_191);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final connections = ref
        .watch(browserNotifierProvider)
        .connectedDApps
        .entries
        .toList();
    final wcSessions = ref.watch(wcpBridgeProvider).getActiveSessions();

    return Scaffold(
      appBar: AppBarWidget(
        text: s.g_wc_sessions,
        actions: connections.isNotEmpty
            ? [
                IconButton(
                  onPressed: () => _confirmRevoke(context, ref),
                  icon: Icon(Icons.link_off, color: c.danger, size: 22),
                  tooltip: s.g_wc_disconnect_all,
                ),
              ]
            : null,
      ),
      body: SafeArea(
        child: ListView(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.space6,
                AppSpacing.space6,
                AppSpacing.space6,
                AppSpacing.space2,
              ),
              child: Text(
                s.g_browser_in_browser_sites,
                style: AppTypography.bodyStrong.copyWith(color: c.textSubtitle),
              ),
            ),
            if (connections.isEmpty)
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.space6,
                  vertical: AppSpacing.space8,
                ),
                child: Text(
                  s.g_browser_no_connections,
                  style: AppTypography.body.copyWith(color: c.textSubtitle),
                ),
              )
            else
              ...connections.map(
                (entry) => ListTile(
                  key: ValueKey<String>('connected_origin_${entry.key}'),
                  title: Text(
                    entry.key,
                    style: AppTypography.body.copyWith(color: c.textPrimary),
                  ),
                  subtitle: Text(
                    entry.value.map(_shortAddress).join(', '),
                    style: AppTypography.bodySm.copyWith(color: c.textSubtitle),
                  ),
                  trailing: TextButton(
                    onPressed: () =>
                        _confirmRevoke(context, ref, origin: entry.key),
                    style: TextButton.styleFrom(
                      foregroundColor: c.danger,
                      textStyle: AppTypography.bodyStrong,
                    ),
                    child: Text(s.g_key_aa_revoke),
                  ),
                ),
              ),
            Divider(height: 1, color: c.brandSubtle),
            ListTile(
              key: const ValueKey<String>('walletconnect_sessions_entry'),
              title: Text(
                'WalletConnect',
                style: AppTypography.body.copyWith(color: c.textPrimary),
              ),
              subtitle: Text(
                '${wcSessions.length}',
                style: AppTypography.bodySm.copyWith(color: c.textSubtitle),
              ),
              trailing: Icon(Icons.chevron_right, color: c.textSubtitle),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WcSessionListPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
