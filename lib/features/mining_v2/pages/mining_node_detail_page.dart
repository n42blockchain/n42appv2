// Copyright 2021-2026 N42 Inc. All rights reserved.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:intl/intl.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/mining/domain/entities/mining_entity.dart';
import 'package:n42_wallet/features/mining/presentation/providers/mining_providers.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/mining_v2/provider/mining_v2_provider.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/detail_refresh_widget.dart';

part 'mining_node_detail_widgets.dart';

class MiningNodeDetailPage extends ConsumerStatefulWidget {
  const MiningNodeDetailPage({super.key});

  @override
  ConsumerState<MiningNodeDetailPage> createState() =>
      _MiningNodeDetailPageState();
}

class _MiningNodeDetailPageState extends ConsumerState<MiningNodeDetailPage>
    with _MiningNodeDetailWidgets {
  @override
  Widget build(BuildContext context) {
    final mpValue = ref.watch(miningBridgeProvider);
    final node = mpValue.fullNodeEntity;
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_mining_node_key1),
      body: SafeArea(
        child: DetailRefreshWidget(
          callback: () async {
            await mpValue.getBeaconValidator();
          },
          childWidget: SingleChildScrollView(
            padding: EdgeInsets.all(AppSpacing.space8),
            child: node == null
                ? _buildEmpty(context)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildStatusHeader(context, node),
                      SizedBox(height: AppSpacing.space8),
                      _buildFigures(context, mpValue, node),
                      SizedBox(height: AppSpacing.space8),
                      _buildInfoList(context, mpValue, node),
                      SizedBox(height: AppSpacing.space12),
                      _buildRedemptionSection(context, mpValue),
                      SizedBox(height: AppSpacing.space16),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusHeader(BuildContext context, FullNodeEntity node) {
    final c = AppColorTokens.of(context);
    final pubKey = node.id;
    final shortKey = pubKey.length > 12
        ? '${pubKey.substring(0, 8)}...${pubKey.substring(pubKey.length - 6)}'
        : pubKey;

    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  node.name,
                  style: AppTypography.headline.copyWith(color: c.textPrimary),
                ),
              ),
              AppBadge(
                label: _statusLabel(context, node.status),
                tone: _statusTone(node.status),
                dot: true,
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space4),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${S.of(context).g_mining_node_key2}: $shortKey',
                  style: AppTypography.footnote.copyWith(
                    color: c.textSecondary,
                  ),
                ),
              ),
              AppTapArea(
                tooltip: S.of(context).g_key_119,
                onTap: () {
                  Clipboard.setData(ClipboardData(text: pubKey));
                  ToastUtils.show(S.of(context).copy);
                },
                child: Icon(Icons.copy_outlined, size: 18, color: c.brand),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return AppEmptyState(
      icon: Icons.hub_outlined,
      title: S.of(context).g_mining_key_47,
    );
  }
}
