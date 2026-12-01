// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/sender_factory.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/services/token_approval_service.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/utils/decimal_amount.dart';

/// Lists the [chain] account's ERC-20 approvals to well-known spenders and
/// revokes them with `approve(spender, 0)`.
class TokenApprovalsPage extends StatefulWidget {
  const TokenApprovalsPage({
    required this.chain,
    required this.tokens,
    super.key,
  });

  /// Native EVM coin model of the network (account, RPC, signing path).
  final CoinModel chain;

  /// The wallet's ERC-20 tokens on that network.
  final List<ApprovalToken> tokens;

  @override
  State<TokenApprovalsPage> createState() => _TokenApprovalsPageState();
}

class _TokenApprovalsPageState extends State<TokenApprovalsPage> {
  List<TokenApproval>? _approvals;
  bool _failed = false;
  String? _revoking;

  String get _rpc {
    final c = widget.chain;
    return '${c.isTest ? c.coin['service_test'] : c.coin['service']}';
  }

  @override
  void initState() {
    super.initState();
    _scan();
  }

  Future<void> _scan() async {
    setState(() {
      _approvals = null;
      _failed = false;
    });
    try {
      final result = widget.tokens.isEmpty
          ? <TokenApproval>[]
          : await TokenApprovalService.scan(
              rpc: _rpc,
              owner: widget.chain.address ?? '',
              tokens: widget.tokens,
            );
      if (mounted) setState(() => _approvals = result);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  Future<void> _revoke(TokenApproval approval) async {
    final s = S.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        title: Text(s.g_ui3_approvals_revoke),
        content: Text(
          s.g_ui3_approvals_revoke_confirm(
            approval.spenderName,
            approval.token.symbol,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(s.g_key_79),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(s.g_key_78),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;

    final cm = widget.chain;
    final basePath =
        cm.config.pathForAddrType(cm.addrType) ?? "m/44'/60'/0'/0/0";
    final key = '${approval.token.address}:${approval.spender}';
    setState(() => _revoking = key);
    final result = await SenderFactory.instance
        .getSender(cm.config.coinType, chainConfig: cm.coin)
        .send(
          SendParams(
            coinType: cm.config.coinType,
            fromAddress: cm.address ?? '',
            // A contract call: value 0 to the token with approve(spender, 0).
            toAddress: approval.token.address,
            amount: 0,
            valueWeiOverride: BigInt.zero,
            decimals: 18,
            path: getPathWithIndex(basePath, cm.pathIndex),
            isTest: cm.isTest,
            privateKey: cm.privateKey,
            chainConfig: cm.coin,
            calldata: TokenApprovalService.revokeCalldata(approval.spender),
          ),
        );
    if (!mounted) return;
    setState(() => _revoking = null);
    if (result.success) {
      ToastUtils.show(s.g_key_nft_41); // "Transaction submitted"
      setState(() => _approvals?.remove(approval));
    } else {
      ToastUtils.show(result.error ?? s.g_key_175);
    }
  }

  String _amount(TokenApproval a, S s) => a.isUnlimited
      ? s.g_ui3_approvals_unlimited
      : '${bigIntToDecimalString(a.allowance, a.token.decimals)} '
            '${a.token.symbol}';

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final colors = AppColorTokens.of(context);
    final approvals = _approvals;
    return Scaffold(
      appBar: AppBarWidget(text: s.g_ui3_approvals_title),
      body: RefreshIndicator(
        onRefresh: _scan,
        child: ListView(
          padding: EdgeInsets.all(AppSpacing.space8),
          children: [
            Text(
              s.g_ui3_approvals_scope,
              style: AppTypography.bodySm.copyWith(color: colors.textSubtitle),
            ),
            SizedBox(height: AppSpacing.space6),
            if (_failed)
              Text(
                s.g_ui3_approvals_failed,
                style: AppTypography.body.copyWith(color: colors.danger),
              )
            else if (approvals == null)
              const Center(child: CircularProgressIndicator())
            else if (approvals.isEmpty)
              Text(
                s.g_ui3_approvals_empty,
                style: AppTypography.body.copyWith(color: colors.textPrimary),
              )
            else
              for (final a in approvals)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('${a.token.symbol} → ${a.spenderName}'),
                  subtitle: Text(
                    '${_amount(a, s)}\n${a.spender}',
                    style: AppTypography.caption.copyWith(
                      color: a.isUnlimited
                          ? colors.danger
                          : colors.textSubtitle,
                    ),
                  ),
                  isThreeLine: true,
                  trailing: _revoking == '${a.token.address}:${a.spender}'
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : OutlinedButton(
                          onPressed: _revoking == null
                              ? () => _revoke(a)
                              : null,
                          child: Text(s.g_ui3_approvals_revoke),
                        ),
                ),
          ],
        ),
      ),
    );
  }
}
