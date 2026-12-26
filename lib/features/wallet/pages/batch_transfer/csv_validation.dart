part of 'csv_import_page.dart';

typedef _RowCheck = ({int valid, List<String> errors});

/// CSV validation, import logic and shared state for [_CsvImportPageState].
mixin _CsvValidationMixin on State<CsvImportPage> {
  final TextEditingController _textController = TextEditingController();
  static const _maxRows = 200;
  String _checkedText = '';
  _RowCheck _check = (valid: 0, errors: const []);

  bool get _hasContent => _textController.text.trim().isNotEmpty;

  void _showSnack(String message, {Color? color, Color? textColor}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: TextStyle(color: textColor)),
        behavior: SnackBarBehavior.floating,
        backgroundColor: color,
      ),
    );
  }

  void _importData() {
    final rawContent = _textController.text.trim();
    if (rawContent.isEmpty) return;

    if (_filterDataLines(rawContent).isEmpty) {
      _showSnack(S.of(context).g_ui_csv_no_data);
      return;
    }
    final data = _dataRows(rawContent);
    final rows = data.rows;

    if (rows.isEmpty) {
      _showSnack(S.of(context).g_ui_csv_header_only);
      return;
    }
    if (rows.length > _maxRows) {
      _showSnack(
        S.of(context).g_key_batch_max_recipients(_maxRows),
        color: AppColorTokens.of(context).warning,
        // White on orange is ~2.2:1; use the dark warning label.
        textColor: AppColorTokens.of(context).onWarningFill,
      );
      return;
    }

    final check = _checkRows(data);
    if (check.errors.isEmpty) {
      Navigator.pop(context, rawContent);
      return;
    }
    _showValidationDialog(check.valid, check.errors, rawContent);
  }

  ({List<String> rows, bool hasHeader}) _dataRows(String text) {
    final lines = _filterDataLines(text);
    final hasHeader = lines.isNotEmpty && _isHeaderLine(lines[0]);
    return (
      rows: hasHeader ? lines.skip(1).toList() : lines,
      hasHeader: hasHeader,
    );
  }

  /// Checks each row the way the import will read it.
  _RowCheck _checkRows(({List<String> rows, bool hasHeader}) data) {
    final s = S.of(context);
    final errors = <String>[];
    final seenAddresses = <String>{};
    var valid = 0;

    for (final (i, row) in data.rows.indexed) {
      final lineNum = i + (data.hasHeader ? 2 : 1);
      final parts = row.split(',');
      if (parts.length < 2) {
        errors.add(s.g_ui_csv_missing_fields(lineNum));
        continue;
      }
      final address = parts[0].trim();
      if (!_evmAddressRegex.hasMatch(address)) {
        errors.add(s.g_key_batch_invalid_address(lineNum));
        continue;
      }
      try {
        BatchTransferItem.fromCsvRow(row, i, widget.decimals);
      } on FormatException {
        errors.add(s.g_key_batch_invalid_amount(lineNum));
        continue;
      }
      if (!seenAddresses.add(address.toLowerCase())) {
        errors.add(s.g_key_batch_duplicate_address(lineNum));
      }
      valid++;
    }
    return (valid: valid, errors: errors);
  }

  List<String> _filterDataLines(String rawContent) {
    return rawContent
        .split('\n')
        .map((l) => l.trim())
        .where((l) => l.isNotEmpty && !l.startsWith('#'))
        .toList();
  }

  bool _isHeaderLine(String line) {
    return line.toLowerCase().startsWith('address') ||
        (!line.startsWith('0x') && !_looksLikeDataRow(line));
  }

  bool _looksLikeDataRow(String line) {
    final parts = line.split(',');
    return parts.length >= 2 && parts[0].trim().startsWith('0x');
  }

  static final _evmAddressRegex = RegExp(r'^0x[a-fA-F0-9]{40}$');

  /// Clearing the pasted CSV cannot be undone, so ask first.
  Future<void> _clearInput() async {
    final s = S.of(context);
    final ok = await AppDialog.confirm(
      context,
      title: s.g_key_batch_clear_all,
      confirmText: s.g_key_batch_clear_all,
      danger: true,
    );
    if (ok && mounted) _textController.clear();
  }

  void _copyTemplate() {
    const template =
        '# Batch transfer template\n'
        '# Columns: address, amount, memo(optional)\n'
        'address,amount,memo\n'
        '0x1234567890123456789012345678901234567890,1.5,Payment 1\n'
        '0xabcdefabcdefabcdefabcdefabcdefabcdefabcd,2.0,Payment 2\n'
        '0x9876543210987654321098765432109876543210,0.5,';

    Clipboard.setData(const ClipboardData(text: template));
    _showSnack(S.of(context).g_ui_template_copied);
  }

  Future<void> _pasteFromClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    if (!mounted) return;
    if (data?.text != null && data!.text!.isNotEmpty) {
      _textController.text = data.text!;
    } else {
      _showSnack(S.of(context).g_ui_clipboard_empty);
    }
  }

  Future<void> _pickFile() async {
    try {
      final files = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['csv', 'txt'],
      );
      if (!mounted) return;
      if (files.isNotEmpty) {
        final path = files.first.path;
        if (path != null) {
          final content = await File(path).readAsString();
          if (!mounted) return;
          _textController.text = content;
        }
      }
    } catch (e) {
      if (!mounted) return;
      _showSnack(
        S.of(context).g_ui_file_read_failed,
        color: AppColorTokens.of(context).dangerFill,
      );
    }
  }

  Widget _issueRow(String message) {
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.space4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.error_outline, size: AppSpacing.space8, color: c.danger),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              message,
              style: AppTypography.footnote.copyWith(color: c.textPrimary),
            ),
          ),
        ],
      ),
    );
  }

  void _showValidationDialog(
    int validCount,
    List<String> errors,
    String rawContent,
  ) {
    final c = AppColorTokens.of(context);

    showDialog<void>(
      context: context,
      builder: (ctx) => AppDialog(
        title: S.of(context).g_ui_validation_issues,
        titleIcon: Icons.warning_amber,
        content: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S
                      .of(context)
                      .g_ui_validation_counts(validCount, errors.length),
                  style: AppTypography.body.copyWith(color: c.textSecondary),
                ),
                SizedBox(height: AppSpacing.space6),
                Text(
                  S.of(context).g_ui_issues_label,
                  style: AppTypography.bodyStrong.copyWith(
                    color: c.textPrimary,
                  ),
                ),
                SizedBox(height: AppSpacing.space4),
                for (final error in errors.take(5)) _issueRow(error),
                if (errors.length > 5)
                  Text(
                    S.of(context).g_ui_validation_more(errors.length - 5),
                    style: AppTypography.footnote.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
              ],
            ),
          ),
        ),
        confirmText: validCount > 0
            ? S.of(context).g_ui_import_valid(validCount)
            : null,
        cancelText: S.of(context).g_key_79,
        onConfirm: validCount > 0
            ? () {
                Navigator.pop(ctx);
                Navigator.pop(context, rawContent);
              }
            : null,
        onCancel: () => Navigator.pop(ctx),
      ),
    );
  }
}
