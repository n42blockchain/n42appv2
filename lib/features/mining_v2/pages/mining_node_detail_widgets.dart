// Copyright 2021-2026 N42 Inc. All rights reserved.

part of 'mining_node_detail_page.dart';

/// Extracted widget builders and helpers for [MiningNodeDetailPage].
mixin _MiningNodeDetailWidgets on ConsumerState<MiningNodeDetailPage> {
  Widget _buildFigures(
    BuildContext context,
    MiningV2Provider mpValue,
    FullNodeEntity node,
  ) {
    final unknown = mpValue.beaconUnknown;
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: _buildFigure(
              context,
              S.of(context).g_key_29,
              unknown ? '—' : '${mpValue.balanceInBeacon} ${CoinType.N.name}',
            ),
          ),
          SizedBox(width: AppSpacing.space8),
          Expanded(
            child: _buildFigure(
              context,
              S.of(context).g_ui3_uptime,
              unknown ? '—' : '${node.uptimePercentage.toStringAsFixed(1)}%',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFigure(BuildContext context, String label, String value) {
    final c = AppColorTokens.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.footnote.copyWith(color: c.textSecondary),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: AppTypography.titleLg.copyWith(color: c.textPrimary),
        ),
      ],
    );
  }

  Widget _buildInfoList(
    BuildContext context,
    MiningV2Provider mpValue,
    FullNodeEntity node,
  ) {
    final dateFormat = DateFormat('yyyy-MM-dd HH:mm:ss');
    final activatedAt = mpValue.activationTime;

    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          _buildListTile(
            context,
            label: S.of(context).g_ui3_activation_time,
            value: activatedAt == null ? '—' : dateFormat.format(activatedAt),
          ),
          _divider(context),
          _buildListTileWidget(
            context,
            label: S.of(context).g_ui3_ws_status,
            trailing: _buildWsStatus(context, mpValue.wsState),
          ),
          if (node.expiresAt != null) ...[
            _divider(context),
            _buildListTile(
              context,
              label: S.of(context).g_mining_node_key6,
              value: dateFormat.format(node.expiresAt!),
              valueColor: AppColorTokens.of(context).danger,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildListTile(
    BuildContext context, {
    required String label,
    required String value,
    Color? valueColor,
  }) {
    return _buildListTileWidget(
      context,
      label: label,
      trailing: Text(
        value,
        textAlign: TextAlign.end,
        style: AppTypography.bodySm.copyWith(
          color: valueColor ?? AppColorTokens.of(context).textPrimary,
        ),
      ),
    );
  }

  Widget _buildListTileWidget(
    BuildContext context, {
    required String label,
    required Widget trailing,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space6,
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: AppTypography.bodySm.copyWith(
                color: AppColorTokens.of(context).textSecondary,
              ),
            ),
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            flex: 3,
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: trailing,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWsStatus(BuildContext context, WebSocketState state) =>
      switch (state) {
        WebSocketState.connected => AppBadge(
          label: S.of(context).g_mining_node_key3,
          tone: AppBadgeTone.success,
          dot: true,
        ),
        WebSocketState.reconnecting => AppBadge(
          label: S.of(context).g_mining_node_key5,
          tone: AppBadgeTone.warning,
          dot: true,
        ),
        WebSocketState.connecting => SizedBox(
          width: 16.0,
          height: 16.0,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColorTokens.of(context).brand,
          ),
        ),
        WebSocketState.disconnected => AppBadge(
          label: S.of(context).g_mining_node_key4,
          tone: AppBadgeTone.danger,
          dot: true,
        ),
      };

  Widget _divider(BuildContext context) {
    return Divider(
      height: 0.5,
      thickness: 0.5,
      indent: AppSpacing.space8,
      endIndent: 0,
      color: AppColorTokens.of(context).border,
    );
  }

  Widget _buildRedemptionSection(
    BuildContext context,
    MiningV2Provider mpValue,
  ) {
    // Redemption button: show when activated and not yet requested
    if (mpValue.showRedemption == true && mpValue.redeem == false) {
      final isLoading = mpValue.exitDepositLoad == Load.loading;
      return AppButton(
        label: S.of(context).g_mining_key_77,
        loading: isLoading,
        onPressed: () {
          if (!isLoading) _showUnlockDialog(context, mpValue);
        },
      );
    }

    // Activation pending hint
    if (mpValue.depositsEnable == true && mpValue.showRedemption == false) {
      return _hintText(context, S.of(context).g_mining_key_88);
    }

    // Redemption in progress hint
    if (mpValue.redeem == true && mpValue.showRedemption2 == true) {
      return _hintText(context, S.of(context).g_mining_key_115);
    }

    return const SizedBox.shrink();
  }

  Widget _hintText(BuildContext context, String text) {
    return Text(
      text,
      style: AppTypography.footnote.copyWith(
        color: AppColorTokens.of(context).textSecondary,
      ),
      textAlign: TextAlign.center,
    );
  }

  void _showUnlockDialog(BuildContext context, MiningV2Provider mpValue) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog.adaptive(
          content: SingleChildScrollView(
            child: Text(
              S.current.g_mining_key20,
              style: TextStyle(color: AppColorTokens.of(context).textPrimary),
            ),
          ),
          actions: [
            TextButton(
              child: Text(S.current.g_key_79),
              onPressed: () => Navigator.of(dialogContext).pop(),
            ),
            TextButton(
              child: Text(S.current.g_key_78),
              onPressed: () async {
                try {
                  if (mpValue.exitDepositLoad == Load.loading) return;
                  await mpValue.createExitDepositUnsignedTx();
                } catch (e) {
                  AppLogger.w('MiningNodeDetail', 'unLockAstMining error: $e');
                } finally {
                  if (dialogContext.mounted) {
                    Navigator.of(dialogContext).pop();
                  }
                }
              },
            ),
          ],
        );
      },
    );
  }

  AppBadgeTone _statusTone(NodeStatus status) => switch (status) {
    NodeStatus.online => AppBadgeTone.success,
    NodeStatus.offline || NodeStatus.error => AppBadgeTone.danger,
    NodeStatus.syncing => AppBadgeTone.warning,
  };

  String _statusLabel(BuildContext context, NodeStatus status) =>
      switch (status) {
        NodeStatus.online => S.of(context).g_key_193,
        NodeStatus.offline || NodeStatus.error => S.of(context).g_mining_key_47,
        NodeStatus.syncing => S.of(context).g_mining_key_102,
      };
}
