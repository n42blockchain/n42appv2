// Copyright 2021-2026 N42 Inc. All rights reserved.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:n42_wallet/core/analytics/local_analytics.dart';
import 'package:n42_wallet/core/providers/core_providers.dart';
import 'package:n42_wallet/features/loyalty/loyalty_wallet_address.dart';
import 'package:n42_wallet/features/wallet/n42_wallet_bridge.dart';
import 'package:n42_wallet/features/wallet/presentation/providers/wallet_providers.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/component/pages/setting_share.dart';
import 'package:n42_wallet/features/loyalty/models/loyalty_models.dart';
import 'package:n42_wallet/features/loyalty/services/loyalty_service.dart';
import 'package:n42_wallet/generated/l10n.dart';

const _offchain = bool.fromEnvironment('LOYALTY_OFFCHAIN', defaultValue: true);

void openLoyaltyWalletPage(BuildContext context, WidgetRef ref) {
  final owner =
      ref.read(currentUserProvider)?.uuid ??
      (_offchain ? ref.read(wapBridgeProvider).userUUID : null);
  Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (_) => LoyaltyWalletPage(ownerUuid: owner),
    ),
  );
}

class LoyaltyWalletPage extends ConsumerWidget {
  const LoyaltyWalletPage({super.key, required this.ownerUuid, this.service});

  final String? ownerUuid;
  final LoyaltyService? service;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final wallet = ref.watch(wapBridgeProvider);
    final offchain = service?.offchain ?? _offchain;
    final currentOwner = user?.uuid ?? (offchain ? wallet.userUUID : null);
    var address = '';
    if (ownerUuid?.isNotEmpty == true &&
        currentOwner == ownerUuid &&
        wallet.walletDataOwnerUuid == ownerUuid) {
      // A previous wallet's list can remain visible during a rebuild.
      if (wallet.hasCurrentCoinModels) {
        // The personal-sign bridge uses the first native ETH model.
        address = selectLoyaltyWalletAddress(
          offchain
              ? wallet.coinModels
                    .where(
                      (coin) =>
                          coin.coin['coinType'] == 'ETH' &&
                          coin.coin['isContract'] != true,
                    )
                    .take(1)
              : wallet.coinList,
        );
      }
    }
    return LoyaltyHomePage(walletAddress: address, service: service);
  }
}

class LoyaltyHomePage extends StatefulWidget {
  const LoyaltyHomePage({super.key, required this.walletAddress, this.service});

  final String walletAddress;
  final LoyaltyService? service;

  @override
  State<LoyaltyHomePage> createState() => _LoyaltyHomePageState();
}

