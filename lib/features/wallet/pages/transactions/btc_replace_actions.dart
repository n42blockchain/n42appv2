// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/api/sender/btc_sender.dart';
import 'package:n42_wallet/features/wallet/api/sender/chain_sender.dart';
import 'package:n42_wallet/features/wallet/api/token_view_api.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/utils/chain/wallet_chain_registry.dart';
import 'package:n42_wallet/features/wallet/services/btc_rbf_service.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Speed-up / cancel buttons for an unconfirmed BTC send (BIP-125 RBF).
/// Renders nothing unless the transaction is unconfirmed and every input
/// belongs to [coinModel]'s address.
class BtcReplaceActions extends StatefulWidget {
  const BtcReplaceActions({
    required this.coinModel,
    required this.txHash,
    this.onReplaced,
    super.key,
  });

  final CoinModel coinModel;
  final String txHash;

  /// Called with the replacement's hash after it was broadcast.
  final ValueChanged<String>? onReplaced;

  @override
  State<BtcReplaceActions> createState() => _BtcReplaceActionsState();
}

class _BtcReplaceActionsState extends State<BtcReplaceActions> {
  final _sender = BtcSender();
  late final _rbf = BtcRbfService(sender: _sender);
  BtcReplaceableTx? _tx;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final address = widget.coinModel.address;
    if (address == null || address.isEmpty) return;
    final tx = await _rbf.load(
      widget.txHash,
      address,
      isTest: widget.coinModel.isTest,
    );
    if (mounted) setState(() => _tx = tx);
  }

  SendParams _base() {
    final cm = widget.coinModel;
    final basePath = cm.config.pathForAddrType(cm.addrType) ?? '';
    return SendParams(
      coinType: cm.config.coinType,
      fromAddress: cm.address ?? '',
      toAddress: cm.address ?? '',
      amount: 0,
      decimals: 8,
      path: getPathWithIndex(basePath, cm.pathIndex),
      isTest: cm.isTest,
      privateKey: cm.privateKey,
    );
  }

  Future<void> _replace({required bool cancel}) async {
    final tx = _tx;
    if (tx == null || _busy) return;
    final s = S.of(context);
    setState(() => _busy = true);
    try {
      final market = await TokenViewApi().getUtxoFeeRate(
        widget.coinModel.config.coinType,
        isTest: widget.coinModel.isTest,
      );
      final params = await _rbf.buildReplacement(
        tx,
        base: _base(),
        cancel: cancel,
        marketRate: market,
      );
      if (!mounted) return;
      if (params == null) {
        ToastUtils.show(s.g_key_wallet_m5(widget.coinModel.config.coinType));
        return;
      }
      final rate = params.btcFeeRate!;
      final ok = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog.adaptive(
          title: Text(cancel ? s.g_key_79 : s.g_key_wallet_tx_speedup),
          content: Text(
            '${s.g_key_wallet_tx_replace_hint}\n\n'
            '${tx.feeRate.toStringAsFixed(1)} → $rate sat/vB',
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
      final result = await _sender.send(params);
      if (!mounted) return;
      if (result.success) {
        ToastUtils.show(s.g_key_wallet_tx_replace_submitted);
        setState(() => _tx = null);
        final hash = result.txHash;
        if (hash != null && hash.isNotEmpty) widget.onReplaced?.call(hash);
      } else {
        ToastUtils.show(result.error ?? s.g_key_175);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tx = _tx;
    if (tx == null) return const SizedBox.shrink();
    final s = S.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: AppSpacing.space6,
        horizontal: AppSpacing.space6,
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: _busy ? null : () => _replace(cancel: true),
              child: Text(s.g_key_79),
            ),
          ),
          SizedBox(width: ScreenUtil().setWidth(20)),
          Expanded(
            child: FilledButton(
              onPressed: _busy || !tx.canSpeedUp
                  ? null
                  : () => _replace(cancel: false),
              child: _busy
                  ? SizedBox(
                      width: ScreenUtil().setWidth(32),
                      height: ScreenUtil().setWidth(32),
                      child: const CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(s.g_key_wallet_tx_speedup),
            ),
          ),
        ],
      ),
    );
  }
}
