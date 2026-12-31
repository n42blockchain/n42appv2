part of 'csv_import_page.dart';

/// Format documentation section mixin for [_CsvImportPageState].
///
/// Depends on [_CsvValidationMixin] for the shared text controller,
/// expanded state, and action callbacks (copy/paste/pick file).
mixin _CsvFormatSectionMixin on _CsvValidationMixin {
  Widget _buildFormatSection() {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    final gap = SizedBox(height: AppSpacing.space4);
    final body = AppTypography.footnote.copyWith(color: c.textSecondary);
    final field = body.copyWith(
      fontFamily: 'monospace',
      fontWeight: FontWeight.w600,
    );
    return AppCard(
      padding: EdgeInsets.zero,
      child: Material(
        type: MaterialType.transparency,
        child: ExpansionTile(
          shape: const Border(),
          title: Text(
            s.g_key_batch_csv_format,
            style: AppTypography.subheadline.copyWith(color: c.textPrimary),
          ),
          childrenPadding: EdgeInsets.fromLTRB(
            AppSpacing.space8,
            0,
            AppSpacing.space8,
            AppSpacing.space8,
          ),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _docSectionTitle(s.g_ui3_csv_columns),
            _docRow('address', s.g_ui3_csv_address_desc, field, body),
            _docRow('amount', s.g_ui3_csv_amount_desc, field, body),
            _docRow('memo', s.g_ui3_csv_memo_desc, field, body),
            gap,
            _docSectionTitle(s.g_ui3_csv_rules),
            _docBullet(s.g_ui3_csv_rule_header, body),
            _docBullet(s.g_ui3_csv_rule_comments, body),
            _docBullet(s.g_ui3_csv_rule_blank, body),
            _docBullet(s.g_ui3_csv_rule_duplicates, body),
            _docBullet(s.g_key_batch_max_recipients(200), body),
            gap,
            _docSectionTitle(s.g_ui3_csv_example),
            Text(
              '# Batch payment 2026-02-20\n'
              'address,amount,memo\n'
              '0x1234567890123456789012345678901234567890,1.5,Alice\n'
              '0xabcdefabcdefabcdefabcdefabcdefabcdefabcd,2.0,Bob\n'
              '0x9876543210987654321098765432109876543210,0.5,',
              style: body.copyWith(fontFamily: 'monospace'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionRow() {
    final s = S.of(context);
    return Wrap(
      spacing: AppSpacing.space4,
      children: [
        _actionBtn(Icons.folder_open, s.g_ui3_pick_file, _pickFile),
        _actionBtn(Icons.paste, s.g_key_166, _pasteFromClipboard),
        _actionBtn(Icons.copy, s.g_ui3_copy_template, _copyTemplate),
      ],
    );
  }

  Widget _docSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space2),
      child: Text(
        title,
        style: AppTypography.footnote.copyWith(
          fontWeight: FontWeight.w600,
          color: AppColorTokens.of(context).textPrimary,
        ),
      ),
    );
  }

  Widget _docRow(
    String field,
    String desc,
    TextStyle fieldStyle,
    TextStyle descStyle,
  ) {
    return Padding(
      padding: EdgeInsets.only(bottom: 2.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 72.0, child: Text(field, style: fieldStyle)),
          Expanded(child: Text(desc, style: descStyle)),
        ],
      ),
    );
  }

  Widget _docBullet(String text, TextStyle style) {
    return Padding(
      padding: EdgeInsets.only(bottom: 2.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ', style: style),
          Expanded(child: Text(text, style: style)),
        ],
      ),
    );
  }

  Widget _actionBtn(IconData icon, String label, VoidCallback onTap) {
    return AppButton(
      label: label,
      onPressed: onTap,
      icon: icon,
      variant: AppButtonVariant.text,
      expand: false,
    );
  }
}
