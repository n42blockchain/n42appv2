// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/earn/utils/stablecoin_earn_utils.dart';
import 'package:n42_wallet/features/wallet/pages/lending/aave_service.dart';
import 'package:n42_wallet/features/wallet/pages/lending/lending_page.dart';

/// 稳定币活期收益（Stablecoin Earn）—— Wallet Roadmap S1。
///
/// 聚合 Aave V3 各链上的稳定币（USDC/USDT/DAI…）供给市场，按 APY 降序展示，
/// 点击「存入」进入既有 [LendingPage] 的 Supply 流程。对标 Trust Stablecoin Earn。
/// Signature for the reserve loader. Injectable for tests so failure/partial
/// states can be reproduced without hitting the network.
typedef StablecoinReservesLoader = Future<List<AaveReserve>> Function(
  int chainId, {
  bool throwOnError,
});

class StablecoinEarnPage extends StatefulWidget {
  final String walletAddress;

  /// Optional loader override — production uses [AaveService.getReserves].
  final StablecoinReservesLoader? reservesLoader;

  const StablecoinEarnPage({
    super.key,
    required this.walletAddress,
    this.reservesLoader,
  });

  @override
  State<StablecoinEarnPage> createState() => _StablecoinEarnPageState();
}

class _StablecoinEarnEntry {
  final int chainId;
  final String chainName;
  final AaveReserve reserve;
  const _StablecoinEarnEntry(this.chainId, this.chainName, this.reserve);
}

class _StablecoinEarnPageState extends State<StablecoinEarnPage> {
  /// 仅 Aave 子图可读 reserve 的链（与 AaveService 子图覆盖一致）。
  static const Map<int, String> _chains = {
    1: 'Ethereum',
    137: 'Polygon',
    42161: 'Arbitrum',
    10: 'Optimism',
  };

  bool _loading = true;
  List<_StablecoinEarnEntry> _entries = const [];

  /// null = 上次加载成功（即使确实没有稳定币市场）；非 null = 加载失败原因。
  /// 这样空态能区分「真的没数据」和「请求挂了」，不再静默吞错。
  String? _loadError;

  @override
  void initState() {
    super.initState();
    _load(initial: true);
  }

