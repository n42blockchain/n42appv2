import 'package:flutter/material.dart';

import '../../../core/design_system/design_system.dart';

/// Says on every lab screen, first and in words, that nothing here is real.
class LabNotice extends StatelessWidget {
  const LabNotice({super.key, required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return LabPanel(
      color: c.warning.withValues(alpha: 0.12),
      children: [
        Row(
          children: [
            Icon(Icons.science_outlined, color: c.textOnTintOf(c.warning)),
            SizedBox(width: AppSpacing.space4),
            Expanded(
              child: Text(
                title,
                style: AppTypography.headline.copyWith(color: c.textPrimary),
              ),
            ),
          ],
        ),
        LabNote(message),
      ],
    );
  }
}

/// One group of lab controls; the surface tone does the grouping.
class LabPanel extends StatelessWidget {
  const LabPanel({super.key, required this.children, this.color});

  final List<Widget> children;
  final Color? color;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: AppSpacing.space6),
    child: Material(
      color: color ?? AppColorTokens.of(context).bgSurface,
      borderRadius: AppRadius.brXl,
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.space8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: AppSpacing.space6,
          children: children,
        ),
      ),
    ),
  );
}

class LabTitle extends StatelessWidget {
  const LabTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: AppTypography.headline.copyWith(
      color: AppColorTokens.of(context).textPrimary,
    ),
  );
}

class LabNote extends StatelessWidget {
  const LabNote(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: AppTypography.footnote.copyWith(
      color: AppColorTokens.of(context).textSecondary,
    ),
  );
}

class LabError extends StatelessWidget {
  const LabError(this.message, {super.key, required this.messageKey});

  final String message;
  final Key messageKey;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Semantics(
      liveRegion: true,
      child: LabPanel(
        color: c.danger.withValues(alpha: 0.12),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.error_outline_rounded,
                color: c.textOnTintOf(c.danger),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Text(
                  message,
                  key: messageKey,
                  style: AppTypography.subheadline.copyWith(
                    color: c.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

InputDecoration labInput(BuildContext context, String label) {
  final c = AppColorTokens.of(context);
  OutlineInputBorder border(Color color) => OutlineInputBorder(
    borderRadius: AppRadius.brLg,
    borderSide: BorderSide(color: color),
  );
  return InputDecoration(
    labelText: label,
    labelStyle: AppTypography.subheadline.copyWith(color: c.textSecondary),
    filled: true,
    fillColor: c.bgBase,
    border: border(Colors.transparent),
    enabledBorder: border(Colors.transparent),
    disabledBorder: border(Colors.transparent),
    focusedBorder: border(c.brand),
  );
}

/// Quiet fill for every action that is not the screen's main one.
ButtonStyle labSecondaryButton(BuildContext context) {
  final c = AppColorTokens.of(context);
  return ButtonStyle(
    side: const WidgetStatePropertyAll(BorderSide.none),
    backgroundColor: WidgetStateProperty.resolveWith(
      (states) =>
          states.contains(WidgetState.disabled) ? c.disabledBg : c.brandSubtle,
    ),
    foregroundColor: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.disabled)
          ? c.textTertiary
          : c.brandOnTint,
    ),
  );
}
