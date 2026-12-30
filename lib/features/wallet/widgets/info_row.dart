import 'package:flutter/material.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';

/// A label and its value; the value wraps instead of being cut.
class InfoRow extends StatelessWidget {
  const InfoRow({
    super.key,
    required this.label,
    required this.value,
    this.valueColor,
    this.tooltip,
    this.trailing,
  });

  final String label;
  final String value;
  final Color? valueColor;
  final String? tooltip;

  /// Shown in place of the value, e.g. while it loads.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final text = Text(
      value,
      textAlign: TextAlign.end,
      style: AppTypography.subheadline.copyWith(
        color: valueColor ?? c.textPrimary,
      ),
    );
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: AppTypography.subheadline.copyWith(color: c.textSecondary),
            ),
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            flex: 3,
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child:
                  trailing ??
                  (tooltip?.isNotEmpty == true
                      ? Tooltip(message: tooltip!, child: text)
                      : text),
            ),
          ),
        ],
      ),
    );
  }
}
