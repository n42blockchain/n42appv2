part of 'transaction_history_list.dart';

mixin _TransactionHistoryWidgetsMixin on _TransactionHistoryLogicMixin {
  void showFilterSheet() {
    TransactionHistoryFilter temp = filter;

    showAppSheet<void>(
      context,
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (ctx, setSS) {
            return SingleChildScrollView(
              padding: EdgeInsets.only(
                left: AppSpacing.space6,
                right: AppSpacing.space6,
                top: AppSpacing.space2,
                bottom:
                    MediaQuery.of(ctx).viewInsets.bottom + AppSpacing.space6,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFilterHeader(
                    ctx,
                    setSS,
                    () => temp = temp.clear(),
                    (t) => temp = t,
                  ),
                  SizedBox(height: AppSpacing.space2),
                  _buildDirectionSection(ctx, setSS, temp, (t) => temp = t),
                  SizedBox(height: AppSpacing.space8),
                  _buildStatusSection(ctx, setSS, temp, (t) => temp = t),
                  SizedBox(height: AppSpacing.space8),
                  _buildDateRangeSection(ctx, setSS, temp, (t) => temp = t),
                  SizedBox(height: AppSpacing.space4),
                  AppButton(
                    label: S.of(ctx).g_key_78,
                    onPressed: () {
                      filter = temp;
                      loadAll();
                      Navigator.pop(ctx);
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildFilterHeader(
    BuildContext ctx,
    StateSetter setSS,
    VoidCallback onClear,
    ValueChanged<TransactionHistoryFilter> onUpdate,
  ) {
    return Row(
      children: [
        Text(
          S.of(ctx).g_key_filter,
          style: AppTypography.title.copyWith(
            color: AppColorTokens.of(ctx).textPrimary,
          ),
        ),
        const Spacer(),
        AppButton(
          label: S.of(ctx).g_key_reset,
          variant: AppButtonVariant.text,
          expand: false,
          onPressed: () => setSS(onClear),
        ),
      ],
    );
  }

  Widget _sectionLabel(String text) {
    return Text(
      text,
      style: AppTypography.footnote.copyWith(
        color: AppColorTokens.of(context).textSecondary,
      ),
    );
  }

  Widget _buildDirectionSection(
    BuildContext ctx,
    StateSetter setSS,
    TransactionHistoryFilter temp,
    ValueChanged<TransactionHistoryFilter> onUpdate,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionLabel(S.of(ctx).g_key_tx_filter_direction),
        SizedBox(height: AppSpacing.space4),
        Wrap(
          spacing: AppSpacing.space4,
          runSpacing: AppSpacing.space4,
          children: [
            AppFilterChip(
              label: S.of(ctx).g_audit_all,
              selected: temp.direction == null,
              onSelected: (_) =>
                  setSS(() => onUpdate(temp.copyWith(direction: null))),
            ),
            AppFilterChip(
              label: S.of(ctx).g_key_t_4,
              selected: temp.direction == 'out',
              onSelected: (_) =>
                  setSS(() => onUpdate(temp.copyWith(direction: 'out'))),
            ),
            AppFilterChip(
              label: S.of(ctx).g_key_t_5,
              selected: temp.direction == 'in',
              onSelected: (_) =>
                  setSS(() => onUpdate(temp.copyWith(direction: 'in'))),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatusSection(
    BuildContext ctx,
    StateSetter setSS,
    TransactionHistoryFilter temp,
    ValueChanged<TransactionHistoryFilter> onUpdate,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionLabel(S.of(ctx).g_key_wallet_k33),
        SizedBox(height: AppSpacing.space4),
        Wrap(
          spacing: AppSpacing.space4,
          runSpacing: AppSpacing.space4,
          children: [
            AppFilterChip(
              label: S.of(ctx).g_audit_all,
              selected: temp.status == null,
              onSelected: (_) =>
                  setSS(() => onUpdate(temp.copyWith(status: null))),
            ),
            AppFilterChip(
              label: S.of(ctx).g_key_t_1,
              selected: temp.status == 1,
              onSelected: (_) =>
                  setSS(() => onUpdate(temp.copyWith(status: 1))),
            ),
            AppFilterChip(
              label: S.of(ctx).g_key_t_2,
              selected: temp.status == 0,
              onSelected: (_) =>
                  setSS(() => onUpdate(temp.copyWith(status: 0))),
            ),
            AppFilterChip(
              label: S.of(ctx).g_key_t_3,
              selected: temp.status == 2,
              onSelected: (_) =>
                  setSS(() => onUpdate(temp.copyWith(status: 2))),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDateRangeSection(
    BuildContext ctx,
    StateSetter setSS,
    TransactionHistoryFilter temp,
    ValueChanged<TransactionHistoryFilter> onUpdate,
  ) {
    final hasDateFilter = temp.dateFrom != null || temp.dateTo != null;
    final dateText = hasDateFilter
        ? '${temp.dateFrom != null ? DateFormat('yyyy-MM-dd').format(temp.dateFrom!) : S.of(ctx).g_key_tx_filter_date_from}'
              ' → '
              '${temp.dateTo != null ? DateFormat('yyyy-MM-dd').format(temp.dateTo!) : S.of(ctx).g_key_tx_filter_date_to}'
        : '${S.of(ctx).g_key_tx_filter_date_from} → ${S.of(ctx).g_key_tx_filter_date_to}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionLabel(S.of(ctx).g_key_tx_filter_date_range),
        SizedBox(height: AppSpacing.space2),
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            dateText,
            style: AppTypography.subheadline.copyWith(
              color: AppColorTokens.of(ctx).textPrimary,
            ),
          ),
          trailing: Icon(Icons.calendar_today_outlined, size: 20),
          onTap: () async {
            final range = await showDateRangePicker(
              context: ctx,
              firstDate: DateTime(2020),
              lastDate: DateTime.now(),
              initialDateRange: temp.dateFrom != null
                  ? DateTimeRange(
                      start: temp.dateFrom!,
                      end: temp.dateTo ?? DateTime.now(),
                    )
                  : null,
            );
            if (range != null && ctx.mounted) {
              setSS(
                () => onUpdate(
                  temp.copyWith(dateFrom: range.start, dateTo: range.end),
                ),
              );
            }
          },
        ),
        if (hasDateFilter)
          AppButton(
            label: S.of(ctx).g_history_clear_dates,
            variant: AppButtonVariant.text,
            expand: false,
            onPressed: () => setSS(
              () => onUpdate(temp.copyWith(dateFrom: null, dateTo: null)),
            ),
          ),
      ],
    );
  }
}
