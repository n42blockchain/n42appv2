// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/models/batch_transfer_model.dart';

part 'csv_validation.dart';
part 'csv_format_section.dart';

/// CSV 导入页面
///
/// 返回值：用户确认后的 CSV 原始文本（含注释行/空行），由
/// [BatchTransferProvider.parseCsv] 做最终解析。
class CsvImportPage extends StatefulWidget {
  final String tokenSymbol;
  final int decimals;

  const CsvImportPage({
    super.key,
    required this.tokenSymbol,
    required this.decimals,
  });

  @override
  State<CsvImportPage> createState() => _CsvImportPageState();
}

class _CsvImportPageState extends State<CsvImportPage>
    with _CsvValidationMixin, _CsvFormatSectionMixin {
  @override
  void initState() {
    super.initState();
    _textController.addListener(_updateStats);
  }

  @override
  void dispose() {
    _textController
      ..removeListener(_updateStats)
      ..dispose();
    super.dispose();
  }

  void _updateStats() {
    // The controller also fires on cursor moves; rows depend on text only.
    if (_textController.text == _checkedText) return;
    _checkedText = _textController.text;
    setState(() => _check = _checkRows(_dataRows(_checkedText)));
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final c = AppColorTokens.of(context);
    final secondary = AppTypography.footnote.copyWith(color: c.textSecondary);
    return Scaffold(
      appBar: AppBar(title: Text(s.g_key_batch_import_csv)),
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.space8,
                    AppSpacing.space4,
                    AppSpacing.space8,
                    AppSpacing.space6,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildActionRow(),
                        SizedBox(height: AppSpacing.space4),
                        _buildInput(),
                        if (_hasContent) ...[
                          SizedBox(height: AppSpacing.space6),
                          Text(
                            _dataRows(_checkedText).rows.length >
                                    _CsvValidationMixin._maxRows
                                ? s.g_key_batch_max_recipients(
                                    _CsvValidationMixin._maxRows,
                                  )
                                : s.g_ui_validation_counts(
                                    _check.valid,
                                    _check.errors.length,
                                  ),
                            style: secondary,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
                  sliver: SliverList.builder(
                    itemCount: _check.errors.length,
                    itemBuilder: (_, index) => _issueRow(_check.errors[index]),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.all(AppSpacing.space8),
                  sliver: SliverToBoxAdapter(child: _buildFormatSection()),
                ),
              ],
            ),
          ),
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildInput() {
    final c = AppColorTokens.of(context);
    final style = AppTypography.footnote.copyWith(
      fontFamily: 'monospace',
      color: c.textPrimary,
    );
    return AppCard(
      padding: EdgeInsets.zero,
      child: TextField(
        controller: _textController,
        minLines: 8,
        maxLines: 14,
        style: style,
        decoration: InputDecoration(
          hintText:
              '# Comments start with #\n'
              'address,amount,memo\n'
              '0x1234...5678,1.0,Alice\n'
              '0xabcd...efgh,2.5,Bob',
          hintMaxLines: 6,
          hintStyle: style.copyWith(color: c.textSecondary),
          filled: false,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding: EdgeInsets.all(AppSpacing.space8),
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    final s = S.of(context);
    return SafeArea(
      top: false,
      minimum: EdgeInsets.only(bottom: AppSpacing.space8),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.space8,
          AppSpacing.space4,
          AppSpacing.space8,
          0,
        ),
        child: Row(
          children: [
            Expanded(
              child: AppButton(
                label: s.g_key_batch_clear_all,
                onPressed: _hasContent ? _clearInput : null,
                variant: AppButtonVariant.secondary,
              ),
            ),
            SizedBox(width: AppSpacing.space6),
            Expanded(
              flex: 2,
              child: AppButton(
                label: s.g_ui_import_valid(_check.valid),
                onPressed: _hasContent ? _importData : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
