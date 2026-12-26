// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/bridge/models/bridge_models.dart';
import 'package:n42_wallet/features/bridge/provider/bridge_provider.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/shared/utils/hash_display.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

/// 跨链桥历史记录页面
///
/// 功能：
/// - 下拉刷新轮询 pending/inProgress 交易
/// - 点击交易哈希跳转区块链浏览器
class BridgeHistoryPage extends StatefulWidget {
  final BridgeProvider provider;
  const BridgeHistoryPage({super.key, required this.provider});

  @override
  State<BridgeHistoryPage> createState() => _BridgeHistoryPageState();
}

class _BridgeHistoryPageState extends State<BridgeHistoryPage> {
  static final DateFormat _dateFormat = DateFormat('yyyy-MM-dd HH:mm');
  bool _refreshing = false;

  Future<void> _onRefresh() async {
    if (_refreshing) return;
    setState(() => _refreshing = true);
    await widget.provider.refreshPendingTransactions();
    if (mounted) setState(() => _refreshing = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_bridge_history),
      body: ListenableBuilder(
        listenable: widget.provider,
        builder: (context, _) {
          final transactions = widget.provider.transactions;

          if (transactions.isEmpty) {
            return _buildEmpty(context);
          }

          return RefreshIndicator(
            onRefresh: _onRefresh,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(AppSpacing.space8),
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                return _buildTransactionCard(context, transactions[index]);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(
            height: MediaQuery.sizeOf(context).height * 0.65,
            child: AppEmptyState(
              icon: Icons.history,
              title: S.of(context).g_key_132,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionCard(BuildContext context, BridgeTransaction tx) {
    final c = AppColorTokens.of(context);
    final hasBridgeTool = tx.bridgeTool?.isNotEmpty == true;
    final hasDestTx = tx.destinationTxHash?.isNotEmpty == true;
    final isPending =
        tx.status == BridgeTransactionStatus.pending ||
        tx.status == BridgeTransactionStatus.inProgress;
    final routeText =
        '${BridgeChainIds.getChainName(tx.fromChainId)} → '
        '${BridgeChainIds.getChainName(tx.toChainId)}';

    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      child: AppCard(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.space8,
          AppSpacing.space6,
          AppSpacing.space8,
          AppSpacing.space4,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 链路线 + 时间 + 状态徽章
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        routeText,
                        style: AppTypography.body.copyWith(
                          fontWeight: FontWeight.w600,
                          color: c.textPrimary,
                        ),
                      ),
                      SizedBox(height: AppSpacing.space2),
                      Text(
                        _dateFormat.format(tx.createdAt),
                        style: AppTypography.footnote.copyWith(
                          color: c.textSubtitle,
                        ),
                      ),
                    ],
                  ),
                ),
                _buildStatusBadge(context, tx.status),
              ],
            ),

            SizedBox(height: AppSpacing.space6),

            // 源 → 目标
            _buildTransferRow(context, tx),

            // 桥接协议
            if (hasBridgeTool) ...[
              SizedBox(height: AppSpacing.space4),
              Row(
                children: [
                  Icon(
                    Icons.link,
                    size: AppSpacing.space6,
                    color: c.textSubtitle,
                  ),
                  SizedBox(width: AppSpacing.space2),
                  Flexible(
                    child: Text(
                      tx.bridgeTool!,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.footnote.copyWith(
                        color: c.textSubtitle,
                      ),
                    ),
                  ),
                ],
              ),
            ],

            // 源链 tx hash（可点击跳转浏览器）
            _buildTxHashRow(
              context,
              label: 'Tx',
              hash: tx.txHash,
              chainId: tx.fromChainId,
            ),

            // 目标链 tx hash（完成后才有）
            if (hasDestTx)
              _buildTxHashRow(
                context,
                label: 'Dest',
                hash: tx.destinationTxHash!,
                chainId: tx.toChainId,
              ),

            // 进行中时显示手动刷新按钮
            if (isPending) ...[
              SizedBox(height: AppSpacing.space4),
              Align(
                alignment: Alignment.centerRight,
                child: AppButton(
                  label: S.of(context).g_key_bridge_refresh,
                  variant: AppButtonVariant.secondary,
                  expand: false,
                  icon: Icons.refresh,
                  onPressed: () => widget.provider.checkTransactionStatus(tx),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// The route above already names both chains; this row carries the amounts.
  Widget _buildTransferRow(BuildContext context, BridgeTransaction tx) {
    final c = AppColorTokens.of(context);
    final style = AppTypography.body.copyWith(
      fontWeight: FontWeight.w600,
      color: c.textPrimary,
    );
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppSpacing.space4,
      children: [
        Text('${tx.fromAmount} ${tx.fromToken.symbol}', style: style),
        Icon(Icons.arrow_forward, color: c.textSecondary, size: 18),
        Text(
          '${_displayAmount(tx.toAmount, tx.toToken.decimals)} '
          '${tx.toToken.symbol}',
          style: style,
        ),
      ],
    );
  }

  /// The provider stores the received amount in base units (the route output),
  /// while the sent amount is what the user typed.
  static String _displayAmount(String amount, int decimals) {
    final raw = amount.contains('.') ? null : BigInt.tryParse(amount);
    if (raw == null || decimals <= 0) return amount;
    final digits = raw.toString().padLeft(decimals + 1, '0');
    final split = digits.length - decimals;
    final fraction = digits.substring(split).replaceAll(RegExp(r'0+$'), '');
    final whole = digits.substring(0, split);
    if (fraction.isEmpty) return whole;
    // Six places like the quote, unless that would hide the whole amount.
    final short = fraction.length > 6 ? fraction.substring(0, 6) : fraction;
    final hidden = whole == '0' && int.parse(short) == 0;
    return '$whole.${hidden ? fraction : short}';
  }

  /// 可点击的交易哈希行，点击跳转区块链浏览器
  Widget _buildTxHashRow(
    BuildContext context, {
    required String label,
    required String hash,
    required int chainId,
  }) {
    final subtitleColor = AppColorTokens.of(context).textSubtitle;
    // brandOnTint: link text at >= 4.5:1 (plain brand is ~4.0:1).
    final blueColor = AppColorTokens.of(context).brandOnTint;
    final hasExplorer = _explorerUrl(chainId, hash) != null;
    return AppTapArea(
      onTap: hasExplorer ? () => _openExplorer(chainId, hash) : null,
      borderRadius: AppRadius.brSm,
      child: Row(
        children: [
          Text(
            '$label: ',
            style: AppTypography.footnote.copyWith(color: subtitleColor),
          ),
          Expanded(
            child: Text(
              shortenHashForDisplay(hash, prefixLen: 8),
              style: AppTypography.footnote.copyWith(
                color: hasExplorer ? blueColor : subtitleColor,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (hasExplorer)
            Icon(Icons.open_in_new, size: 16, color: subtitleColor),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(
    BuildContext context,
    BridgeTransactionStatus status,
  ) {
    final s = S.of(context);
    final (AppBadgeTone tone, String text, IconData icon) = switch (status) {
      BridgeTransactionStatus.pending => (
        AppBadgeTone.warning,
        s.g_key_bridge_status_pending,
        Icons.hourglass_empty,
      ),
      BridgeTransactionStatus.inProgress => (
        AppBadgeTone.info,
        s.g_key_bridge_status_in_progress,
        Icons.sync,
      ),
      BridgeTransactionStatus.completed => (
        AppBadgeTone.success,
        s.g_key_bridge_status_completed,
        Icons.check_circle,
      ),
      BridgeTransactionStatus.failed => (
        AppBadgeTone.danger,
        s.g_key_bridge_status_failed,
        Icons.error,
      ),
    };

    return AppBadge(label: text, tone: tone, icon: icon);
  }

  // ─── 工具方法 ─────────────────────────────────────────────────────────────

  /// 根据 chainId 返回区块链浏览器 URL；未知链返回 null，不指向错误的浏览器。
  String? _explorerUrl(int chainId, String txHash) {
    final base = switch (chainId) {
      BridgeChainIds.ethereum => 'https://etherscan.io/tx',
      BridgeChainIds.bsc => 'https://bscscan.com/tx',
      BridgeChainIds.polygon => 'https://polygonscan.com/tx',
      BridgeChainIds.arbitrum => 'https://arbiscan.io/tx',
      BridgeChainIds.optimism => 'https://optimistic.etherscan.io/tx',
      BridgeChainIds.avalanche => 'https://snowtrace.io/tx',
      BridgeChainIds.base => 'https://basescan.org/tx',
      BridgeChainIds.linea => 'https://lineascan.build/tx',
      BridgeChainIds.scroll => 'https://scrollscan.com/tx',
      BridgeChainIds.zksync => 'https://explorer.zksync.io/tx',
      _ => null,
    };
    return base == null ? null : '$base/$txHash';
  }

  Future<void> _openExplorer(int chainId, String txHash) async {
    final url = _explorerUrl(chainId, txHash);
    if (txHash.isEmpty || url == null) return;
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