class _LoyaltyHomePageState extends State<LoyaltyHomePage> {
  late final LoyaltyService _service =
      widget.service ?? LoyaltyService(offchain: _offchain);
  late final bool _ownsService = widget.service == null;
  LoyaltySnapshot? _snapshot;
  CompleteMetric Function(ProductMetric)? _baseline;
  int _loadGeneration = 0;
  int _walletGeneration = 0;
  bool _loading = true;
  bool _checkingIn = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(LoyaltyHomePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.walletAddress != oldWidget.walletAddress) {
      _walletGeneration++;
      unawaited(_service.logout());
      _checkingIn = false;
      _baseline = null;
      _snapshot = null;
      _load();
    }
  }

  @override
  void dispose() {
    if (_ownsService) _service.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final generation = ++_loadGeneration;
    if (widget.walletAddress.trim().isEmpty) {
      setState(() {
        _loading = false;
        // _load 由 initState 调起，此处不能用 S.of(context)（会触发
        // dependOnInheritedWidgetOfExactType 断言）。
        _error = S.current.g_key_loyalty_no_wallet;
      });
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    if (!_service.signedIn) {
      setState(() => _loading = false);
      return;
    }
    final capture = LocalAnalytics.instance.capture();
    final previous = _snapshot;
    final finish = _baseline?.call(ProductMetric.rewardRedeem);
    try {
      final snapshot = await _service.load(widget.walletAddress);
      if (!mounted || generation != _loadGeneration) return;
      if (previous != null && finish != null) {
        final result = _redemptionOutcome(previous, snapshot);
        if (result != null) finish(result);
      }
      _baseline = capture;
      setState(() => _snapshot = snapshot);
    } catch (error) {
      if (mounted && generation == _loadGeneration) {
        setState(() => _error = error.toString());
      }
    } finally {
      if (mounted && generation == _loadGeneration) {
        setState(() => _loading = false);
      }
    }
  }

  // Count a refresh with new redemption activity, never an inferred
  // expense. IDs stay in the existing page model and never enter analytics.
  ProductResult? _redemptionOutcome(
    LoyaltySnapshot before,
    LoyaltySnapshot after,
  ) {
    if (before.failedSections.contains('/history') ||
        after.failedSections.contains('/history') ||
        before.history.isEmpty) {
      return null;
    }
    final delta = after.account.usedPoints - before.account.usedPoints;
    if (delta <= 0) return null;
    final latest = before.history
        .map((e) => e.createdAt)
        .whereType<DateTime>()
        .fold<DateTime?>(null, (a, b) => a == null || b.isAfter(a) ? b : a);
    if (latest == null) return null;
    ProductResult? outcome;
    for (final entry in after.history) {
      if (entry.points < 0 &&
          -entry.points <= delta &&
          entry.id.isNotEmpty &&
          entry.createdAt?.isAfter(latest) == true &&
          before.history.every((old) => old.id != entry.id)) {
        if (entry.isConfirmedRedemption) return ProductResult.success;
        if (entry.isUnconfirmedRedemption) outcome = ProductResult.unknown;
      }
    }
    return outcome;
  }

  Future<void> _login() async {
    if (_loading || _service.signedIn) return;
    final generation = _walletGeneration;
    final address = widget.walletAddress.toLowerCase();
    bool current() => mounted && generation == _walletGeneration;
    setState(() {
      _error = null;
      _loading = true;
    });
    try {
      await _service.signIn(address, (message) async {
        if (!current()) return null;
        final s = S.of(context);
        final approved = await showDialog<bool>(
          context: context,
          builder: (dialog) => AlertDialog(
            title: Text(s.g_key_loyalty_offchain),
            content: SingleChildScrollView(child: SelectableText(message)),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialog, false),
                child: Text(s.g_key_79),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(dialog, true),
                child: Text(s.g_key_msgsign_btn),
              ),
            ],
          ),
        );
        if (!current() || approved != true) return null;
        final bridge = N42WalletBridge();
        if (bridge.walletAddress?.toLowerCase() != address) {
          throw StateError('wallet changed');
        }
        final signature = await bridge.signMessage(message);
        if (!current()) return null;
        if (signature == null ||
            bridge.walletAddress?.toLowerCase() != address) {
          throw StateError('signing unavailable');
        }
        return signature;
      });
      if (current() && _service.signedIn) await _load();
    } catch (_) {
      if (current()) setState(() => _error = S.current.g_ui3_idhub_sign_failed);
    } finally {
      if (current()) setState(() => _loading = false);
    }
  }

  Future<void> _checkIn() async {
    if (_checkingIn || _snapshot?.checkedInToday == true) return;
    final generation = _walletGeneration;
    setState(() => _checkingIn = true);
    try {
      final result = await _service.checkIn(widget.walletAddress);
      if (!mounted || generation != _walletGeneration) return;
      final tx = result.transactionHash;
      final s = S.of(context);
      final label = _service.offchain
          ? s.g_key_loyalty_offchain
          : s.g_key_loyalty_checkin_success;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '$label +${result.points}'
            '${tx == null ? '' : '\n$tx'}',
          ),
          action: tx == null
              ? null
              : SnackBarAction(
                  label: S.of(context).g_key_loyalty_copy,
                  onPressed: () => Clipboard.setData(ClipboardData(text: tx)),
                ),
        ),
      );
      await _load();
    } catch (error) {
      if (!mounted || generation != _walletGeneration) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${S.of(context).g_key_loyalty_checkin_failed}: $error',
          ),
        ),
      );
    } finally {
      if (mounted && generation == _walletGeneration) {
        setState(() => _checkingIn = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _service.offchain ? 3 : 5,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            _service.offchain
                ? S.of(context).g_key_loyalty_offchain
                : S.of(context).g_key_loyalty_title,
          ),
          actions: [
            IconButton(
              tooltip: MaterialLocalizations.of(context)
                  .refreshIndicatorSemanticLabel,
              onPressed: _loading || !_service.signedIn ? null : _load,
              icon: const Icon(Icons.refresh_rounded),
            ),
          ],
        ),
        body: _buildBody(),
      ),
    );
  }

  Widget _buildBody() {
    if (_loading && _snapshot == null) {
      return const _LoyaltySkeleton();
    }
    if (!_service.signedIn && widget.walletAddress.isNotEmpty) {
      final s = S.of(context);
      return Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Text(
                s.g_key_loyalty_offchain,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),
              SelectableText(widget.walletAddress, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              if (_error != null) Text(s.g_ui3_idhub_sign_failed),
              FilledButton(
                onPressed: _loading ? null : _login,
                child: Text(s.g_ui3_idhub_sign_in),
              ),
            ],
          ),
        ),
      );
    }
    if (_snapshot == null) {
      return _LoyaltyStatusView(
        icon: Icons.cloud_off_rounded,
        title: S.of(context).g_key_loyalty_unavailable,
        message: _error,
        onRetry: _load,
      );
    }
    final snapshot = _snapshot!;
    final dailyPoints = snapshot.tasks
        .where((task) => task.id == 'daily-checkin')
        .map((task) => task.points)
        .firstOrNull;
    return Column(
      children: [
        if (_error != null) _ServiceBanner(message: _error!),
        _PointsHeader(account: snapshot.account),
        _CheckInRow(
          checkedIn: snapshot.checkedInToday,
          points: dailyPoints,
          loading: _checkingIn,
          onPressed: _checkIn,
        ),
        TabBar(
          isScrollable: true,
          dividerColor: Colors.transparent,
          tabs: [
            Tab(text: S.of(context).g_key_loyalty_tasks),
            if (!_service.offchain)
              Tab(text: S.of(context).g_key_loyalty_referral),
            Tab(text: S.of(context).g_key_loyalty_history),
            Tab(text: S.of(context).g_key_loyalty_leaderboard),
            if (!_service.offchain)
              Tab(text: S.of(context).g_key_loyalty_rewards),
          ],
        ),
        Expanded(
          child: TabBarView(
            children: [
              _TasksList(tasks: snapshot.tasks),
              if (!_service.offchain)
                _ReferralsList(
                  snapshot.referrals,
                  onRetry: snapshot.failedSections.contains('/referral/list')
                      ? _load
                      : null,
                ),
              _section('/history', _HistoryList(history: snapshot.history)),
              _section(
                '/leaderboard',
                _LeaderboardList(entries: snapshot.leaderboard),
              ),
              if (!_service.offchain)
                _section('/rewards', _RewardsList(rewards: snapshot.rewards)),
            ],
          ),
        ),
      ],
    );
  }

  /// A section whose request failed says so instead of looking empty.
  Widget _section(String path, Widget list) {
    if (!_snapshot!.failedSections.contains(path)) return list;
    return _LoyaltyStatusView(
      icon: Icons.cloud_off_rounded,
      title: S.of(context).g_key_loyalty_unavailable,
      onRetry: _load,
    );
  }
}

