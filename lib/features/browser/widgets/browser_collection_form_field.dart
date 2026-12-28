import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

/// Form field shared by the add/edit bookmark pages.
///
/// The ambient `InputDecorationTheme` paints an `OutlineInputBorder` even when
/// `border` / `focusedBorder` are set to `InputBorder.none` (via `enabledBorder`),
/// which previously produced a nested double box and a left stub. This widget
/// overrides every border state explicitly so each field is a single card.
class BrowserCollectionFormField extends StatelessWidget {
  const BrowserCollectionFormField({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    required this.focusNode,
    required this.nextFocusNode,
    required this.errorMessage,
    this.maxLines = 1,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;
  final FocusNode focusNode;
  final FocusNode nextFocusNode;
  final String errorMessage;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final tokens = AppColorTokens.of(context);
    final singleLine = maxLines == 1;
    final enabledBorder = OutlineInputBorder(
      borderRadius: AppRadius.brMd,
      borderSide: BorderSide(color: tokens.brandSubtle),
    );

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space8,
        vertical: AppSpacing.space4,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTypography.body.copyWith(color: tokens.textSubtitle),
          ),
          SizedBox(height: AppSpacing.space4),
          TextField(
            controller: controller,
            focusNode: focusNode,
            maxLines: maxLines,
            textInputAction: TextInputAction.next,
            keyboardType: TextInputType.text,
            textAlignVertical: singleLine
                ? TextAlignVertical.center
                : TextAlignVertical.top,
            style: AppTypography.body.copyWith(color: tokens.textPrimary),
            decoration: InputDecoration(
              hintText: hintText,
              filled: true,
              fillColor: tokens.bgSurface,
              border: enabledBorder,
              enabledBorder: enabledBorder,
              focusedBorder: OutlineInputBorder(
                borderRadius: AppRadius.brMd,
                borderSide: BorderSide(color: tokens.brand),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: AppRadius.brMd,
                borderSide: BorderSide(color: tokens.danger),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: AppRadius.brMd,
                borderSide: BorderSide(color: tokens.danger),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: AppSpacing.space4,
                vertical: AppSpacing.space4,
              ),
              constraints: BoxConstraints(
                minHeight: singleLine ? 48.0 : 120.0,
              ),
            ),
            onSubmitted: (_) {
              FocusScope.of(context).requestFocus(nextFocusNode);
            },
          ),
          if (errorMessage.isNotEmpty) ...[
            SizedBox(height: AppSpacing.space2),
            Text(
              errorMessage,
              style: AppTypography.caption.copyWith(color: tokens.danger),
            ),
          ],
        ],
      ),
    );
  }
}
