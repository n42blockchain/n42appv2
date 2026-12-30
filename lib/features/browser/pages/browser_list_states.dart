// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// What the bookmark and history lists show while they have no rows: a
/// skeleton on the first load, an error with retry, or the empty state.
/// It scrolls so pull-to-refresh works in every one of them.
class BrowserListPlaceholder extends StatelessWidget {
  const BrowserListPlaceholder({
    super.key,
    required this.loading,
    required this.failed,
    required this.icon,
    required this.onRetry,
  });

  final bool loading;
  final bool failed;
  final IconData icon;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (loading) return const _Skeleton();
    final s = S.of(context);
    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: AppEmptyState(
            icon: failed ? Icons.error_outline_rounded : icon,
            title: failed ? s.g_key_5 : s.g_key_132,
            action: AppButton(
              label: s.g_key_retry,
              variant: AppButtonVariant.secondary,
              expand: false,
              onPressed: onRetry,
            ),
          ),
        ),
      ],
    );
  }
}

class _Skeleton extends StatelessWidget {
  const _Skeleton();

  @override
  Widget build(BuildContext context) {
    final fill = AppColorTokens.of(context).disabledBg;
    Widget bar(double width) => Container(
      width: width,
      height: 12,
      decoration: BoxDecoration(color: fill, borderRadius: AppRadius.brPill),
    );
    return ListView.builder(
      itemCount: 8,
      itemBuilder: (_, _) => Padding(
        padding: EdgeInsets.all(AppSpacing.space8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            bar(160),
            SizedBox(height: AppSpacing.space4),
            bar(240),
          ],
        ),
      ),
    );
  }
}

/// Last row of a paged list: "no more", or a spinner while a page loads.
class BrowserListFooter extends StatelessWidget {
  const BrowserListFooter({
    super.key,
    required this.lastPage,
    required this.loading,
  });

  final bool lastPage;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (!lastPage && loading) ...[
            const SizedBox.square(
              dimension: 16,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            SizedBox(width: AppSpacing.space4),
          ],
          Text(
            lastPage ? S.of(context).g_key_105 : S.of(context).g_key_106,
            style: AppTypography.footnote.copyWith(color: c.textSecondary),
          ),
        ],
      ),
    );
  }
}
