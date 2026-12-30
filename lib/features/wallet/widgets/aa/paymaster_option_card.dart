// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

/// Paymaster 类型
enum PaymasterType {
  /// 不使用 Paymaster (用户自付 Gas)
  none,

  /// 免费 Paymaster (Gas 由协议赞助)
  sponsored,

  /// ERC20 Paymaster (使用 ERC20 代币支付 Gas)
  erc20,
}

/// Paymaster 选项数据
class PaymasterOption {
  final PaymasterType type;
  final String? tokenSymbol;
  final String? tokenAddress;

  /// Token decimals for ERC-20 paymaster (e.g. 6 for USDC/USDT, 18 for DAI)
  final int? decimals;
  final double? exchangeRate; // 1 ETH = X token
  /// Human-readable estimated gas cost in the token, e.g. "1.23 USDC"
  final String? estimatedCost;
  final bool isAvailable;
  final String? unavailableReason;

  const PaymasterOption({
    required this.type,
    this.tokenSymbol,
    this.tokenAddress,
    this.decimals,
    this.exchangeRate,
    this.estimatedCost,
    this.isAvailable = true,
    this.unavailableReason,
  });

  static const none = PaymasterOption(type: PaymasterType.none);
  static const sponsored = PaymasterOption(type: PaymasterType.sponsored);
}

/// One way to pay the network fee. Place it in a [SectionGroup].
class PaymasterOptionCard extends StatelessWidget {
  final PaymasterOption option;
  final bool isSelected;
  final VoidCallback? onTap;

  const PaymasterOptionCard({
    super.key,
    required this.option,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final available = option.isAvailable;
    return Semantics(
      selected: isSelected,
      child: SectionRow(
        icon: switch (option.type) {
          PaymasterType.none => Icons.account_balance_wallet_outlined,
          PaymasterType.sponsored => Icons.card_giftcard_outlined,
          PaymasterType.erc20 => Icons.token_outlined,
        },
        title: _getTitle(context),
        subtitle: !available && option.unavailableReason != null
            ? option.unavailableReason!
            : _getSubtitle(context),
        enabled: available,
        onTap: available ? onTap : null,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.space4,
          children: [
            if (option.type == PaymasterType.sponsored)
              AppBadge(
                label: S.of(context).g_key_aa_free,
                tone: AppBadgeTone.success,
              ),
            SizedBox.square(
              dimension: 24,
              child: isSelected
                  ? Icon(Icons.check_circle, size: 24, color: c.brandOnTint)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  String _getTitle(BuildContext context) {
    switch (option.type) {
      case PaymasterType.none:
        return S.of(context).g_key_aa_pay_with_eth;
      case PaymasterType.sponsored:
        return S.of(context).g_key_aa_sponsored;
      case PaymasterType.erc20:
        return '${S.of(context).g_key_aa_pay_with} ${option.tokenSymbol ?? 'Token'}';
    }
  }

  String _getSubtitle(BuildContext context) {
    switch (option.type) {
      case PaymasterType.none:
        return S.of(context).g_key_aa_pay_gas_yourself;
      case PaymasterType.sponsored:
        return S.of(context).g_key_aa_gas_sponsored;
      case PaymasterType.erc20:
        if (option.estimatedCost != null) {
          return '${S.of(context).g_key_aa_paymaster_est_cost}: ${option.estimatedCost}';
        }
        if (option.exchangeRate != null) {
          return '1 ETH ≈ ${option.exchangeRate!.toStringAsFixed(2)} ${option.tokenSymbol}';
        }
        return S.of(context).g_key_aa_pay_gas_with_token;
    }
  }
}
