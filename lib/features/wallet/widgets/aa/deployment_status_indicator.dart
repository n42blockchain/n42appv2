// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/aa/models/smart_account.dart';

/// 智能账户部署状态指示器
class DeploymentStatusIndicator extends StatelessWidget {
  final SmartAccountState state;
  final bool showLabel;

  const DeploymentStatusIndicator({
    super.key,
    required this.state,
    this.showLabel = true,
  });

  @override
  Widget build(BuildContext context) {
    final leading = _buildStatusIcon(context);
    if (!showLabel) {
      return Container(
        width: 24.0,
        height: 24.0,
        decoration: BoxDecoration(
          color: _getStatusColor(context).withValues(alpha: 0.12),
          borderRadius: AppRadius.brPill,
        ),
        child: Center(child: leading),
      );
    }

    return AppBadge(
      label: _getStatusText(context),
      tone: _tone,
      leading: leading,
    );
  }

  AppBadgeTone get _tone => switch (state) {
    SmartAccountState.notDeployed => AppBadgeTone.neutral,
    SmartAccountState.deploying => AppBadgeTone.warning,
    SmartAccountState.deployed => AppBadgeTone.success,
    SmartAccountState.error => AppBadgeTone.danger,
  };

  Widget _buildStatusIcon(BuildContext context) {
    switch (state) {
      case SmartAccountState.notDeployed:
        return Icon(
          Icons.radio_button_unchecked,
          size: 12.0,
          color: _getStatusColor(context),
        );
      case SmartAccountState.deploying:
        return SizedBox(
          width: 12.0,
          height: 12.0,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation(_getStatusColor(context)),
          ),
        );
      case SmartAccountState.deployed:
        return Icon(
          Icons.check_circle,
          size: 12.0,
          color: _getStatusColor(context),
        );
      case SmartAccountState.error:
        return Icon(Icons.error, size: 12.0, color: _getStatusColor(context));
    }
  }

  Color _getStatusColor(BuildContext context) {
    final c = AppColorTokens.of(context);
    switch (state) {
      case SmartAccountState.notDeployed:
        // Also the label color: tertiary is too faint for text.
        return c.textSubtitle;
      case SmartAccountState.deploying:
        return c.warning;
      case SmartAccountState.deployed:
        return c.success;
      case SmartAccountState.error:
        return c.danger;
    }
  }

  String _getStatusText(BuildContext context) {
    switch (state) {
      case SmartAccountState.notDeployed:
        return S.of(context).g_key_aa_not_deployed;
      case SmartAccountState.deploying:
        return S.of(context).g_key_aa_deploying;
      case SmartAccountState.deployed:
        return S.of(context).g_key_aa_deployed;
      case SmartAccountState.error:
        return S.of(context).g_key_aa_error;
    }
  }
}
