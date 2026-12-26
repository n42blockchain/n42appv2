// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/services/ens_registration_service.dart';

/// ENS 搜索输入栏
///
/// 包含输入框、.eth 后缀标签和名称格式校验提示
class EnsSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final String searchQuery;
  final EnsRegistrationService ensService;

  const EnsSearchBar({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.searchQuery,
    required this.ensService,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space4,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInputRow(context),
          if (searchQuery.isNotEmpty && !ensService.isValidEnsName(searchQuery))
            Padding(
              padding: EdgeInsets.only(top: AppSpacing.space2),
              child: Text(
                S.of(context).g_key_ens_invalid_name,
                style: AppTypography.footnote.copyWith(
                  color: AppColorTokens.of(context).danger,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInputRow(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColorTokens.of(context).bgSurface,
        borderRadius: AppRadius.brLg,
      ),
      child: Row(
        children: [
          SizedBox(width: AppSpacing.space4),
          Icon(
            Icons.search,
            color: AppColorTokens.of(context).textSubtitle,
            size: 20,
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              onChanged: onChanged,
              style: AppTypography.body.copyWith(
                color: AppColorTokens.of(context).textPrimary,
              ),
              decoration: InputDecoration(
                hintText: S.of(context).g_key_ens_search_hint,
                hintStyle: AppTypography.body.copyWith(
                  color: AppColorTokens.of(context).textSubtitle,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  vertical: AppSpacing.space6,
                ),
              ),
            ),
          ),
          // .eth 后缀标签（只读状态，走设计系统徽章）
          AppBadge(label: '.eth', tone: AppBadgeTone.brand),
          SizedBox(width: AppSpacing.space4),
        ],
      ),
    );
  }
}
