import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:n42_wallet/features/wallet_connect/presentation/providers/wallet_connect_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/component/pages/scan_page.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet_connect/pages/wallet_connect_page.dart';
import 'package:n42_wallet/shared/utils/wallet_connect_uri.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/dapp_security_badge.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:n42_wallet/core/security/dapp_security_service.dart';
import 'package:reown_walletkit/reown_walletkit.dart' as wallet_connect;

/// Known EIP-155 chain ID → human-readable name mapping.
const _chainNames = <String, String>{
  '1': 'Ethereum',
  '56': 'BNB Chain',
  '137': 'Polygon',
  '42161': 'Arbitrum',
  '10': 'Optimism',
  '43114': 'Avalanche',
  '250': 'Fantom',
  '100': 'Gnosis',
  '324': 'zkSync Era',
  '8453': 'Base',
  '59144': 'Linea',
  '5': 'Goerli',
  '11155111': 'Sepolia',
};

class WcSessionListPage extends ConsumerStatefulWidget {
  const WcSessionListPage({super.key});

  @override
  ConsumerState<WcSessionListPage> createState() => _WcSessionListPageState();
}

class _WcSessionListPageState extends ConsumerState<WcSessionListPage> {
  final Set<String> _disconnecting = {};
  bool _disconnectingAll = false;

  /// One permission lookup per site instead of one per rebuild.
  final Map<String, Future<List<String>>> _methods = {};

