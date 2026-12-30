// Copyright 2021-2026 N42 Inc. All rights reserved.

import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/security/phishing_detector.dart';
import 'package:n42_wallet/core/security/phishing_warning_dialog.dart';
import 'package:n42_wallet/features/airdrop/models/airdrop_campaign.dart';
import 'package:n42_wallet/features/airdrop/services/airdrop_service.dart';
import 'package:n42_wallet/features/wallet/pages/batch_transfer/batch_transfer_select_page.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:url_launcher/url_launcher.dart';

class AirdropHomePage extends StatefulWidget {
  const AirdropHomePage({super.key, required this.walletAddress, this.service});

  final String walletAddress;
  final AirdropService? service;

  @override
  State<AirdropHomePage> createState() => _AirdropHomePageState();
}

class _AirdropHomePageState extends State<AirdropHomePage> {
  late final AirdropService _service = widget.service ?? AirdropService();
  late final bool _ownsService = widget.service == null;
  List<AirdropCampaign> _campaigns = const [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    if (_ownsService) _service.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final campaigns = await _service.getCampaigns(
        walletAddress: widget.walletAddress,
      );
      if (!mounted) return;
      setState(() => _campaigns = campaigns);
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = error.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _open(Uri url) async {
    if (PhishingDetector.instance.checkUrl(url.toString()) ==
        PhishingCheckResult.phishing) {
      final proceed = await showPhishingWarningDialog(context, url.toString());
      if (proceed != true || !mounted) return;
      PhishingDetector.instance.allowForSession(url.toString());
    }
    // 无 URL 处理器的设备上 launchUrl 会抛 PlatformException，未捕获会直接
    // 崩掉整页；失败与「打不开」走同一条提示。
    final finish = LocalAnalytics.instance.start(ProductMetric.airdropClaim);
    bool opened;
    try {
      opened = await launchUrl(url, mode: LaunchMode.externalApplication);
    } catch (_) {
      opened = false;
    }
    // A successful external launch provides no evidence of a claim.
    finish(opened ? ProductResult.unknown : ProductResult.failed);
    if (!opened && mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(S.of(context).g_key_error_4)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColorTokens.of(context);
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(S.of(context).g_key_airdrop_title),
          actions: [
            IconButton(
              tooltip: MaterialLocalizations.of(context)
                  .refreshIndicatorSemanticLabel,
              onPressed: _loading ? null : _load,
              icon: const Icon(Icons.refresh_rounded),
            ),
          ],
          bottom: TabBar(
            dividerColor: Colors.transparent,
            tabs: [
              Tab(text: S.of(context).g_key_airdrop_discover),
              Tab(text: S.of(context).g_key_airdrop_sources),
              Tab(text: S.of(context).g_key_airdrop_distribute),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildDiscover(colors),
            _buildSources(colors),
            _buildDistribute(colors),
          ],
        ),
      ),
    );
  }

