// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/paymaster_option_card.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

/// Paymaster 选择底部弹层
///
/// 展示可选的 Paymaster 方案（自付 / 赞助），选中后回调给主页面。
class PaymasterSelectionSheet extends StatelessWidget {
  final PaymasterOption selected;
  final ValueChanged<PaymasterOption> onSelect;

  const PaymasterSelectionSheet({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final options = [PaymasterOption.none, PaymasterOption.sponsored];

    return Padding(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              S.of(context).g_key_aa_gas_payment,
              style: AppTypography.headline.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColorTokens.of(context).textPrimary,
              ),
            ),
            SizedBox(height: AppSpacing.space4),
            SectionGroup(
              children: [
                for (final option in options)
                  PaymasterOptionCard(
                    option: option,
                    isSelected: option.type == selected.type,
                    onTap: () => onSelect(option),
                  ),
              ],
            ),
            SizedBox(height: AppSpacing.space2),
          ],
        ),
      ),
    );
  }
}
