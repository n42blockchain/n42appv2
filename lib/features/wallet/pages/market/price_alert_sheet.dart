// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/core/utils/app_logger.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/pages/market/market_price_format_utils.dart';
import 'package:n42_wallet/features/wallet/pages/market/price_alert_sheet_utils.dart';
import 'package:n42_wallet/presentation/themes/theme_adapter.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/services/coin_price_alert_service.dart';

/// 价格到达提醒配置底部弹窗
Future<bool?> showPriceAlertSheet({
  required BuildContext context,
  required String coinId,
  required String symbol,
  required String name,
  double currentPrice = 0,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    // 本弹层已在白色卡片内自绘 drag handle；全局 bottomSheetTheme 的
    // showDragHandle 会在透明 sheet 顶部额外画一个，落在遮罩上成为游离黑条。
    showDragHandle: false,
    builder: (_) => _PriceAlertSheet(
      coinId: coinId,
      symbol: symbol,
      name: name,
      currentPrice: currentPrice,
    ),
  );
}

class _PriceAlertSheet extends StatefulWidget {
  final String coinId;
  final String symbol;
  final String name;
  final double currentPrice;

  const _PriceAlertSheet({
    required this.coinId,
    required this.symbol,
    required this.name,
    required this.currentPrice,
  });

  @override
  State<_PriceAlertSheet> createState() => _PriceAlertSheetState();
}

class _PriceAlertSheetState extends State<_PriceAlertSheet> {
  final _priceCtrl = TextEditingController();
  bool _alertAbove = true;
  bool _enabled = true;
  bool _loading = true;
  bool _saving = false;
  CoinPriceAlertConfig? _existing;

  @override
  void initState() {
    super.initState();
    _loadExisting();
  }

  @override
  void dispose() {
    _priceCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadExisting() async {
    try {
      final all = await CoinPriceAlertService.loadAll();
      final config = all[widget.coinId];
      if (!mounted) return;
      setState(() {
        _existing = config;
        if (config != null) {
          _priceCtrl.text = formatMarketPriceInput(config.targetPrice);
          _alertAbove = config.alertAbove;
          _enabled = config.enabled;
        } else if (widget.currentPrice > 0) {
          _priceCtrl.text = formatMarketPriceInput(widget.currentPrice);
        }
        _loading = false;
      });
    } catch (err) {
      AppLogger.w('PriceAlertSheet', 'failed to load existing config: $err');
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> _save() async {
    if (_saving) return;
    final text = _priceCtrl.text.trim();
    final price = double.tryParse(text);
    if (price == null || price <= 0) {
      _showError(S.of(context).g_alert_invalid_price);
      return;
    }

    setState(() => _saving = true);
    final config = CoinPriceAlertConfig(
      coinId: widget.coinId,
      symbol: widget.symbol.toLowerCase(),
      name: widget.name,
      targetPrice: price,
      alertAbove: _alertAbove,
      enabled: _enabled,
      lastNotifiedMs: _existing?.lastNotifiedMs,
    );
    try {
      await CoinPriceAlertService.save(config);
      if (!mounted) return;
      Navigator.pop(context, true); // signal: reload needed
    } catch (err) {
      if (mounted) {
        setState(() => _saving = false);
      }
      _showError(err.toString());
    }
  }

  Future<void> _delete() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      await CoinPriceAlertService.remove(widget.coinId);
      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (err) {
      if (mounted) {
        setState(() => _saving = false);
      }
      _showError(err.toString());
    }
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: const Duration(seconds: 2)),
    );
  }

  // ─── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final bgColor = AppColorTokens.of(context).bgSurface;
    final textColor = AppColorTokens.of(context).textPrimary;
    final subColor = textColor.withAlpha(153);
    final accentColor = AppColorTokens.of(context).brand;
    final dividerColor = AppColorTokens.of(context).border;
    final bottomPad = MediaQuery.of(context).viewInsets.bottom;

