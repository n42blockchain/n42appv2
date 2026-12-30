// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:n42_wallet/core/analytics/local_analytics.dart';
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
    // A pull to refresh keeps the list; only a first load shows the skeleton.
    if (_failed) setState(() => _failed = false);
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
    final result = await LocalAnalytics.instance.measure(
      ProductMetric.approvalRevoke,
      () => SenderFactory.instance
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
          ),
      outcome: (r) => r.success ? ProductResult.pending : ProductResult.unknown,
      failure: ProductResult.unknown,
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
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(AppSpacing.space8),
          itemCount: _failed || approvals == null || approvals.isEmpty
              ? 2
              : approvals.length + 1,
          separatorBuilder: (_, _) => SizedBox(height: AppSpacing.space6),
          itemBuilder: (context, index) {
            if (index == 0) {
              return Text(
                s.g_ui3_approvals_scope,
                style: AppTypography.bodySm.copyWith(
                  color: colors.textSecondary,
                ),
              );
            }
            if (_failed) {
              return AppEmptyState(
                icon: Icons.cloud_off_outlined,
                title: s.g_ui3_approvals_failed,
                action: AppButton(
                  label: s.g_key_retry,
                  expand: false,
                  onPressed: _scan,
                ),
              );
            }
            if (approvals == null) return _buildSkeleton(colors);
            if (approvals.isEmpty) {
              return AppEmptyState(
                icon: Icons.verified_user_outlined,
                title: s.g_ui3_approvals_empty,
              );
            }
            return _buildApproval(approvals[index - 1], s, colors);
          },
        ),
      ),
    );
  }

  Widget _buildApproval(TokenApproval a, S s, AppColorTokens colors) {
    final busy = _revoking == '${a.token.address}:${a.spender}';
    return AppCard(
      padding: EdgeInsets.all(AppSpacing.space8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${a.token.symbol} → ${a.spenderName}',
            style: AppTypography.bodyStrong.copyWith(color: colors.textPrimary),
          ),
          SizedBox(height: AppSpacing.space4),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: a.isUnlimited
                ? AppBadge(
                    label: _amount(a, s),
                    tone: AppBadgeTone.danger,
                    icon: Icons.warning_amber_rounded,
                  )
                : Text(
                    _amount(a, s),
                    style: AppTypography.bodySm.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
          ),
          SizedBox(height: AppSpacing.space4),
          Text(
            a.spender,
            style: AppTypography.footnote.copyWith(color: colors.textSecondary),
          ),
          SizedBox(height: AppSpacing.space6),
          AppButton(
            label: s.g_ui3_approvals_revoke,
            variant: AppButtonVariant.secondary,
            loading: busy,
            onPressed: _revoking == null ? () => _revoke(a) : null,
          ),
        ],
      ),
    );
  }

  Widget _buildSkeleton(AppColorTokens colors) => Semantics(
    label: S.of(context).g_key_106,
    child: Column(
      children: [
        for (var i = 0; i < 3; i++) ...[
          AppCard(
            padding: EdgeInsets.all(AppSpacing.space8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final width in const [180.0, 72.0, 260.0])
                  Container(
                    width: width,
                    height: 14,
                    margin: EdgeInsets.symmetric(vertical: AppSpacing.space2),
                    decoration: BoxDecoration(
                      color: colors.disabledBg,
                      borderRadius: AppRadius.brSm,
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.space6),
        ],
      ],
    ),
  );
}
