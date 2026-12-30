import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/wallet/widgets/ens_address_display.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Outcome of a transaction as shown on its detail page.
enum TxOutcome { success, pending, failed, unknown }

/// Amount and outcome, the first thing to read on a transaction page.
class TxSummary extends StatelessWidget {
  const TxSummary({
    super.key,
    required this.amount,
    this.status,
    this.outcome = TxOutcome.unknown,
    this.hint,
  });

  final String amount;
  final String? status;
  final TxOutcome outcome;
  final String? hint;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space12),
      child: Column(
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              amount.isEmpty ? '—' : amount,
              style: AppTypography.displayLg.copyWith(
                color: c.textPrimary,
                fontWeight: FontWeight.w600,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          if (status?.isNotEmpty == true) ...[
            SizedBox(height: AppSpacing.space4),
            AppBadge(
              label: status!,
              tone: switch (outcome) {
                TxOutcome.success => AppBadgeTone.success,
                TxOutcome.pending => AppBadgeTone.warning,
                TxOutcome.failed => AppBadgeTone.danger,
                TxOutcome.unknown => AppBadgeTone.neutral,
              },
              icon: switch (outcome) {
                TxOutcome.success => Icons.check_rounded,
                TxOutcome.pending => Icons.schedule_rounded,
                TxOutcome.failed => Icons.close_rounded,
                TxOutcome.unknown => Icons.help_outline_rounded,
              },
            ),
          ],
          if (hint?.isNotEmpty == true) ...[
            SizedBox(height: AppSpacing.space4),
            Text(
              hint!,
              textAlign: TextAlign.center,
              style: AppTypography.footnote.copyWith(color: c.textSecondary),
            ),
          ],
        ],
      ),
    );
  }
}

/// Groups fact rows; null rows are skipped and an empty card is not drawn.
class TxFactCard extends StatelessWidget {
  const TxFactCard({super.key, required this.rows});

  final List<Widget?> rows;

  @override
  Widget build(BuildContext context) {
    final visible = rows.nonNulls.toList();
    if (visible.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space6),
      child: AppCard(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space8,
          vertical: AppSpacing.space4,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: visible,
        ),
      ),
    );
  }
}

TextStyle _labelStyle(BuildContext context) => AppTypography.subheadline
    .copyWith(color: AppColorTokens.of(context).textSecondary);

/// Label with a short value beside it, or null when there is no value.
Widget? txFact(BuildContext context, String label, String? value) {
  if (value == null || value.isEmpty) return null;
  return Padding(
    padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: _labelStyle(context)),
        SizedBox(width: AppSpacing.space8),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: AppTypography.subheadline.copyWith(
              color: AppColorTokens.of(context).textPrimary,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ],
    ),
  );
}

/// Label above a long value shown in full with a copy button.
Widget? txCopyFact(BuildContext context, String label, String? value) {
  if (value == null || value.isEmpty) return null;
  return Padding(
    padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: _labelStyle(context)),
              SizedBox(height: AppSpacing.space2),
              Text(
                value,
                style: AppTypography.subheadline.copyWith(
                  color: AppColorTokens.of(context).textPrimary,
                ),
              ),
            ],
          ),
        ),
        AppTapArea(
          tooltip: S.of(context).g_key_119,
          onTap: () {
            Clipboard.setData(ClipboardData(text: value));
            ToastUtils.show(S.of(context).copy);
          },
          child: Icon(
            Icons.copy_rounded,
            size: 20,
            color: AppColorTokens.of(context).textSecondary,
          ),
        ),
      ],
    ),
  );
}

Widget? txAddressFact(
  BuildContext context,
  String label,
  String? address, {
  required String coinType,
}) {
  if (address == null || address.isEmpty) return null;
  return Padding(
    padding: EdgeInsets.symmetric(vertical: AppSpacing.space4),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: _labelStyle(context)),
        EnsAddressDisplay(
          address: address,
          coinType: coinType,
          style: EnsDisplayStyle.full,
          showAvatar: false,
          fontSize: AppTypography.subheadline.fontSize,
        ),
      ],
    ),
  );
}

/// Static placeholder shaped like the summary and one fact card.
class TxDetailSkeleton extends StatelessWidget {
  const TxDetailSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final fill = AppColorTokens.of(context).disabledBg;
    Widget bar(double width, double height) => Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: fill, borderRadius: AppRadius.brSm),
    );
    return Semantics(
      label: S.of(context).g_key_106.trim(),
      liveRegion: true,
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
        child: Column(
          children: [
            SizedBox(height: AppSpacing.space12),
            bar(180, 32),
            SizedBox(height: AppSpacing.space4),
            bar(72, 24),
            SizedBox(height: AppSpacing.space12),
            AppCard(
              child: Column(
                children: [
                  for (var i = 0; i < 5; i++)
                    Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: AppSpacing.space6,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [bar(64, 14), bar(144, 14)],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Search field shared by the explorer-backed detail pages.
class TxHashSearchField extends StatelessWidget {
  const TxHashSearchField({
    super.key,
    required this.controller,
    required this.onSearch,
  });

  final TextEditingController controller;
  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space4,
      ),
      child: AppTextField(
        controller: controller,
        hint: S.of(context).search,
        keyboardType: TextInputType.text,
        onSubmitted: (_) => onSearch(),
        suffix: AppTapArea(
          onTap: onSearch,
          tooltip: S.of(context).search,
          child: const Icon(Icons.search, size: 20),
        ),
      ),
    );
  }
}

/// Failed lookup with its reason and a retry.
class TxLookupError extends StatelessWidget {
  const TxLookupError({super.key, required this.reason, required this.onRetry});

  final String reason;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: AppEmptyState(
          icon: Icons.search_off_rounded,
          title: S.of(context).g_audit_activity_error,
          message: reason,
          action: AppButton(
            label: S.of(context).g_key_retry,
            icon: Icons.refresh,
            variant: AppButtonVariant.secondary,
            expand: false,
            onPressed: onRetry,
          ),
        ),
      ),
    );
  }
}

/// Localizes the fixed English status / error strings set by the page logic
/// at display time; server-provided messages pass through unchanged.
String txDisplayText(S s, String value) => switch (value) {
  'Pending' => s.g_key_t_2,
  'Success' => s.g_key_191,
  'Failed' => s.g_key_dex_status_failed,
  'Not found' => s.g_ui3_tx_not_found,
  'Invalid transaction hash' => s.g_ui3_invalid_tx_hash,
  'Receipt lookup failed' => s.g_ui3_receipt_lookup_failed,
  'Invalid transaction receipt' => s.g_ui3_invalid_tx_receipt,
  _ => value,
};