  Widget _buildDiscover(AppColorTokens colors) {
    if (_loading && _campaigns.isEmpty) return const _CampaignSkeleton();
    if (_campaigns.isEmpty) {
      final s = S.of(context);
      final failed = _error != null;
      return RefreshIndicator(
        onRefresh: _load,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: AppEmptyState(
                icon: failed ? Icons.cloud_off_rounded : Icons.inbox_outlined,
                title: failed ? s.g_key_5 : s.g_key_airdrop_no_airdrops,
                message: failed
                    ? '${s.g_iap_check_network}\n$_error'
                    : s.g_key_airdrop_sources_hint,
                action: failed
                    ? AppButton(
                        label: s.g_key_retry,
                        expand: false,
                        onPressed: _load,
                      )
                    : null,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.all(AppSpacing.space8),
        itemCount: _campaigns.length + (_error == null ? 0 : 1),
        separatorBuilder: (_, _) => SizedBox(height: AppSpacing.space4),
        itemBuilder: (context, index) {
          if (_error != null && index == 0) {
            return _InlineWarning(message: _error!);
          }
          final campaign = _campaigns[index - (_error == null ? 0 : 1)];
          return _CampaignTile(campaign: campaign, onOpen: _open);
        },
      ),
    );
  }

  Widget _buildSources(AppColorTokens colors) {
    return ListView(
      padding: EdgeInsets.all(AppSpacing.space8),
      children: [
        _InlineWarning(message: S.of(context).g_key_airdrop_thirdparty_warning),
        SizedBox(height: AppSpacing.space8),
        AppCard(
          padding: EdgeInsets.zero,
          child: Material(
            type: MaterialType.transparency,
            borderRadius: AppRadius.brXl,
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (final source in AirdropService.sources)
                  ListTile(
                    minTileHeight: 64,
                    title: Text(source.name),
                    subtitle: Text('${source.description}\n${source.url.host}'),
                    trailing: Icon(
                      Icons.open_in_new_rounded,
                      size: 20,
                      color: colors.textSecondary,
                    ),
                    onTap: () => _open(source.url),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDistribute(AppColorTokens colors) {
    final s = S.of(context);
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                child: AppEmptyState(
                  icon: Icons.send_to_mobile_rounded,
                  title: s.g_key_batch_title,
                  message: s.g_key_batch_send_multiple,
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(AppSpacing.space8),
            child: AppButton(
              label: s.g_key_batch_select_token,
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const BatchTransferSelectPage(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CampaignTile extends StatelessWidget {
  const _CampaignTile({required this.campaign, required this.onOpen});

  final AirdropCampaign campaign;
  final ValueChanged<Uri> onOpen;

  @override
  Widget build(BuildContext context) {
    final colors = AppColorTokens.of(context);
    final status = switch (campaign.status) {
      AirdropCampaignStatus.active => S.of(context).g_key_airdrop_active,
      AirdropCampaignStatus.upcoming => S.of(context).g_key_airdrop_upcoming,
      AirdropCampaignStatus.ended => S.of(context).g_key_airdrop_expired,
      AirdropCampaignStatus.unknown => S.of(context).g_key_airdrop_pending,
    };
    final note = AppTypography.footnote.copyWith(color: colors.textSecondary);
    return Material(
      color: colors.bgSurface,
      borderRadius: AppRadius.brXl,
      child: InkWell(
        borderRadius: AppRadius.brXl,
        onTap: campaign.claimUrl == null
            ? null
            : () => onOpen(campaign.claimUrl!),
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      campaign.name,
                      style: AppTypography.headline.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                  SizedBox(width: AppSpacing.space4),
                  AppBadge(
                    label: status,
                    tone: switch (campaign.status) {
                      AirdropCampaignStatus.active => AppBadgeTone.success,
                      AirdropCampaignStatus.upcoming => AppBadgeTone.brand,
                      _ => AppBadgeTone.neutral,
                    },
                  ),
                ],
              ),
              if (campaign.description.isNotEmpty) ...[
                SizedBox(height: AppSpacing.space4),
                Text(
                  campaign.description,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.subheadline.copyWith(
                    color: colors.textSecondary,
                  ),
                ),
              ],
              SizedBox(height: AppSpacing.space6),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      [
                        campaign.sourceName,
                        ?campaign.symbol,
                      ].where((v) => v.isNotEmpty).join(' · '),
                      style: note,
                    ),
                  ),
                  if (campaign.canOpenClaim)
                    Icon(
                      Icons.open_in_new_rounded,
                      size: 20,
                      color: colors.textSecondary,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CampaignSkeleton extends StatelessWidget {
  const _CampaignSkeleton();

  @override
  Widget build(BuildContext context) {
    final fill = AppColorTokens.of(context).disabledBg;
    Widget bar(double width) => Container(
      width: width,
      height: 14,
      margin: EdgeInsets.only(bottom: AppSpacing.space6),
      decoration: BoxDecoration(color: fill, borderRadius: AppRadius.brPill),
    );
    return ListView.separated(
      padding: EdgeInsets.all(AppSpacing.space8),
      itemCount: 5,
      separatorBuilder: (_, _) => SizedBox(height: AppSpacing.space4),
      itemBuilder: (_, _) => AppCard(
        padding: EdgeInsets.all(AppSpacing.space8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [bar(160), bar(double.infinity), bar(96)],
        ),
      ),
    );
  }
}

class _InlineWarning extends StatelessWidget {
  const _InlineWarning({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = AppColorTokens.of(context);
    return Container(
      padding: EdgeInsets.all(AppSpacing.space8),
      decoration: BoxDecoration(
        color: colors.warning.withValues(alpha: 0.12),
        borderRadius: AppRadius.brMd,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.warning_amber_rounded,
            size: 20,
            color: colors.textOnTintOf(colors.warning),
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              message,
              style: AppTypography.footnote.copyWith(color: colors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
