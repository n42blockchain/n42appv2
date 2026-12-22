// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Stateless UI helpers shared across all change-email step views.

Widget changeEmailCodeField({
  required TextEditingController ctrl,
  required FocusNode focus,
  required Color textColor,
  required Color fillColor,
  required Color accentColor,
  required Color subColor,
  required Color dangerColor,
  String? errorText,
  required ValueChanged<String> onChanged,
  required ValueChanged<String> onSubmitted,
}) {
  return TextField(
    controller: ctrl,
    focusNode: focus,
    keyboardType: TextInputType.number,
    textAlign: TextAlign.center,
    inputFormatters: [
      FilteringTextInputFormatter.digitsOnly,
      LengthLimitingTextInputFormatter(6),
    ],
    style: AppTypography.caption.copyWith(
      fontWeight: FontWeight.w600,
      color: textColor,
    ),
    decoration: changeEmailInputDeco(
      hint: '------',
      fillColor: fillColor,
      accentColor: accentColor,
      subColor: subColor,
      dangerColor: dangerColor,
      errorText: errorText,
      counterText: '',
    ),
    onChanged: onChanged,
    onSubmitted: onSubmitted,
  );
}

Widget changeEmailResendRow({
  required BuildContext context,
  required int countdown,
  required bool loading,
  required VoidCallback onTap,
  required Color accentColor,
  required Color subColor,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      AppButton(
        label: countdown > 0
            ? S.of(context).g_email_resend_countdown(countdown)
            : S.of(context).g_email_resend,
        variant: AppButtonVariant.text,
        expand: false,
        onPressed: (countdown > 0 || loading) ? null : onTap,
      ),
    ],
  );
}

Widget changeEmailPrimaryButton({
  required String label,
  required Future<void> Function() onPressed,
  required bool loading,
  required Color accentColor,
}) {
  return ConstrainedBox(
    // 48pt at 375, never below 44pt at 320 (48.0 was 41pt there); minHeight
    // instead of a fixed height so 130% text is not clipped.
    constraints: BoxConstraints(
      minWidth: double.infinity,
      minHeight: AppTouch.scaled(96),
    ),
    child: AppButton(
      label: label,
      loading: loading,
      onPressed: () async => onPressed(),
    ),
  );
}

Widget changeEmailBackButton({
  required String label,
  required VoidCallback onPressed,
  required Color subColor,
}) {
  return Center(
    child: AppButton(
      label: label,
      variant: AppButtonVariant.text,
      expand: false,
      onPressed: onPressed,
    ),
  );
}

InputDecoration changeEmailInputDeco({
  required String hint,
  required Color fillColor,
  required Color accentColor,
  required Color subColor,
  required Color dangerColor,
  String? errorText,
  String? counterText,
  Widget? suffixIcon,
}) {
  return InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(color: subColor),
    errorText: errorText,
    counterText: counterText,
    suffixIcon: suffixIcon,
    filled: true,
    fillColor: fillColor,
    contentPadding: EdgeInsets.symmetric(
      horizontal: AppSpacing.space4,
      vertical: AppSpacing.space4,
    ),
    border: OutlineInputBorder(
      borderRadius: AppRadius.brMd,
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: AppRadius.brMd,
      borderSide: BorderSide(color: accentColor, width: 1),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: AppRadius.brMd,
      borderSide: BorderSide(color: dangerColor, width: 1),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: AppRadius.brMd,
      borderSide: BorderSide(color: dangerColor, width: 1),
    ),
  );
}
