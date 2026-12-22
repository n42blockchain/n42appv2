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
/// - 状态 badge 带动画旋转（进行中）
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
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space6,
          vertical: AppSpacing.space4,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 图标 + 链路线 + 时间 + 状态徽章
            Row(
              children: [
                Container(
                  width: 36.0,
                  height: 36.0,
                  decoration: BoxDecoration(
                    color: c.brand.withValues(alpha: 0.12),
                    borderRadius: AppRadius.brMd,
                  ),
                  child: Icon(
                    Icons.swap_horiz,
                    color: c.brandOnTint,
                    size: 20.0,
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        routeText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.body.copyWith(
                          fontWeight: FontWeight.w600,
                          color: c.textPrimary,
                        ),
                      ),
                      SizedBox(height: AppSpacing.space2),
                      Text(
                        _dateFormat.format(tx.createdAt),
                        style: AppTypography.caption.copyWith(
                          color: c.textSubtitle,
                        ),
                      ),
                    ],
                  ),
                ),
                _buildStatusBadge(context, tx.status),
              ],
            ),

            SizedBox(height: AppSpacing.space4),
            Divider(height: 1, color: c.border.withAlpha(60)),
            SizedBox(height: AppSpacing.space4),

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
                      style: AppTypography.caption.copyWith(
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
            if (hasDestTx) ...[
              SizedBox(height: AppSpacing.space2),
              _buildTxHashRow(
                context,
                label: 'Dest',
                hash: tx.destinationTxHash!,
                chainId: tx.toChainId,
              ),
            ],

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

  Widget _buildTransferRow(BuildContext context, BridgeTransaction tx) {
    return Row(
      children: [
        // 源链
        Expanded(
          child: _buildChainColumn(
            context,
            chainName: BridgeChainIds.getChainName(tx.fromChainId),
            amountText: '${tx.fromAmount} ${tx.fromToken.symbol}',
            alignment: CrossAxisAlignment.start,
          ),
        ),

        // 箭头
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
          child: Icon(
            Icons.arrow_forward,
            color: AppColorTokens.of(context).brand,
            size: AppSpacing.space8,
          ),
        ),

        // 目标链
        Expanded(
          child: _buildChainColumn(
            context,
            chainName: BridgeChainIds.getChainName(tx.toChainId),
            amountText: '${tx.toAmount} ${tx.toToken.symbol}',
            alignment: CrossAxisAlignment.end,
          ),
        ),
      ],
    );
  }

  /// 链信息列（链名 + 金额），源链/目标链共用
  Widget _buildChainColumn(
    BuildContext context, {
    required String chainName,
    required String amountText,
    required CrossAxisAlignment alignment,
  }) {
    final subtitleColor = AppColorTokens.of(context).textSubtitle;
    final mainColor = AppColorTokens.of(context).textPrimary;
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(
          chainName,
          style: AppTypography.caption.copyWith(color: subtitleColor),
        ),
        SizedBox(height: AppSpacing.space2),
        Text(
          amountText,
          style: AppTypography.body.copyWith(
            fontWeight: FontWeight.w600,
            color: mainColor,
          ),
        ),
      ],
    );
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
    return AppTapArea(
      onTap: () => _openExplorer(chainId, hash),
      borderRadius: AppRadius.brSm,
      child: Row(
        children: [
          Text(
            '$label: ',
            style: AppTypography.caption.copyWith(color: subtitleColor),
          ),
          Expanded(
            child: Text(
              shortenHashForDisplay(hash, prefixLen: 8),
              style: AppTypography.caption.copyWith(
                color: blueColor,
                decoration: TextDecoration.underline,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Icon(Icons.open_in_new, size: AppSpacing.space6, color: blueColor),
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

    if (status == BridgeTransactionStatus.inProgress) {
      return AppBadge(
        label: text,
        tone: tone,
        leading: _SpinningIcon(
          icon: icon,
          color: AppColorTokens.of(context).info,
          size: 14,
        ),
      );
    }
    return AppBadge(label: text, tone: tone, icon: icon);
  }

  // ─── 工具方法 ─────────────────────────────────────────────────────────────

  /// 根据 chainId 返回区块链浏览器 URL
  String _explorerUrl(int chainId, String txHash) {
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
      _ => 'https://etherscan.io/tx',
    };
    return '$base/$txHash';
  }

  Future<void> _openExplorer(int chainId, String txHash) async {
    if (txHash.isEmpty) return;
    final uri = Uri.parse(_explorerUrl(chainId, txHash));
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}

// ─── 旋转 Icon（进行中状态）──────────────────────────────────────────────────

class _SpinningIcon extends StatefulWidget {
  final IconData icon;
  final Color color;
  final double size;
  const _SpinningIcon({
    required this.icon,
    required this.color,
    required this.size,
  });

  @override
  State<_SpinningIcon> createState() => _SpinningIconState();
}

class _SpinningIconState extends State<_SpinningIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _ctrl,
      child: Icon(widget.icon, color: widget.color, size: widget.size),
    );
  }
}
