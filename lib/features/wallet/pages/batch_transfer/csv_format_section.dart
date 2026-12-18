part of 'csv_import_page.dart';

/// Format documentation section mixin for [_CsvImportPageState].
///
/// Depends on [_CsvValidationMixin] for the shared text controller,
/// expanded state, and action callbacks (copy/paste/pick file).
mixin _CsvFormatSectionMixin on _CsvValidationMixin {
  Widget _buildFormatSection() {
    final blue = AppColorTokens.of(context).brand;
    // Text-safe brand shade for labels on the brand-tinted card.
    final blueText = AppColorTokens.of(context).brandOnTint;
    final itemBg = AppColorTokens.of(context).bgSurface;
    final subText = AppColorTokens.of(context).textSubtitle;
    final mainText = AppColorTokens.of(context).textPrimary;

    final pad16 = AppSpacing.space4;

    return Container(
      margin: EdgeInsets.all(pad16),
      decoration: BoxDecoration(
        color: blue.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(6.0),
        border: Border.all(color: blue.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildToggleHeader(blueText, pad16),
          if (_docExpanded) ...[
            Padding(
              padding: EdgeInsets.symmetric(horizontal: pad16),
              child: Divider(height: 1, color: blue.withValues(alpha: 0.2)),
            ),
            _buildExpandedContent(mainText, subText, itemBg, pad16),
          ],
          _buildActionRow(blueText, pad16),
        ],
      ),
    );
  }

  Widget _buildToggleHeader(Color blue, double pad16) {
    return InkWell(
      borderRadius: BorderRadius.circular(6.0),
      onTap: () => setState(() => _docExpanded = !_docExpanded),
      // Full-width toggle row, at least 44pt tall.
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: AppTouch.target),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: pad16, vertical: 6.0),
          child: Row(
            children: [
              Icon(Icons.description_outlined, color: blue, size: 14.0),
              SizedBox(width: AppSpacing.space2),
              Expanded(
                child: Text(
                  S.of(context).g_key_batch_csv_format,
                  style: AppTypography.bodySm.copyWith(
                    fontWeight: FontWeight.w600,
                    color: blue,
                  ),
                ),
              ),
              Icon(
                _docExpanded ? Icons.expand_less : Icons.expand_more,
                color: blue,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExpandedContent(
    Color mainText,
    Color subText,
    Color itemBg,
    double pad16,
  ) {
    final gap6 = SizedBox(height: AppSpacing.space2);
    final gap12 = SizedBox(height: 6.0);
    final bodyStyle = AppTypography.caption.copyWith(color: subText);
    final fieldStyle = bodyStyle.copyWith(
      fontFamily: 'monospace',
      fontWeight: FontWeight.w600,
    );

    return Padding(
      padding: EdgeInsets.all(pad16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _docSectionTitle(S.of(context).g_ui3_csv_columns, mainText),
          gap6,
          _docRow(
            'address',
            S.of(context).g_ui3_csv_address_desc,
            fieldStyle,
            bodyStyle,
          ),
          _docRow(
            'amount',
            S.of(context).g_ui3_csv_amount_desc,
            fieldStyle,
            bodyStyle,
          ),
          _docRow(
            'memo',
            S.of(context).g_ui3_csv_memo_desc,
            fieldStyle,
            bodyStyle,
          ),
          gap12,
          _docSectionTitle(S.of(context).g_ui3_csv_rules, mainText),
          gap6,
          _docBullet(S.of(context).g_ui3_csv_rule_header, bodyStyle),
          _docBullet(S.of(context).g_ui3_csv_rule_comments, bodyStyle),
          _docBullet(S.of(context).g_ui3_csv_rule_blank, bodyStyle),
          _docBullet(S.of(context).g_ui3_csv_rule_duplicates, bodyStyle),
          _docBullet(S.of(context).g_key_batch_max_recipients(200), bodyStyle),
          gap12,
          _docSectionTitle(S.of(context).g_ui3_csv_example, mainText),
          gap6,
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(6.0),
            decoration: BoxDecoration(
              color: itemBg,
              borderRadius: BorderRadius.circular(AppSpacing.space2),
            ),
            child: Text(
              '# Batch payment 2026-02-20\n'
              'address,amount,memo\n'
              '0x1234567890123456789012345678901234567890,1.5,Alice\n'
              '0xabcdefabcdefabcdefabcdefabcdefabcdefabcd,2.0,Bob\n'
              '0x9876543210987654321098765432109876543210,0.5,',
              style: AppTypography.captionSm.copyWith(
                fontWeight: FontWeight.w400,
                fontFamily: 'monospace',
                color: subText,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionRow(Color blue, double pad16) {
    return Padding(
      padding: EdgeInsets.fromLTRB(pad16, 0, pad16, 6.0),
      child: Row(
        children: [
          Expanded(
            child: _actionBtn(
              Icons.copy,
              S.of(context).g_ui3_copy_template,
              _copyTemplate,
              blue,
            ),
          ),
          SizedBox(width: AppSpacing.space2),
          Expanded(
            child: _actionBtn(
              Icons.paste,
              S.of(context).g_key_166,
              _pasteFromClipboard,
              blue,
            ),
          ),
          SizedBox(width: AppSpacing.space2),
          Expanded(
            child: _actionBtn(
              Icons.folder_open,
              S.of(context).g_ui3_pick_file,
              _pickFile,
              blue,
            ),
          ),
        ],
      ),
    );
  }

  Widget _docSectionTitle(String title, Color color) {
    return Text(
      title,
      style: AppTypography.caption.copyWith(
        fontWeight: FontWeight.w600,
        color: color,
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
          SizedBox(width: 65.0, child: Text(field, style: fieldStyle)),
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

  Widget _actionBtn(
    IconData icon,
    String label,
    VoidCallback onTap,
    Color blue,
  ) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 10.0),
      label: Text(
        label,
        style: AppTypography.captionSm.copyWith(fontWeight: FontWeight.w400),
      ),
      style: OutlinedButton.styleFrom(
        foregroundColor: blue,
        side: BorderSide(color: blue.withValues(alpha: 0.4)),
        padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      ),
    );
  }
}
