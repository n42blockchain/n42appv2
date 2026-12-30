import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/config/app_config.dart';
import 'package:n42_wallet/shared/utils/in_app_browser.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/core/enums/load.dart';
import 'package:n42_wallet/features/wallet/models/ast_swap/swap_ast_model.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:flutter/material.dart';

/// 显示当前兑换汇率（1 payCoin = ? N）。
class SwapAstPriceWidget extends StatelessWidget {
  final SwapAstModel? youPay;
  final CoinModel? getCoinModel;

  const SwapAstPriceWidget({
    super.key,
    required this.youPay,
    required this.getCoinModel,
  });

  @override
  Widget build(BuildContext context) {
    final double gCoinPrice = getCoinModel?.coinPrice ?? 0;
    final double yPrice = youPay?.price ?? 0;
    final String symbol = youPay?.payCoin ?? "";
    final String rateText;
    if (gCoinPrice > 0 && yPrice > 0) {
      final double pc = yPrice / gCoinPrice;
      rateText = _formatRate(pc);
    } else {
      rateText = "—";
    }

    final tokens = AppColorTokens.of(context);
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: "1 $symbol ≈ ",
              style: AppTypography.bodySm.copyWith(color: tokens.textSecondary),
            ),
            TextSpan(
              text: "$rateText ${CoinType.N.name}",
              style: AppTypography.bodySm.copyWith(
                color: tokens.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Thousands grouping with capped precision so a rate like
  /// 10089.99999999 reads as "10,090" instead of a long fraction.
  String _formatRate(double value) {
    final String fixed = value >= 1000
        ? value.toStringAsFixed(0)
        : value >= 1
        ? value.toStringAsFixed(2)
        : value.toStringAsFixed(6);
    final String trimmed = fixed.contains('.')
        ? fixed.replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '')
        : fixed;
    final parts = trimmed.split('.');
    final intPart = parts[0].replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+$)'),
      (m) => '${m.group(1)},',
    );
    return parts.length > 1 ? '$intPart.${parts[1]}' : intPart;
  }
}

/// 显示 25% / 50% / 75% / 100% 快速填充按钮。
class SwapAstPercentWidget extends StatelessWidget {
  final void Function(int percent) onPercentTap;

  const SwapAstPercentWidget({super.key, required this.onPercentTap});

  @override
  Widget build(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    return Row(
      children: [
        for (final percent in const [25, 50, 75, 100]) ...[
          Expanded(
            child: AppTapArea(
              minSize: AppTouch.target,
              borderRadius: AppRadius.brMd,
              onTap: () => onPercentTap(percent),
              child: Container(
                constraints: const BoxConstraints(minHeight: 36),
                alignment: Alignment.center,
                // Same fill language as AppFilterChip, kept narrow so four
                // options fit a 320pt screen.
                decoration: BoxDecoration(
                  color: tokens.disabledBg,
                  borderRadius: AppRadius.brPill,
                ),
                child: Text(
                  "$percent%",
                  style: AppTypography.bodySm.copyWith(
                    color: tokens.textPrimary,
                  ),
                ),
              ),
            ),
          ),
          if (percent != 100) SizedBox(width: AppSpacing.space4),
        ],
      ],
    );
  }
}

/// 服务条款复选框 + 链接。
class SwapAstCheckWidget extends StatelessWidget {
  final bool readStatement;
  final void Function() onToggle;

  const SwapAstCheckWidget({
    super.key,
    required this.readStatement,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    return Container(
      padding: EdgeInsets.only(
        left: AppSpacing.space2,
        right: AppSpacing.space8,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Material + 圆形 splash 让按压可见；触控区抬到 44.0(=44dp) 满足红线。
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onToggle,
              customBorder: const CircleBorder(),
              child: SizedBox(
                height: AppTouch.target,
                width: AppTouch.target,
                child: Icon(
                  readStatement
                      ? Icons.check_box_outlined
                      : Icons.check_box_outline_blank,
                  // Unchecked outline needs 3:1 (separator is ~1.6:1).
                  color: readStatement ? tokens.brand : tokens.textSubtitle,
                ),
              ),
            ),
          ),
          Expanded(
            // Text.rich follows the system text size (RichText does not), and
            // the sentence wraps instead of cutting off the terms link.
            child: Text.rich(
              TextSpan(
                text: S.of(context).g_swap_key_16,
                style: AppTypography.footnote.copyWith(
                  color: tokens.textSecondary,
                ),
                children: [
                  WidgetSpan(
                    alignment: PlaceholderAlignment.baseline,
                    baseline: TextBaseline.alphabetic,
                    child: InkWell(
                      onTap: () {
                        InAppBrowser.open(
                          context,
                          "${AppConfig.apiUrl['n42Browser']!}/static/terms_of_use.html",
                        );
                      },
                      // 行内链接：补按压反馈 + 垂直外扩命中区（§5 红线）
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: AppSpacing.space2,
                        ),
                        child: Text(
                          S.of(context).g_swap_key_17,
                          // The enclosing Text.rich already scales this span.
                          textScaler: TextScaler.noScaling,
                          style: AppTypography.footnote.copyWith(
                            decoration: TextDecoration.underline,
                            // Text-safe brand shade (system blue is 4.0:1).
                            color: tokens.brandOnTint,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 底部"预览兑换"按钮或"重试"按钮。
class SwapAstPreviewButton extends StatelessWidget {
  final Load load;

  /// False while the terms or the amount still block the preview.
  final bool enabled;
  final void Function() onPreview;
  final void Function() onRetry;

  const SwapAstPreviewButton({
    super.key,
    required this.load,
    this.enabled = true,
    required this.onPreview,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final isLoading = load == Load.loading;

    return Container(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space2,
        AppSpacing.space8,
        AppSpacing.space6,
      ),
      child: load == Load.error
          ? AppButton(label: S.of(context).g_swap_key_6, onPressed: onRetry)
          : AppButton(
              label: S.of(context).g_swap_key_5,
              onPressed: enabled ? onPreview : null,
              loading: isLoading,
            ),
    );
  }
}