class _PointsHeader extends StatelessWidget {
  const _PointsHeader({required this.account});

  final LoyaltyAccount account;

  @override
  Widget build(BuildContext context) {
    final colors = AppColorTokens.of(context);
    final s = S.of(context);
    final note = AppTypography.footnote.copyWith(color: colors.textSecondary);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space12,
      ),
      child: Column(
        children: [
          Text(s.g_key_loyalty_available_points, style: note),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '${account.availablePoints}',
              style: AppTypography.hero.copyWith(color: colors.textPrimary),
            ),
          ),
          Text(
            '${s.g_key_loyalty_total_earned} ${account.totalPoints}'
            ' · ${s.g_key_loyalty_used} ${account.usedPoints}',
            textAlign: TextAlign.center,
            style: note,
          ),
        ],
      ),
    );
  }
}

class _CheckInRow extends StatelessWidget {
  const _CheckInRow({
    required this.checkedIn,
    required this.points,
    required this.loading,
    required this.onPressed,
  });

  final bool checkedIn;
  final int? points;
  final bool loading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = AppColorTokens.of(context);
    return ListTile(
      contentPadding: AppSpacing.pageHorizontal,
      leading: Icon(
        checkedIn ? Icons.check_circle_rounded : Icons.calendar_today_rounded,
        color: colors.textOnTintOf(
          checkedIn ? colors.success : colors.brand,
          alpha: 0,
        ),
      ),
      title: Text(S.of(context).g_key_loyalty_daily_checkin),
      subtitle: Text(
        checkedIn
            ? S.of(context).g_key_loyalty_checked_today
            : points == null
            ? S.of(context).g_key_loyalty_daily_checkin
            : S.of(context).g_key_loyalty_earn_points(points!),
      ),
      trailing: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: colors.brandFill,
          foregroundColor: colors.onBrandFill,
          minimumSize: Size(AppTouch.target, AppTouch.target),
        ),
        onPressed: checkedIn || loading ? null : onPressed,
        child: loading
            ? const SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : Text(
                checkedIn
                    ? S.of(context).g_key_loyalty_checkin_done
                    : S.of(context).g_key_loyalty_checkin_btn,
              ),
      ),
    );
  }
}

