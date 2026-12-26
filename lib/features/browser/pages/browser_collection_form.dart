// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'package:flutter/material.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// Name, URL and note of a bookmark, with Save pinned at the bottom.
/// Shared by the pages that add and edit one.
class BrowserCollectionForm extends StatelessWidget {
  const BrowserCollectionForm({
    super.key,
    required this.title,
    required this.url,
    required this.desc,
    required this.titleError,
    required this.urlError,
    required this.saving,
    required this.onSave,
  });

  final TextEditingController title;
  final TextEditingController url;
  final TextEditingController desc;
  final String titleError;
  final String urlError;
  final bool saving;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final gap = SizedBox(height: AppSpacing.space12);
    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(AppSpacing.space8),
              children: [
                _field(
                  context,
                  s.g_browser_key6,
                  s.g_browser_key7,
                  title,
                  error: titleError,
                ),
                gap,
                _field(
                  context,
                  s.g_browser_key8,
                  s.g_browser_key1,
                  url,
                  error: urlError,
                  keyboardType: TextInputType.url,
                ),
                gap,
                _field(
                  context,
                  s.g_browser_key9,
                  s.g_browser_key10,
                  desc,
                  maxLines: 5,
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(AppSpacing.space8),
            child: AppButton(
              label: s.g_key_115,
              loading: saving,
              onPressed: onSave,
            ),
          ),
        ],
      ),
    );
  }

  Widget _field(
    BuildContext context,
    String label,
    String hint,
    TextEditingController controller, {
    String error = '',
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    final c = AppColorTokens.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.subheadline.copyWith(color: c.textSecondary),
        ),
        SizedBox(height: AppSpacing.space4),
        TextField(
          controller: controller,
          keyboardType: maxLines > 1 ? TextInputType.multiline : keyboardType,
          textInputAction: maxLines > 1
              ? TextInputAction.newline
              : TextInputAction.next,
          minLines: 1,
          maxLines: maxLines,
          style: AppTypography.body.copyWith(color: c.textPrimary),
          decoration: InputDecoration(
            hintText: hint,
            errorText: error.isEmpty ? null : error,
            filled: true,
            fillColor: c.bgSurface,
            contentPadding: EdgeInsets.all(AppSpacing.space6),
            border: _border(Colors.transparent),
            enabledBorder: _border(Colors.transparent),
            focusedBorder: _border(c.brand),
            errorBorder: _border(c.danger),
            focusedErrorBorder: _border(c.danger),
          ),
        ),
      ],
    );
  }

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: AppRadius.brMd,
    borderSide: BorderSide(color: color),
  );
}
