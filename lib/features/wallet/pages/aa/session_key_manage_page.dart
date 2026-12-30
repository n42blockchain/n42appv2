// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/sqlite/app_database.dart';
import 'package:n42_wallet/features/wallet/aa/models/smart_account.dart';
import 'package:n42_wallet/features/wallet/aa/repository/session_key_repository.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

import 'session_key_card.dart';
import 'session_key_models.dart';
import 'session_key_sheets.dart';

/// Session Key management page for a specific [SmartAccount].
///
/// Displays active / expired / revoked keys in a tab view. Users can:
/// - Browse existing authorisations with plain-language permission summaries
/// - Revoke an active key (optimistic UI update + local DB update)
/// - Create new keys via a guided wizard with preset permission templates
class SessionKeyManagePage extends StatefulWidget {
  final SmartAccount account;
  final SessionKeyRepository? repositoryForTesting;

  const SessionKeyManagePage({
    super.key,
    required this.account,
    this.repositoryForTesting,
  });

  @override
  State<SessionKeyManagePage> createState() => _SessionKeyManagePageState();
}

class _SessionKeyManagePageState extends State<SessionKeyManagePage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController = TabController(
    length: 3,
    vsync: this,
  );
  late final SessionKeyRepository _repository =
      widget.repositoryForTesting ?? SessionKeyRepository(AppDatabase());
  bool _isLoading = true;
  bool _loadFailed = false;
  List<SessionKeyData> _sessionKeys = [];

  @override
  void initState() {
    super.initState();
    _loadSessionKeys();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadSessionKeys() async {
    setState(() {
      _isLoading = true;
      _loadFailed = false;
    });
    try {
      final keys = await _repository.loadKeys(widget.account.chainId);
      if (!mounted) return;
      setState(() {
        _sessionKeys = keys;
        _isLoading = false;
      });
    } catch (e) {
      AppLogger.w('SessionKeyManage', '_loadSessionKeys error: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
          _loadFailed = true;
        });
      }
    }
  }

  List<SessionKeyData> _keysByStatus(SessionKeyStatus status) =>
      _sessionKeys.where((k) => k.status == status).toList();

  void _createNewSessionKey() {
    showAppSheet(
      context,
      builder: (context) => CreateSessionKeySheet(
        account: widget.account,
        repository: _repository,
        onCreated: (key) {
          if (!mounted) return;
          setState(() => _sessionKeys.insert(0, key));
          _tabController.animateTo(0); // jump to Active tab
        },
      ),
    );
  }

  Future<void> _performRevoke(SessionKeyData key) async {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(S.of(context).g_key_aa_revoking),
        duration: const Duration(seconds: 2),
      ),
    );

    final idx = _sessionKeys.indexWhere((k) => k.keyAddress == key.keyAddress);
    if (idx >= 0 && mounted) {
      setState(
        () =>
            _sessionKeys[idx] = key.copyWith(status: SessionKeyStatus.revoked),
      );
    }

    final ok = await _repository.revokeKey(
      key.keyAddress,
      widget.account.chainId,
    );
    if (!mounted) return;

    if (!ok) {
      final currentIndex = _sessionKeys.indexWhere(
        (item) => item.keyAddress == key.keyAddress,
      );
      if (currentIndex >= 0 &&
          _sessionKeys[currentIndex].status == SessionKeyStatus.revoked) {
        setState(() => _sessionKeys[currentIndex] = key);
      }
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok
              ? S.of(context).g_key_aa_revoked
              : S.of(context).g_key_aa_session_create_failed,
        ),
        backgroundColor: ok
            ? AppColorTokens.of(context).success
            : AppColorTokens.of(context).danger,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final activeKeys = _keysByStatus(SessionKeyStatus.active);
    final expiredKeys = _keysByStatus(SessionKeyStatus.expired);
    final revokedKeys = _keysByStatus(SessionKeyStatus.revoked);

    return Scaffold(
      appBar: AppBarWidget(text: s.g_key_aa_session_keys),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.space8,
                AppSpacing.space4,
                AppSpacing.space8,
                AppSpacing.space8,
              ),
              child: Text(
                s.g_key_aa_session_keys_desc,
                style: AppTypography.subheadline.copyWith(
                  color: c.textSecondary,
                ),
              ),
            ),
            TabBar(
              controller: _tabController,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              indicatorColor: c.brandFill,
              labelColor: c.textPrimary,
              unselectedLabelColor: c.textSecondary,
              labelStyle: AppTypography.subheadline.copyWith(
                fontWeight: FontWeight.w600,
              ),
              unselectedLabelStyle: AppTypography.subheadline,
              dividerColor: Colors.transparent,
              tabs: [
                Tab(text: '${s.g_key_aa_active} (${activeKeys.length})'),
                Tab(text: '${s.g_key_aa_expired} (${expiredKeys.length})'),
                Tab(
                  text: '${s.g_key_aa_revoked_status} (${revokedKeys.length})',
                ),
              ],
            ),
            Expanded(
              child: _isLoading
                  ? SingleChildScrollView(
                      padding: EdgeInsets.all(AppSpacing.space8),
                      child: const SectionSkeleton(),
                    )
                  : _loadFailed
                  ? _buildLoadFailed()
                  : _buildTabContent(activeKeys, expiredKeys, revokedKeys),
            ),
            PageActionBar(
              child: AppButton(
                label: s.g_key_aa_create_session,
                icon: Icons.add,
                onPressed: _createNewSessionKey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent(
    List<SessionKeyData> activeKeys,
    List<SessionKeyData> expiredKeys,
    List<SessionKeyData> revokedKeys,
  ) {
    return TabBarView(
      controller: _tabController,
      children: [
        _buildKeyList(activeKeys, showActions: true),
        _buildKeyList(expiredKeys, showActions: false),
        _buildKeyList(revokedKeys, showActions: false),
      ],
    );
  }

  Widget _buildKeyList(List<SessionKeyData> keys, {required bool showActions}) {
    if (keys.isEmpty) return _buildEmptyState();
    return ListView.builder(
      padding: EdgeInsets.all(AppSpacing.space8),
      itemCount: keys.length,
      itemBuilder: (context, index) => SessionKeyCard(
        keyData: keys[index],
        showActions: showActions,
        onRevoke: () => _performRevoke(keys[index]),
      ),
    );
  }

  Widget _buildLoadFailed() {
    final s = S.of(context);
    return SingleChildScrollView(
      child: AppEmptyState(
        icon: Icons.error_outline,
        title: s.g_key_aa_no_session_keys,
        message: s.g_key_5,
        action: AppButton(
          label: s.g_key_aa_retry,
          variant: AppButtonVariant.secondary,
          expand: false,
          onPressed: _loadSessionKeys,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return AppEmptyState(
      icon: Icons.key_off,
      title: S.of(context).g_key_aa_no_session_keys,
    );
  }
}
