// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

/// 批量操作类型
enum BatchOperationType { transfer, approve, swap, custom }

/// 批量操作数据
class BatchOperation {
  final BatchOperationType type;
  final String targetAddress;
  final String? tokenSymbol;

  /// ERC-20 合约地址；ETH 转账时为 null
  final String? tokenAddress;
  final BigInt? amount;
  final int? decimals;
  final String? customData;
  final String? description;

  const BatchOperation({
    required this.type,
    required this.targetAddress,
    this.tokenSymbol,
    this.tokenAddress,
    this.amount,
    this.decimals,
    this.customData,
    this.description,
  });

  /// 序列化为 JSON（用于模板持久化）
  Map<String, dynamic> toJson() => {
    'type': type.name,
    'targetAddress': targetAddress,
    if (tokenSymbol != null) 'tokenSymbol': tokenSymbol,
    if (tokenAddress != null) 'tokenAddress': tokenAddress,
    if (amount != null) 'amount': amount!.toString(),
    if (decimals != null) 'decimals': decimals,
    if (customData != null) 'customData': customData,
    if (description != null) 'description': description,
  };

  /// 从 JSON 反序列化（用于模板加载）
  factory BatchOperation.fromJson(Map<String, dynamic> json) {
    return BatchOperation(
      type: BatchOperationType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => BatchOperationType.transfer,
      ),
      targetAddress: json['targetAddress'] as String,
      tokenSymbol: json['tokenSymbol'] as String?,
      tokenAddress: json['tokenAddress'] as String?,
      amount: json['amount'] != null
          ? BigInt.tryParse(json['amount'] as String)
          : null,
      decimals: json['decimals'] as int?,
      customData: json['customData'] as String?,
      description: json['description'] as String?,
    );
  }

  static final RegExp _evmAddressRegExp = RegExp(r'^0x[0-9a-fA-F]{40}$');

  /// 验证操作是否可以提交
  bool isValid() {
    if (!_evmAddressRegExp.hasMatch(targetAddress)) return false;
    // transfer/approve 需要金额 > 0
    if (type == BatchOperationType.transfer ||
        type == BatchOperationType.approve) {
      if (amount == null || amount! <= BigInt.zero) return false;
    }
    // ERC-20 操作需要合约地址
    if (type == BatchOperationType.approve && tokenAddress == null) {
      return false;
    }
    // custom 操作需要 calldata
    if (type == BatchOperationType.custom &&
        (customData == null || customData!.isEmpty)) {
      return false;
    }
    return true;
  }

  static final RegExp _trailingZeros = RegExp(r'\.?0+$');

  String get formattedAmount {
    if (amount == null || decimals == null) return '0';
    final divisor = BigInt.from(10).pow(decimals!);
    final wholePart = amount! ~/ divisor;
    final fracPart = (amount! % divisor).abs();
    if (fracPart == BigInt.zero) return wholePart.toString();
    final fracStr = fracPart.toString().padLeft(decimals!, '0');
    final trimmed = '$wholePart.$fracStr'.replaceAll(_trailingZeros, '');
    return trimmed.isEmpty ? '0' : trimmed;
  }
}

/// 批量操作项
class BatchOperationItem extends StatelessWidget {
  final BatchOperation operation;
  final int index;
  final VoidCallback? onRemove;
  final VoidCallback? onEdit;
  final bool isEditable;

  const BatchOperationItem({
    super.key,
    required this.operation,
    required this.index,
    this.onRemove,
    this.onEdit,
    this.isEditable = true,
  });

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final amount = operation.amount != null && operation.tokenSymbol != null
        ? '${operation.formattedAmount} ${operation.tokenSymbol}'
        : null;
    return SectionRow(
      icon: switch (operation.type) {
        BatchOperationType.transfer => Icons.arrow_upward_rounded,
        BatchOperationType.approve => Icons.check_circle_outline,
        BatchOperationType.swap => Icons.swap_horiz,
        BatchOperationType.custom => Icons.code,
      },
      title: '${index + 1}. ${_getOperationTitle(context)}',
      detail: amount,
      subtitle: [
        _shortenAddress(operation.targetAddress),
        ?operation.description,
      ].join('\n'),
      trailing: isEditable
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (onEdit != null)
                  IconButton(
                    onPressed: onEdit,
                    tooltip: S.of(context).Edit,
                    icon: Icon(Icons.edit, color: c.textSecondary),
                  ),
                if (onRemove != null)
                  IconButton(
                    onPressed: onRemove,
                    tooltip: S.of(context).g_key_113,
                    icon: Icon(Icons.delete_outline, color: c.danger),
                  ),
              ],
            )
          : null,
    );
  }

  String _getOperationTitle(BuildContext context) => switch (operation.type) {
    BatchOperationType.transfer => S.of(context).g_key_37,
    BatchOperationType.approve => S.of(context).g_key_aa_approve,
    BatchOperationType.swap => S.of(context).g_swap_key_35,
    BatchOperationType.custom => S.of(context).g_key_aa_custom,
  };

  String _shortenAddress(String address) {
    if (address.length <= 12) return address;
    return '${address.substring(0, 6)}...${address.substring(address.length - 4)}';
  }
}