class _TasksList extends StatelessWidget {
  const _TasksList({required this.tasks});
  final List<LoyaltyTask> tasks;

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty)
      return _LoyaltyStatusView(title: S.of(context).g_key_loyalty_no_tasks);
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
      itemCount: tasks.length,
      itemBuilder: (_, index) {
        final task = tasks[index];
        return ListTile(
          leading: Icon(
            task.status == LoyaltyTaskStatus.completed
                ? Icons.check_circle_rounded
                : Icons.radio_button_unchecked_rounded,
          ),
          title: Text(task.title),
          subtitle: Text(task.description),
          trailing: _Points('+${task.points}'),
        );
      },
    );
  }
}

class _ReferralsList extends StatelessWidget {
  const _ReferralsList(this.referrals, {this.onRetry});
  final List<LoyaltyReferral> referrals;

  /// Given if the list couldn't be read. Inviting works without it.
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
      itemCount: referrals.length + (onRetry == null ? 1 : 2),
      itemBuilder: (_, index) {
        if (index == 0) {
          return ListTile(
            leading: const Icon(Icons.ios_share_rounded),
            title: Text(S.of(context).g_key_loyalty_invite_friends),
            subtitle: Text(
              referrals.isEmpty && onRetry == null
                  ? S.of(context).g_key_loyalty_no_referrals
                  : S.of(context).g_key_loyalty_invite_description,
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingShare()),
            ),
          );
        }
        if (index > referrals.length) {
          return _LoyaltyStatusView(
            icon: Icons.cloud_off_rounded,
            title: S.of(context).g_key_loyalty_unavailable,
            onRetry: onRetry,
          );
        }
        final referral = referrals[index - 1];
        return ListTile(
          leading: const Icon(Icons.person_add_alt_1_rounded),
          title: Text(_shortAddress(referral.address)),
          trailing: _Points('+${referral.pointsEarned}'),
        );
      },
    );
  }
}

class _HistoryList extends StatelessWidget {
  const _HistoryList({required this.history});
  final List<LoyaltyHistoryItem> history;

  @override
  Widget build(BuildContext context) {
    if (history.isEmpty) {
      return _LoyaltyStatusView(title: S.of(context).g_key_loyalty_no_history);
    }
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
      itemCount: history.length,
      itemBuilder: (_, index) {
        final item = history[index];
        final positive = item.points >= 0;
        return ListTile(
          leading: Icon(
            positive ? Icons.add_circle_outline : Icons.remove_circle_outline,
          ),
          title: Text(item.description),
          subtitle: item.createdAt == null
              ? null
              : Text(
                  MaterialLocalizations.of(context)
                      .formatMediumDate(item.createdAt!),
                ),
          trailing: _Points('${positive ? '+' : ''}${item.points}'),
        );
      },
    );
  }
}

