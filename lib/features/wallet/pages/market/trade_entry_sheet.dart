// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/pages/market/trade_entry_sheet_utils.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/models/portfolio_trade.dart';
import 'package:n42_wallet/features/wallet/services/portfolio_trade_service.dart';

/// Bottom sheet for recording a buy trade.
///
/// Returns `true` when the trade list changed (add or delete), `false`/null otherwise.
Future<bool?> showTradeEntrySheet({
  required BuildContext context,
  required String coinId,
  required String symbol,
  required String name,
  required double currentPrice,
  TradeEntryStore? storeForTesting,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    // Dragging is disabled so typing on a soft keyboard cannot dismiss the
    // sheet; the close button and backdrop tap still work.
    enableDrag: false,
    backgroundColor: Colors.transparent,
    builder: (ctx) => _TradeEntrySheet(
      coinId: coinId,
      symbol: symbol,
      name: name,
      currentPrice: currentPrice,
      storeForTesting: storeForTesting,
    ),
  );
}

// ─── Sheet widget ──────────────────────────────────────────────────────────

/// Persistence boundary for the trade-entry sheet.
abstract interface class TradeEntryStore {
  Future<List<PortfolioTrade>> getTradesForCoin(String coinId);
  Future<void> insertTrade(PortfolioTrade trade);
  Future<void> deleteTrade(int id);
}

class _PortfolioTradeStore implements TradeEntryStore {
  @override
  Future<List<PortfolioTrade>> getTradesForCoin(String coinId) =>
      PortfolioTradeService.getTradesForCoin(coinId);

  @override
  Future<void> insertTrade(PortfolioTrade trade) async {
    await PortfolioTradeService.insertTrade(trade);
  }

  @override
  Future<void> deleteTrade(int id) => PortfolioTradeService.deleteTrade(id);
}

class _TradeEntrySheet extends StatefulWidget {
  final String coinId;
  final String symbol;
  final String name;
  final double currentPrice;
  final TradeEntryStore? storeForTesting;

  const _TradeEntrySheet({
    required this.coinId,
    required this.symbol,
    required this.name,
    required this.currentPrice,
    required this.storeForTesting,
  });

  @override
  State<_TradeEntrySheet> createState() => _TradeEntrySheetState();
}

class _TradeEntrySheetState extends State<_TradeEntrySheet> {
  late final TradeEntryStore _store =
      widget.storeForTesting ?? _PortfolioTradeStore();
  final _qtyCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  List<PortfolioTrade> _trades = [];
  bool _loading = false;
  bool _changed = false;

  /// Shared validator for quantity and price fields.
  String? _positiveNumberValidator(String? v) {
    final n = double.tryParse(v ?? '');
    if (n == null || n <= 0) return '> 0';
    return null;
  }

  @override
  void initState() {
    super.initState();
    _priceCtrl.text = initialTradeEntryPrice(widget.currentPrice);
    _loadTrades();
  }

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _priceCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadTrades() async {
    try {
      final list = await _store.getTradesForCoin(widget.coinId);
      if (mounted) setState(() => _trades = list);
    } catch (e) {
      AppLogger.w('TradeEntrySheet', 'failed to load trades: $e');
    }
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_loading) return;
    final qty = double.tryParse(_qtyCtrl.text.trim()) ?? 0;
    final price = double.tryParse(_priceCtrl.text.trim()) ?? 0;
    if (qty <= 0 || price <= 0) return;