    return PopScope(
      canPop: canDismissPriceAlertSheet(_saving),
      child: Container(
        margin: EdgeInsets.only(top: MediaQuery.of(context).size.height * 0.35),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.md),
          ),
        ),
        padding: EdgeInsets.fromLTRB(
          AppSpacing.space6,
          AppSpacing.space4,
          AppSpacing.space6,
          AppSpacing.space6 + bottomPad,
        ),
        child: _loading
            ? SizedBox(
                height: 80.0,
                child: const Center(child: CircularProgressIndicator()),
              )
            // Scrolls so the save button stays reachable above the keyboard.
            : SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 20.0,
                        height: AppSpacing.space2,
                        decoration: BoxDecoration(
                          color: dividerColor,
                          borderRadius: BorderRadius.circular(1.0),
                        ),
                      ),
                    ),
                    SizedBox(height: AppSpacing.space4),
                    Row(
                      children: [
                        Icon(
                          Icons.notifications_outlined,
                          color: accentColor,
                          size: 11.0,
                        ),
                        SizedBox(width: AppSpacing.space2),
                        Expanded(
                          child: Text(
                            S
                                .of(context)
                                .g_alert_title(widget.symbol.toUpperCase()),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.headline.copyWith(
                              color: textColor,
                            ),
                          ),
                        ),
                        if (_existing != null)
                          TextButton(
                            // Removing an alert cannot be undone: confirm.
                            onPressed: _saving
                                ? null
                                : () async {
                                    final ok = await AppDialog.confirm(
                                      context,
                                      title: S.of(context).g_alert_remove,
                                      confirmText: S.of(context).g_alert_remove,
                                      danger: true,
                                    );
                                    if (ok) _delete();
                                  },
                            child: Text(
                              S.of(context).g_alert_remove,
                              style: AppTypography.caption.copyWith(
                                fontWeight: FontWeight.w400,
                                color: AppColorTokens.of(context).danger,
                              ),
                            ),
                          ),
                      ],
                    ),

                    if (widget.currentPrice > 0) ...[
                      SizedBox(height: AppSpacing.space2),
                      Text(
                        S
                            .of(context)
                            .g_alert_current_price(
                              formatMarketPriceDisplay(widget.currentPrice),
                            ),
                        style: AppTypography.caption.copyWith(
                          fontWeight: FontWeight.w400,
                          color: subColor,
                        ),
                      ),
                    ],
                    SizedBox(height: AppSpacing.space4),

                    Text(
                      S.of(context).g_alert_direction,
                      style: AppTypography.caption.copyWith(
                        fontWeight: FontWeight.w400,
                        color: subColor,
                      ),
                    ),
                    SizedBox(height: AppSpacing.space2),
                    Row(
                      children: [
                        Expanded(
                          child: _DirectionChip(
                            label: S.of(context).g_alert_above,
                            selected: _alertAbove,
                            onTap: () => setState(() => _alertAbove = true),
                            accentColor: accentColor,
                            textColor: textColor,
                            dividerColor: dividerColor,
                          ),
                        ),
                        SizedBox(width: AppSpacing.space2),
                        Expanded(
                          child: _DirectionChip(
                            label: S.of(context).g_alert_below,
                            selected: !_alertAbove,
                            onTap: () => setState(() => _alertAbove = false),
                            accentColor: accentColor,
                            textColor: textColor,
                            dividerColor: dividerColor,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.space4),

                    Text(
                      S.of(context).g_alert_target_price,
                      style: AppTypography.caption.copyWith(
                        fontWeight: FontWeight.w400,
                        color: subColor,
                      ),
                    ),
                    SizedBox(height: AppSpacing.space2),
                    TextField(
                      controller: _priceCtrl,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^\d*\.?\d{0,8}'),
                        ),
                      ],
                      style: AppTypography.caption.copyWith(
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                      decoration: InputDecoration(
                        prefixText: '\$ ',
                        prefixStyle: AppTypography.caption.copyWith(
                          fontWeight: FontWeight.w400,
                          color: subColor,
                        ),
                        hintText: '0.00',
                        hintStyle: AppTypography.caption.copyWith(
                          fontWeight: FontWeight.w400,
                          color: subColor,
                        ),
                        filled: true,
                        fillColor: AppColorTokens.resolve(
                          context,
                          AppThemeKeys.itemBgColor2.name,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.space4,
                          vertical: AppSpacing.space4,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadius.sm),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(AppRadius.sm),
                          borderSide: BorderSide(
                            color: accentColor,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: AppSpacing.space4),

                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            S.of(context).g_alert_enable,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.caption.copyWith(
                              fontWeight: FontWeight.w400,
                              color: textColor,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Switch.adaptive(
                          value: _enabled,
                          onChanged: (v) => setState(() => _enabled = v),
                          activeTrackColor: accentColor,
                          activeThumbColor: Colors.white,
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.space6),

                    SizedBox(
                      width: double.infinity,
                      // 48.0≈48dp（§2.1 Primary 标准高，44dp 触控红线）; clamped
                      // so it stays >= 44pt on 320pt screens.
                      height: AppTouch.scaled(96),
                      child: ElevatedButton(
                        onPressed: _saving ? null : _save,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppContrast.fillForWhiteText(
                            accentColor,
                          ),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: AppRadius.brXl,
                          ),
                        ),
                        child: _saving
                            ? SizedBox(
                                width: AppSpacing.space4,
                                height: AppSpacing.space4,
                                child: const CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                _existing != null
                                    ? S.of(context).g_alert_update
                                    : S.of(context).g_alert_set,
                                style: AppTypography.bodyStrong,
                              ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

class _DirectionChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color accentColor;
  final Color textColor;
  final Color dividerColor;

  const _DirectionChip({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.accentColor,
    required this.textColor,
    required this.dividerColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.brSm,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          // >=44.0（44dp 触控红线）
          constraints: BoxConstraints(minHeight: AppTouch.target),
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
          decoration: BoxDecoration(
            color: selected
                ? accentColor.withAlpha(26)
                : dividerColor.withAlpha(80),
            border: Border.all(
              color: selected ? accentColor : dividerColor,
              width: selected ? 1.5 : 1,
            ),
            borderRadius: AppRadius.brSm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selected) ...[
                // 选中态配图标——不靠颜色单独传达（§2.6）
                Icon(Icons.check, size: 14.0, color: accentColor),
                SizedBox(width: AppSpacing.space2),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.body.copyWith(
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                    color: selected
                        ? AppColorTokens.of(context).brandOnTint
                        : textColor.withAlpha(153),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
