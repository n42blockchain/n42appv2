// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

// ─── InfoCard ────────────────────────────────────────────────────────────────

/// 顶部 Token/链 信息卡片
class BatchInfoCard extends StatelessWidget {
  final String tokenSymbol;
  final String chainSymbol;
  final bool supportsMulticall;

  const BatchInfoCard({
    super.key,
    required this.tokenSymbol,
    required this.chainSymbol,
    required this.supportsMulticall,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppSpacing.space4),
      child: AppCard(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).g_ui_token_value(tokenSymbol),
                    style: AppTypography.body.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColorTokens.of(context).textPrimary,
                    ),
                  ),
                  SizedBox(height: AppSpacing.space2),
                  Text(
                    // Splitting a sentence by spaces breaks CJK; use a label.
                    '${S.of(context).g_key_aa_chain}: $chainSymbol',
                    style: AppTypography.caption.copyWith(
                      color: AppColorTokens.of(context).textSubtitle,
                    ),
                  ),
                ],
              ),
            ),
            if (supportsMulticall)
              const AppBadge(
                label: 'Multicall',
                tone: AppBadgeTone.success,
                icon: Icons.flash_on,
              ),
          ],
        ),
      ),
    );
  }
}

// ─── AddItemForm ─────────────────────────────────────────────────────────────

/// 添加转账记录的表单区域
class BatchAddItemForm extends StatelessWidget {
  final TextEditingController addressController;
  final TextEditingController amountController;
  final TextEditingController memoController;
  final String tokenSymbol;
  final VoidCallback onPasteAddress;
  final VoidCallback onAdd;

  const BatchAddItemForm({
    super.key,
    required this.addressController,
    required this.amountController,
    required this.memoController,
    required this.tokenSymbol,
    required this.onPasteAddress,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).g_key_batch_add_recipient,
              style: AppTypography.bodySm.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColorTokens.of(context).textPrimary,
              ),
            ),
            SizedBox(height: AppSpacing.space4),

            AppTextField(
              controller: addressController,
              hint: '0x...',
              label: S.of(context).g_key_address,
              suffix: IconButton(
                icon: const Icon(Icons.paste),
                onPressed: onPasteAddress,
                tooltip: S.of(context).g_key_166,
              ),
            ),
            SizedBox(height: AppSpacing.space4),

            Row(
              children: [
                Expanded(
                  child: AppTextField(
                    controller: amountController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    hint: '0.0',
                    label: S.of(context).g_key_44,
                    suffix: Padding(
                      padding: EdgeInsets.only(right: AppSpacing.space4),
                      child: Text(
                        tokenSymbol,
                        style: AppTypography.caption.copyWith(
                          color: AppColorTokens.of(context).textSubtitle,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: AppSpacing.space4),
                Expanded(
                  child: AppTextField(
                    controller: memoController,
                    hint: S.of(context).g_ui_optional,
                    label: S.of(context).g_ui_memo,
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.space4),

            AppButton(
              label: S.of(context).g_key_159,
              onPressed: onAdd,
              icon: Icons.add,
              variant: AppButtonVariant.secondary,
            ),
          ],
        ),
      ),
    );
  }
}