class _LeaderboardList extends StatelessWidget {
  const _LeaderboardList({required this.entries});
  final List<LoyaltyLeaderboardEntry> entries;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return _LoyaltyStatusView(
        title: S.of(context).g_key_loyalty_empty_leaderboard,
      );
    }
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
      itemCount: entries.length,
      itemBuilder: (_, index) {
        final entry = entries[index];
        return ListTile(
          leading: SizedBox(width: 32, child: Text('#${entry.rank}')),
          title: Text(_shortAddress(entry.address)),
          trailing: _Points('${entry.points}'),
        );
      },
    );
  }
}

class _RewardsList extends StatelessWidget {
  const _RewardsList({required this.rewards});
  final List<LoyaltyReward> rewards;

  @override
  Widget build(BuildContext context) {
    if (rewards.isEmpty) {
      return _LoyaltyStatusView(title: S.of(context).g_key_loyalty_no_rewards);
    }
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
      itemCount: rewards.length,
      itemBuilder: (_, index) {
        final reward = rewards[index];
        return ListTile(
          leading: const Icon(Icons.card_giftcard_rounded),
          title: Text(reward.name),
          subtitle: Text(reward.description),
          trailing: _Points('${reward.pointsCost}'),
        );
      },
    );
  }
}

class _Points extends StatelessWidget {
  const _Points(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: AppTypography.headline.copyWith(
      color: AppColorTokens.of(context).textPrimary,
      fontFeatures: const [FontFeature.tabularFigures()],
    ),
  );
}

class _ServiceBanner extends StatelessWidget {
  const _ServiceBanner({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = AppColorTokens.of(context);
    return Container(
      width: double.infinity,
      margin: AppSpacing.pageHorizontal,
      decoration: BoxDecoration(
        color: colors.warning.withValues(alpha: 0.12),
        borderRadius: AppRadius.brMd,
      ),
      padding: EdgeInsets.all(AppSpacing.space6),
      child: Text(
        '${S.of(context).g_key_loyalty_unavailable}\n$message',
        textAlign: TextAlign.center,
        style: AppTypography.footnote.copyWith(color: colors.textPrimary),
      ),
    );
  }
}

class _LoyaltyStatusView extends StatelessWidget {
  const _LoyaltyStatusView({
    this.icon = Icons.inbox_outlined,
    required this.title,
    this.message,
    this.onRetry,
  });
  final IconData icon;
  final String title;
  final String? message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: AppEmptyState(
          icon: icon,
          title: title,
          message: message,
          action: onRetry == null
              ? null
              : AppButton(
                  label: S.of(context).g_key_retry,
                  variant: AppButtonVariant.secondary,
                  expand: false,
                  onPressed: onRetry,
                ),
        ),
      ),
    );
  }
}

/// Static placeholder with the shape of the loaded page.
class _LoyaltySkeleton extends StatelessWidget {
  const _LoyaltySkeleton();

  @override
  Widget build(BuildContext context) {
    final fill = AppColorTokens.of(context).disabledBg;
    Widget bar(double width, double height) => Container(
      width: width,
      height: height,
      margin: EdgeInsets.symmetric(vertical: AppSpacing.space4),
      decoration: BoxDecoration(color: fill, borderRadius: AppRadius.brPill),
    );
    return ListView(
      padding: EdgeInsets.all(AppSpacing.space8),
      children: [
        SizedBox(height: AppSpacing.space8),
        Center(child: bar(140, 40)),
        Center(child: bar(200, 14)),
        SizedBox(height: AppSpacing.space12),
        for (var i = 0; i < 6; i++)
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [bar(150, 14), bar(220, 14)],
                ),
              ),
              bar(48, 14),
            ],
          ),
      ],
    );
  }
}

String _shortAddress(String value) {
  if (value.length <= 14) return value;
  return '${value.substring(0, 8)}...${value.substring(value.length - 6)}';
}
