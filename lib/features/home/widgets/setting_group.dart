import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

/// Settings rows on one card, with an optional heading above it. Rows are
/// separated by a hairline that starts where the row text starts.
class SettingGroup extends StatelessWidget {
  const SettingGroup({
    super.key,
    this.title,
    required this.children,
    this.dividerIndent,
  });

  final String? title;
  final List<Widget> children;

  /// Defaults to the text start of a [SettingRow] with an icon.
  final double? dividerIndent;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title != null)
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.space6,
              0,
              AppSpacing.space6,
              AppSpacing.space4,
            ),
            child: Semantics(
              header: true,
              child: Text(
                title!,
                style: AppTypography.footnote.copyWith(color: c.textSecondary),
              ),
            ),
          ),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (final (i, child) in children.indexed) ...[
                if (i > 0)
                  Divider(
                    height: 0.5,
                    thickness: 0.5,
                    indent: dividerIndent ?? SettingRow.textStart,
                    endIndent: 0,
                    color: c.border,
                  ),
                child,
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// One settings row: icon, title, optional description, the current value and
/// a chevron when it opens something.
class SettingRow extends StatelessWidget {
  const SettingRow({
    super.key,
    required this.title,
    this.icon,
    this.subtitle,
    this.value,
    this.trailing,
    this.onTap,
  });

  /// Where the title starts, measured from the card edge.
  static double get textStart => AppSpacing.space8 + 22 + AppSpacing.space6;

  final String title;
  final IconData? icon;
  final String? subtitle;

  /// Current setting, shown before the chevron.
  final String? value;

  /// Replaces [value] and the chevron.
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final content = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 52),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.space8,
          vertical: AppSpacing.space6,
        ),
        child: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, size: 22, color: c.textSecondary),
              SizedBox(width: AppSpacing.space6),
            ],
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: AppTypography.body.copyWith(color: c.textPrimary),
                  ),
                  if (subtitle != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        subtitle!,
                        style: AppTypography.footnote.copyWith(
                          color: c.textSecondary,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (trailing != null) ...[
              SizedBox(width: AppSpacing.space4),
              trailing!,
            ] else ...[
              if (value != null) ...[
                SizedBox(width: AppSpacing.space4),
                Expanded(
                  flex: 2,
                  child: Text(
                    value!,
                    textAlign: TextAlign.end,
                    style: AppTypography.bodySm.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
                ),
              ],
              if (onTap != null) ...[
                SizedBox(width: AppSpacing.space2),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: c.textTertiary,
                ),
              ],
            ],
          ],
        ),
      ),
    );
    if (onTap == null) return content;
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.brXl,
        child: content,
      ),
    );
  }
}