  Future<void> _scanNewConnection() async {
    final scanStr = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => ScanPage()),
    );
    if (!mounted || scanStr == null || scanStr.isEmpty) return;
    if (isWalletConnectUriString(scanStr)) {
      await Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => WalletConnectPage(scanStr)),
      );
      // The new session may have changed what each site is allowed to do.
      if (mounted) setState(_methods.clear);
    } else {
      ToastUtils.show(S.of(context).g_key_203);
    }
  }

  /// Show a confirm/cancel dialog. Returns true if the user confirmed.
  Future<bool> _showConfirmDialog({
    String? title,
    required String content,
  }) async {
    final s = S.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        title: title != null ? Text(title) : null,
        content: SingleChildScrollView(child: Text(content)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(s.g_key_79),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              s.g_key_78,
              style: TextStyle(color: AppColorTokens.of(context).danger),
            ),
          ),
        ],
      ),
    );
    return confirmed == true;
  }

  Future<void> _confirmDisconnect(String topic, String dAppName) async {
    if (_disconnectingAll || !_disconnecting.add(topic)) return;
    setState(() {});
    try {
      final confirmed = await _showConfirmDialog(
        title: dAppName,
        content: S.of(context).g_wc_disconnect_confirm,
      );
      if (confirmed && mounted) {
        await ref.read(wcpBridgeProvider).disconnectSessionByTopic(topic);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(S.of(context).g_key_175)));
      }
    } finally {
      if (mounted) setState(() => _disconnecting.remove(topic));
    }
  }

  Future<void> _confirmDisconnectAll() async {
    if (_disconnectingAll || _disconnecting.isNotEmpty) return;
    setState(() => _disconnectingAll = true);
    try {
      final confirmed = await _showConfirmDialog(
        content: S.of(context).g_wc_disconnect_all_confirm,
      );
      if (confirmed && mounted) {
        await ref.read(wcpBridgeProvider).disconnectAllSessions();
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(S.of(context).g_key_175)));
      }
    } finally {
      if (mounted) setState(() => _disconnectingAll = false);
    }
  }

  void _onSessionTap(wallet_connect.SessionData session) {
    ref.read(wcpBridgeProvider).setActiveSession(session);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => WalletConnectPage("")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wcp = ref.watch(wcpBridgeProvider);
    final sessions = wcp.getActiveSessions();
    final entries = sessions.entries.toList();

    return Scaffold(
      appBar: AppBarWidget(
        text: S.of(context).g_wc_sessions,
        actions: entries.isNotEmpty
            ? [
                IconButton(
                  onPressed: _disconnectingAll || _disconnecting.isNotEmpty
                      ? null
                      : _confirmDisconnectAll,
                  icon: Icon(
                    Icons.link_off,
                    color: AppColorTokens.of(context).danger,
                    size: 22.0,
                  ),
                  tooltip: S.of(context).g_wc_disconnect_all,
                ),
              ]
            : null,
      ),
      body: entries.isEmpty ? _buildEmptyState() : _buildSessionList(entries),
      floatingActionButton: FloatingActionButton(
        tooltip: S.of(context).g_key_4,
        onPressed: _scanNewConnection,
        backgroundColor: AppColorTokens.of(context).brandFill,
        foregroundColor: AppColorTokens.of(context).onBrandFill,
        // Depth comes from tone, not from a shadow ring.
        elevation: 0,
        focusElevation: 0,
        hoverElevation: 0,
        highlightElevation: 0,
        child: const Icon(Icons.qr_code_scanner),
      ),
    );
  }

  Widget _buildEmptyState() {
    return AppEmptyState(
      icon: Icons.link_off,
      title: S.of(context).g_wc_no_sessions,
      message: S.of(context).g_wc_no_sessions_desc,
    );
  }

  Widget _buildSessionList(
    List<MapEntry<String, wallet_connect.SessionData>> entries,
  ) {
    return ListView.separated(
      // The last card must scroll clear of the scan button.
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space8,
        AppSpacing.space8,
        96,
      ),
      itemCount: entries.length,
      separatorBuilder: (_, _) => SizedBox(height: AppSpacing.space4),
      itemBuilder: (context, index) {
        final session = entries[index].value;
        return _buildSessionCard(session);
      },
    );
  }

  Widget _buildSessionCard(wallet_connect.SessionData session) {
    final meta = session.peer.metadata;
    final iconUrl = meta.icons.isNotEmpty ? meta.icons[0] : "";
    final chains = _extractChains(session);
    final expiryDate = DateTime.fromMillisecondsSinceEpoch(
      session.expiry * 1000,
    );
    final isExpired = expiryDate.isBefore(DateTime.now());

    return AppCard(
      onTap: () => _onSessionTap(session),
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space6,
        AppSpacing.space4,
        AppSpacing.space6,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // DApp icon
          Container(
            width: 36.0,
            height: 36.0,
            margin: EdgeInsets.only(right: AppSpacing.space6),
            child: ClipRRect(
              borderRadius: AppRadius.brMd,
              child: iconUrl.isNotEmpty
                  ? ImageNetWork(
                      imageUrl: iconUrl,
                      placeholder: "assets/wallet/WalletConnect.png",
                    )
                  : Image.asset("assets/wallet/WalletConnect.png"),
            ),
          ),
          // Info section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name
                Text(
                  meta.name,
                  style: AppTypography.body.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColorTokens.of(context).textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: AppSpacing.space2),
                // URL
                if (meta.url.isNotEmpty)
                  Text(
                    // The whole host: a cut-off domain can be spoofed.
                    Uri.tryParse(meta.url)?.host.isNotEmpty == true
                        ? Uri.parse(meta.url).host
                        : meta.url,
                    style: AppTypography.footnote.copyWith(
                      color: AppColorTokens.of(context).textSecondary,
                    ),
                  ),
                SizedBox(height: AppSpacing.space4),
                // Chain tags
                if (chains.isNotEmpty)
                  Wrap(
                    spacing: AppSpacing.space2,
                    runSpacing: AppSpacing.space2,
                    children: chains.map((chain) {
                      return Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.space4,
                          vertical: AppSpacing.space2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColorTokens.of(context).disabledBg,
                          borderRadius: AppRadius.brPill,
                        ),
                        child: Text(
                          chain,
                          style: AppTypography.footnote.copyWith(
                            color: AppColorTokens.of(context).textPrimary,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                // Method history chips
                FutureBuilder<List<String>>(
                  future: _methods.putIfAbsent(
                    Uri.tryParse(meta.url)?.host ?? '',
                    () => DAppPermissionsTracker.getForOrigin(
                      Uri.tryParse(meta.url)?.host ?? '',
                    ),
                  ),
                  builder: (ctx, snap) {
                    final methods = snap.data ?? [];
                    if (methods.isEmpty) return const SizedBox.shrink();
                    return Padding(
                      padding: EdgeInsets.only(
                        top: AppSpacing.space2,
                        bottom: 1.0,
                      ),
                      child: DAppMethodChips(methods: methods),
                    );
                  },
                ),
                SizedBox(height: AppSpacing.space4),
                // Expiry
                Text(
                  isExpired
                      ? S.of(context).g_key_aa_expired
                      : '${S.of(context).g_key_aa_expires}: '
                            '${_formatDate(expiryDate)}',
                  style: AppTypography.footnote.copyWith(
                    color: isExpired
                        ? AppColorTokens.of(context).danger
                        : AppColorTokens.of(context).textSubtitle,
                  ),
                ),
              ],
            ),
          ),
          // Disconnect button
          IconButton(
            onPressed:
                _disconnectingAll || _disconnecting.contains(session.topic)
                ? null
                : () => _confirmDisconnect(session.topic, meta.name),
            icon: Icon(
              Icons.link_off,
              color: AppColorTokens.of(context).danger,
              size: 20.0,
            ),
            tooltip: S.of(context).g_connect_key2,
          ),
        ],
      ),
    );
  }

  /// Extract unique chain names from session namespaces.
  List<String> _extractChains(wallet_connect.SessionData session) {
    final chainIds = <String>{};
    for (final ns in session.namespaces.values) {
      for (final account in ns.accounts) {
        // account format: "eip155:1:0xabc..." or "tron:0x2b6653dc:T..."
        final parts = account.split(':');
        if (parts.length >= 2) {
          chainIds.add('${parts[0]}:${parts[1]}');
        }
      }
    }
    return chainIds.map((id) {
      final parts = id.split(':');
      return switch (parts[0]) {
        'eip155' => _chainNames[parts[1]] ?? 'EIP155:${parts[1]}',
        'tron' => 'TRON',
        _ => id,
      };
    }).toList();
  }

  String _formatDate(DateTime dt) {
    return '${dt.year}-${dt.month.toString().padLeft(2, '0')}-${dt.day.toString().padLeft(2, '0')}';
  }
}