  Future<void> _load({bool initial = false}) async {
    if (initial && mounted) setState(() => _loading = true);

    // 每条链独立记录成功/失败：只要有一条链拿到数据就照常展示（部分可用），
    // 全部失败才判定为加载失败，并把第一条错误原因暴露给用户。
    final results = await Future.wait(
      _chains.entries.map((e) async {
        try {
          final loader = widget.reservesLoader ?? AaveService.getReserves;
          final reserves = await loader(e.key, throwOnError: true);
          return (
            entries: StablecoinEarnUtils.filterSortStablecoins(reserves)
                .map((r) => _StablecoinEarnEntry(e.key, e.value, r))
                .toList(),
            error: null,
          );
        } catch (e) {
          return (entries: <_StablecoinEarnEntry>[], error: e.toString());
        }
      }),
    );
    if (!mounted) return;

    final flat = results.expand((r) => r.entries).toList()
      ..sort((a, b) => b.reserve.supplyApy.compareTo(a.reserve.supplyApy));
    final errors = results.map((r) => r.error).whereType<String>().toList();
    // 有数据时忽略错误（部分链失败不影响展示）；无数据且全链失败才报错。
    final String? loadError = flat.isEmpty && errors.length == _chains.length
        ? errors.first
        : null;

    setState(() {
      _entries = flat;
      _loadError = loadError;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final tokens = AppColorTokens.of(context);
    return Scaffold(
      backgroundColor: tokens.bgBase,
      appBar: AppBar(
        backgroundColor: tokens.bgBase,
        elevation: 0,
        title: Text(
          s.g_key_earn_stablecoin_title,
          style: AppTypography.title.copyWith(
            fontWeight: FontWeight.w600,
            color: tokens.textPrimary,
          ),
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(onRefresh: _load, child: _buildBody(context)),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_loadError != null) return _buildError(context);
    if (_entries.isEmpty) {
      return ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [SizedBox(height: 60.0), _buildEmpty(context)],
      );
    }
    return _buildList(context);
  }

  Widget _buildError(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        SizedBox(height: 60.0),
        Padding(
          padding: EdgeInsets.all(AppSpacing.space6),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsets.all(AppSpacing.space4),
                  decoration: BoxDecoration(
                    color: tokens.danger.withAlpha(20),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.cloud_off_outlined,
                    size: 20.0,
                    color: tokens.danger,
                  ),
                ),
                SizedBox(height: AppSpacing.space4),
                Text(
                  S.of(context).g_key_5,
                  textAlign: TextAlign.center,
                  style: AppTypography.bodyStrong.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
                SizedBox(height: AppSpacing.space2),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
                  child: Text(
                    _loadError ?? '',
                    textAlign: TextAlign.center,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.caption.copyWith(
                      color: tokens.textSubtitle,
                    ),
                  ),
                ),
                SizedBox(height: 10.0),
                AppTapArea(
                  onTap: () => _load(initial: true),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.0,
                      vertical: AppSpacing.space2,
                    ),
                    decoration: BoxDecoration(
                      color: tokens.brandFill,
                      borderRadius: BorderRadius.circular(AppSpacing.space2),
                    ),
                    child: Text(
                      S.of(context).g_key_retry,
                      style: AppTypography.bodySm.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmpty(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.space6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.savings_outlined,
              size: AppSpacing.space12,
              color: tokens.textSubtitle.withAlpha(100),
            ),
            SizedBox(height: 6.0),
            Text(
              S.of(context).g_key_earn_stablecoin_empty,
              textAlign: TextAlign.center,
              style: AppTypography.bodySm.copyWith(color: tokens.textSubtitle),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    final best = _entries.first.reserve.supplyApy;
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.all(10.0),
      children: [
        // 顶部说明 + 最佳 APY
        Container(
          padding: EdgeInsets.all(AppSpacing.space4),
          decoration: BoxDecoration(
            color: tokens.success.withAlpha(18),
            borderRadius: BorderRadius.circular(AppSpacing.space4),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  S.of(context).g_key_earn_stablecoin_desc,
                  style: AppTypography.bodySm.copyWith(
                    color: tokens.textSubtitle,
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.space2),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    S.of(context).g_key_earn_best_apy,
                    style: AppTypography.captionSm.copyWith(
                      color: tokens.textSubtitle,
                    ),
                  ),
                  Text(
                    '${best.toStringAsFixed(2)}%',
                    style: AppTypography.headline.copyWith(
                      color: tokens.success,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: AppSpacing.space4),
        ..._entries.map((e) => _buildEntry(context, e)),
      ],
    );
  }

  Widget _buildEntry(BuildContext context, _StablecoinEarnEntry e) {
    final tokens = AppColorTokens.of(context);
    return Container(
      margin: EdgeInsets.only(bottom: 6.0),
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        color: tokens.bgSurface,
        borderRadius: BorderRadius.circular(AppSpacing.space4),
        border: Border.all(color: tokens.brand.withAlpha(40)),
      ),
      child: Row(
        children: [
          Container(
            width: 22.0,
            height: 22.0,
            decoration: BoxDecoration(
              color: tokens.success.withAlpha(28),
              borderRadius: BorderRadius.circular(6.0),
            ),
            child: Icon(
              Icons.attach_money,
              color: tokens.success,
              size: AppSpacing.space6,
            ),
          ),
          SizedBox(width: 6.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  e.reserve.symbol,
                  style: AppTypography.bodyStrong.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
                Text(
                  '${e.chainName} · TVL ${_formatUsd(e.reserve.totalLiquidityUsd)}',
                  style: AppTypography.caption.copyWith(
                    color: tokens.textSubtitle,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${e.reserve.supplyApy.toStringAsFixed(2)}% APY',
                style: AppTypography.bodyStrong.copyWith(color: tokens.success),
              ),
              SizedBox(height: AppSpacing.space2),
              // 44pt hit area around the unchanged small pill.
              AppTapArea(
                onTap: () => _openLending(e.chainId),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.space4,
                    vertical: AppSpacing.space2,
                  ),
                  decoration: BoxDecoration(
                    color: tokens.brandFill,
                    borderRadius: BorderRadius.circular(AppSpacing.space2),
                  ),
                  child: Text(
                    S.of(context).g_key_earn_stablecoin_deposit,
                    style: AppTypography.captionSm.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 紧凑 USD 金额（如 $1.2M / $345K）。
  static String _formatUsd(double v) {
    if (v >= 1e9) return '\$${(v / 1e9).toStringAsFixed(1)}B';
    if (v >= 1e6) return '\$${(v / 1e6).toStringAsFixed(1)}M';
    if (v >= 1e3) return '\$${(v / 1e3).toStringAsFixed(1)}K';
    return '\$${v.toStringAsFixed(0)}';
  }

  void _openLending(int chainId) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            LendingPage(chainId: chainId, walletAddress: widget.walletAddress),
      ),
    );
  }
}