    setState(() => _loading = true);
    try {
      await _store.insertTrade(
        PortfolioTrade(
          coinId: widget.coinId,
          symbol: widget.symbol.toLowerCase(),
          name: widget.name,
          quantity: qty,
          buyPriceUsd: price,
          buyTimeMs: DateTime.now().millisecondsSinceEpoch,
        ),
      );
      if (!mounted) return;
      _qtyCtrl.clear();
      _changed = true;
      await _loadTrades();
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(S.of(context).g_key_aa_saved)));
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).g_ui_trade_save_failed)),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _deleteTrade(PortfolioTrade trade) async {
    if (trade.id == null) return;
    try {
      await _store.deleteTrade(trade.id!);
      _changed = true;
      await _loadTrades();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(S.of(context).g_ui_trade_delete_failed)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = AppColorTokens.of(context).bgSurface;
    final textColor = AppColorTokens.of(context).textPrimary;
    final subColor = textColor.withAlpha(153);
    final s = S.of(context);

    return PopScope(
      canPop: canDismissTradeEntrySheet(_loading),
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.md),
          ),
        ),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Drag handle
              Center(
                child: Container(
                  margin: EdgeInsets.symmetric(vertical: AppSpacing.space2),
                  width: AppSpacing.space8,
                  height: AppSpacing.space2,
                  decoration: BoxDecoration(
                    color: subColor.withAlpha(80),
                    borderRadius: BorderRadius.circular(1.0),
                  ),
                ),
              ),

              // Title
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.space4,
                  AppSpacing.space2,
                  AppSpacing.space4,
                  AppSpacing.space4,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${s.g_pnl_add_trade} · ${widget.symbol.toUpperCase()}',
                        style: AppTypography.headline.copyWith(
                          fontWeight: FontWeight.w600,
                          color: textColor,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: MaterialLocalizations.of(context)
                          .closeButtonTooltip,
                      onPressed: _loading
                          ? null
                          : () => Navigator.pop(context, _changed),
                      icon: Icon(Icons.close, color: subColor, size: 18.0),
                      padding: EdgeInsets.zero,
                      constraints: BoxConstraints.tightFor(
                        width: AppTouch.target,
                        height: AppTouch.target,
                      ),
                    ),
                  ],
                ),
              ),

              // Form
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
                child: Form(
                  key: _formKey,
                  child: Row(
                    children: [
                      // Quantity
                      Expanded(
                        child: _NumField(
                          controller: _qtyCtrl,
                          label: s.g_pnl_quantity,
                          hint: '0.00',
                          textColor: textColor,
                          subColor: subColor,
                          bgColor: bgColor,
                          validator: _positiveNumberValidator,
                        ),
                      ),
                      SizedBox(width: AppSpacing.space2),
                      // Buy price
                      Expanded(
                        child: _NumField(
                          controller: _priceCtrl,
                          label: s.g_pnl_buy_price_usd,
                          hint: '0.00',
                          textColor: textColor,
                          subColor: subColor,
                          bgColor: bgColor,
                          validator: _positiveNumberValidator,
                          helperText: widget.currentPrice > 0
                              ? null
                              : s.g_alert_invalid_price,
                        ),
                      ),
                      SizedBox(width: AppSpacing.space2),
                      // Save button
                      AppButton(
                        label: s.g_pnl_save,
                        onPressed: _loading ? null : _save,
                        loading: _loading,
                        expand: false,
                      ),
                    ],
                  ),
                ),
              ),

              // Existing trades list
              if (_trades.isNotEmpty) ...[
                SizedBox(height: AppSpacing.space4),
                Divider(
                  height: 1,
                  thickness: 0.5,
                  color: AppColorTokens.of(context).brandSubtle,
                ),
                ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: 110.0),
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: _trades.length,
                    separatorBuilder: (_, _) => Divider(
                      height: 0.5,
                      thickness: 0.5,
                      color: AppColorTokens.of(context).brandSubtle,
                      indent: AppSpacing.space4,
                    ),
                    itemBuilder: (_, i) {
                      final t = _trades[i];
                      final dateStr = DateFormat('yyyy-MM-dd')
                          .format(t.buyTime);
                      return SizedBox(
                        height: AppTouch.target,
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${t.quantity} × \$${_fmt(t.buyPriceUsd)}',
                                    style: AppTypography.bodySm.copyWith(
                                      fontWeight: FontWeight.w400,
                                      color: textColor,
                                    ),
                                  ),
                                  Text(
                                    dateStr,
                                    style: AppTypography.captionSm.copyWith(
                                      fontWeight: FontWeight.w400,
                                      color: subColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: MaterialLocalizations.of(context)
                                  .deleteButtonTooltip,
                              icon: Icon(
                                Icons.delete_outline,
                                color: AppColorTokens.of(context).danger,
                                size: 18.0,
                              ),
                              padding: EdgeInsets.zero,
                              constraints: BoxConstraints.tightFor(
                                width: AppTouch.target,
                                height: AppTouch.target,
                              ),
                              // Deleting a trade cannot be undone: confirm.
                              onPressed: () async {
                                final ok = await AppDialog.confirm(
                                  context,
                                  title: s.g_ui3_delete_trade_confirm,
                                  confirmText: s.g_key_113,
                                  danger: true,
                                );
                                if (ok) _deleteTrade(t);
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],

              SizedBox(height: AppSpacing.space4),
            ],
          ),
        ),
      ),
    );
  }

  String _fmt(double v) => v.toStringAsFixed(switch (v) {
    >= 1000 => 2,
    >= 1 => 4,
    _ => 6,
  });
}

// ─── Reusable numeric text field ─────────────────────────────────────────

class _NumField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final Color textColor;
  final Color subColor;
  final Color bgColor;
  final String? Function(String?)? validator;
  final String? helperText;

  const _NumField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.textColor,
    required this.subColor,
    required this.bgColor,
    this.validator,
    this.helperText,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: const [BoundedDecimalInputFormatter()],
      style: AppTypography.bodySm.copyWith(
        color: textColor,
        fontWeight: FontWeight.w400,
      ),
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: AppTypography.caption.copyWith(
          color: subColor,
          fontWeight: FontWeight.w400,
        ),
        hintText: hint,
        hintStyle: AppTypography.caption.copyWith(
          color: subColor.withAlpha(100),
          fontWeight: FontWeight.w400,
        ),
        helperText: helperText,
        helperMaxLines: 2,
        helperStyle: AppTypography.captionSm.copyWith(
          color: subColor,
          fontWeight: FontWeight.w400,
        ),
        filled: true,
        fillColor: AppColorTokens.of(context).bgBase,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space4,
          vertical: AppSpacing.space2,
        ),
        border: OutlineInputBorder(
          borderRadius: AppRadius.brMd,
          borderSide: BorderSide.none,
        ),
        errorStyle: AppTypography.captionSm.copyWith(
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
