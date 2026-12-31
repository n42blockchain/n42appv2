// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

/// Leading icon of a row: brand tint by default, [tone] only for a meaning
/// such as danger or success.
class SectionIcon extends StatelessWidget {
  const SectionIcon(this.icon, {super.key, this.tone, this.size = 40});

  final IconData icon;
  final Color? tone;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tone?.withValues(alpha: 0.12) ?? c.brandSubtle,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        size: size / 2,
        color: tone == null ? c.brandOnTint : c.textOnTintOf(tone!),
      ),
    );
  }
}

/// Heading above a group, with an optional action on the right.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key, this.trailing});

  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: AppSpacing.space4),
    child: Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              text,
              style: AppTypography.headline.copyWith(
                color: AppColorTokens.of(context).textPrimary,
              ),
            ),
          ),
        ),
        ?trailing,
      ],
    ),
  );
}

/// One card holding related rows, split by an indented hairline.
class SectionGroup extends StatelessWidget {
  const SectionGroup({super.key, required this.children, this.indent = 68});

  final List<Widget> children;

  /// Left inset of the hairline; 68 lines up with the text of a [SectionRow].
  final double indent;

  @override
  Widget build(BuildContext context) => AppCard(
    padding: EdgeInsets.zero,
    child: Material(
      type: MaterialType.transparency,
      borderRadius: AppRadius.brXl,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, child) in children.indexed) ...[
            if (i > 0)
              Divider(
                height: 1,
                thickness: 0.5,
                indent: indent,
                color: AppColorTokens.of(context).border,
              ),
            child,
          ],
        ],
      ),
    ),
  );
}

/// Icon, title, optional second line, and a chevron when it opens something.
class SectionRow extends StatelessWidget {
  const SectionRow({
    super.key,
    this.icon,
    this.leading,
    required this.title,
    this.detail,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.enabled = true,
  });

  final IconData? icon;
  final Widget? leading;
  final String title;

  /// Amount or similar fact, in the primary color under the title.
  final String? detail;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  /// Dims the row; [onTap] still runs so it can explain why.
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final lead =
        leading ??
        (icon == null
            ? null
            : SectionIcon(icon!, tone: enabled ? null : c.textSecondary));
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 60),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.space8,
            vertical: 10,
          ),
          child: Row(
            children: [
              if (lead != null) ...[lead, SizedBox(width: AppSpacing.space6)],
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTypography.headline.copyWith(
                        color: enabled ? c.textPrimary : c.textSecondary,
                      ),
                    ),
                    if (detail != null)
                      Text(
                        detail!,
                        style: AppTypography.subheadline.copyWith(
                          fontWeight: FontWeight.w500,
                          color: c.textPrimary,
                        ),
                      ),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        style: AppTypography.footnote.copyWith(
                          color: c.textSecondary,
                        ),
                      ),
                  ],
                ),
              ),
              if (trailing != null) ...[
                SizedBox(width: AppSpacing.space4),
                trailing!,
              ] else if (onTap != null)
                Icon(Icons.chevron_right, size: 20, color: c.textTertiary),
            ],
          ),
        ),
      ),
    );
  }
}

/// A label and its value. Long values wrap; they are never cut off.
class FactRow extends StatelessWidget {
  const FactRow({
    super.key,
    required this.label,
    required this.value,
    this.valueColor,
    this.stacked = false,
    this.trailing,
  });

  final String label;
  final String value;
  final Color? valueColor;

  /// Puts the value on its own line, for full addresses and hashes.
  final bool stacked;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final labelText = Text(
      label,
      style: AppTypography.subheadline.copyWith(color: c.textSecondary),
    );
    final valueText = Text(
      value,
      textAlign: stacked ? TextAlign.start : TextAlign.end,
      style: AppTypography.subheadline.copyWith(
        fontWeight: FontWeight.w500,
        color: valueColor ?? c.textPrimary,
      ),
    );
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space6,
      ),
      child: Row(
        crossAxisAlignment: stacked
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          Expanded(
            child: stacked
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [labelText, valueText],
                  )
                // A value that does not fit beside its label moves below it.
                : Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    spacing: AppSpacing.space8,
                    children: [labelText, valueText],
                  ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

/// Holds the page's main action above the safe area and the keyboard.
class PageActionBar extends StatelessWidget {
  const PageActionBar({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        AppSpacing.space6,
      ),
      child: child,
    ),
  );
}

/// Still placeholder with the shape of a [SectionGroup] of rows.
class SectionSkeleton extends StatelessWidget {
  const SectionSkeleton({super.key, this.rows = 3});

  final int rows;

  @override
  Widget build(BuildContext context) {
    final color = AppColorTokens.of(context).disabledBg;
    Widget bar(double width, double height) => Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: color, borderRadius: AppRadius.brSm),
    );
    return ExcludeSemantics(
      child: SectionGroup(
        children: [
          for (var i = 0; i < rows; i++)
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.space8,
                vertical: 10,
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: AppSpacing.space6),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bar(140, 16),
                      SizedBox(height: AppSpacing.space4),
                      bar(200, 12),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Tinted note for a fact the user must know before acting.
class SectionNote extends StatelessWidget {
  const SectionNote(this.text, {super.key, this.tone, this.icon});

  final String text;
  final Color? tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Container(
      padding: EdgeInsets.all(AppSpacing.space6),
      decoration: BoxDecoration(
        color: tone?.withValues(alpha: 0.12) ?? c.disabledBg,
        borderRadius: AppRadius.brLg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon ?? Icons.info_outline,
            size: 20,
            color: tone == null ? c.textSecondary : c.textOnTintOf(tone!),
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              text,
              style: AppTypography.footnote.copyWith(color: c.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

/// Round shortcut with its name below, for the few actions of a detail page.
class RoundAction extends StatelessWidget {
  const RoundAction({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.primary = false,
    this.loading = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool primary;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final enabled = onTap != null || loading;
    final foreground = !enabled
        ? c.textTertiary
        : primary
        ? c.onBrandFill
        : c.brandOnTint;
    return InkWell(
      onTap: loading ? null : onTap,
      borderRadius: AppRadius.brXl,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Ink(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: !enabled
                    ? c.disabledBg
                    : primary
                    ? c.brandFill
                    : c.brandSubtle,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: loading
                    ? SizedBox.square(
                        dimension: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: foreground,
                        ),
                      )
                    : Icon(icon, size: 24, color: foreground),
              ),
            ),
            SizedBox(height: AppSpacing.space2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: AppTypography.footnote.copyWith(
                fontWeight: FontWeight.w500,
                color: enabled ? c.textPrimary : c.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The look of `AppTextField` for form fields that need a validator.
InputDecoration sectionFieldDecoration(
  BuildContext context, {
  required String label,
  required String hint,
  Widget? suffix,
}) {
  final c = AppColorTokens.of(context);
  OutlineInputBorder border(Color color) => OutlineInputBorder(
    borderRadius: AppRadius.brLg,
    borderSide: BorderSide(color: color),
  );
  return InputDecoration(
    labelText: label,
    hintText: hint,
    suffixIcon: suffix,
    filled: true,
    fillColor: c.bgSurface,
    labelStyle: AppTypography.body.copyWith(color: c.textSecondary),
    hintStyle: AppTypography.body.copyWith(color: c.textTertiary),
    errorMaxLines: 3,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    border: border(c.border),
    enabledBorder: border(c.border),
    focusedBorder: border(c.brand),
    errorBorder: border(c.danger),
    focusedErrorBorder: border(c.danger),
  );
}
