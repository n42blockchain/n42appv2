import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/features/wallet/models/coin_config_view.dart';
import 'package:n42_wallet/features/wallet/models/coin_model.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_utils.dart';
import 'package:n42_wallet/features/wallet/widgets/info_row.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/generated/l10n.dart';

/// The one send layout shared by every chain: recipient, amount, fee, then a
/// single primary action. Chains differ only in the fields they pass in.
class SendFormScaffold extends StatelessWidget {
  const SendFormScaffold({
    super.key,
    required this.title,
    required this.children,
    required this.onDismissKeyboard,
    required this.onSend,
    this.sendLabel,
    this.loading = false,
  });

  final String title;
  final List<Widget> children;
  final VoidCallback onDismissKeyboard;
  final VoidCallback? onSend;
  final String? sendLabel;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: '${S.of(context).g_key_37} $title'),
      body: SafeArea(
        child: GestureDetector(
          onTap: onDismissKeyboard,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.space8,
                    AppSpacing.space4,
                    AppSpacing.space8,
                    AppSpacing.space12,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: children,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.space8,
                  AppSpacing.space4,
                  AppSpacing.space8,
                  AppSpacing.space8,
                ),
                child: AppButton(
                  label: sendLabel ?? S.of(context).g_key_48,
                  onPressed: onSend,
                  loading: loading,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Recipient address with paste, scan and address-book actions.
///
/// The actions sit above the text so a long address gets the full card width.
class SendRecipientField extends StatelessWidget {
  const SendRecipientField({
    super.key,
    required this.coinType,
    required this.controller,
    required this.focusNode,
    required this.errorMessage,
    required this.onAddress,
    required this.onEditingComplete,
    this.onScan,
    this.showRecents = true,
    this.enabled = true,
    this.footer,
  });

  final String coinType;
  final TextEditingController controller;
  final FocusNode focusNode;
  final String errorMessage;

  /// Validates an address picked by paste, scan, address book or recents.
  final ValueChanged<String> onAddress;
  final VoidCallback onEditingComplete;

  /// Replaces the default scan, e.g. to support payment requests.
  final VoidCallback? onScan;
  final bool showRecents;
  final bool enabled;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    Widget action(IconData icon, String label, VoidCallback onTap) =>
        IconButton(
          icon: Icon(icon),
          iconSize: AppSpacing.space12 - AppSpacing.space2,
          color: AppColorTokens.of(context).textSecondary,
          tooltip: label,
          onPressed: enabled ? onTap : null,
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showRecents && enabled)
          RecentAddressBar(
            coinType: coinType,
            onSelected: (address) {
              controller.text = address;
              onAddress(address);
            },
          ),
        AppCard(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.space8,
            AppSpacing.space2,
            AppSpacing.space2,
            AppSpacing.space4,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: _FieldLabel(s.g_wallet_receiver_address)),
                  action(
                    Icons.paste_outlined,
                    s.g_key_166,
                    () => performPasteAddress(
                      context,
                      controller: controller,
                      onAddress: onAddress,
                    ),
                  ),
                  action(
                    Icons.qr_code_scanner,
                    s.g_key_4,
                    onScan ??
                        () => performScanQR(
                          context,
                          controller: controller,
                          onAddress: onAddress,
                        ),
                  ),
                  action(
                    Icons.menu_book_outlined,
                    s.g_key_108,
                    () => performPickAddress(
                      context,
                      coinType: coinType,
                      controller: controller,
                      onAddress: onAddress,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.only(right: AppSpacing.space4),
                child: _PlainField(
                  controller: controller,
                  focusNode: focusNode,
                  enabled: enabled,
                  hintText: s.g_key_155,
                  maxLines: 4,
                  // The field wraps, but an address has no line breaks.
                  inputFormatters: [
                    FilteringTextInputFormatter.singleLineFormatter,
                  ],
                  onEditingComplete: onEditingComplete,
                ),
              ),
            ],
          ),
        ),
        SendFieldError(errorMessage),
        ?footer,
        SizedBox(height: AppSpacing.space8),
      ],
    );
  }
}

/// Amount entry: the number leads, its fiat value and the balance follow.
class SendAmountCard extends StatelessWidget {
  const SendAmountCard({
    super.key,
    required this.coinModel,
    required this.controller,
    required this.focusNode,
    required this.errorMessage,
    required this.onChanged,
    required this.onEditingComplete,
    this.onMax,
    this.enabled = true,
    this.locked = false,
    this.balanceLines,
  });

  final CoinModel coinModel;
  final TextEditingController controller;
  final FocusNode focusNode;
  final String errorMessage;
  final ValueChanged<String> onChanged;
  final VoidCallback onEditingComplete;

  /// Null hides the Max action.
  final VoidCallback? onMax;
  final bool enabled;

  /// The amount came from a payment request and cannot be edited.
  final bool locked;

  /// Replaces the single balance line, e.g. to add reserve requirements.
  final List<String>? balanceLines;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final s = S.of(context);
    final unit = coinModel.config.unit.toUpperCase();
    final lines =
        balanceLines ??
        [s.g_ui_balance_value('${coinModel.balanceStringAll()} $unit')];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          padding: EdgeInsets.all(AppSpacing.space8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _FieldLabel(s.g_key_44),
              Row(
                children: [
                  Expanded(
                    child: ValueListenableBuilder(
                      valueListenable: controller,
                      builder: (context, value, _) => _PlainField(
                        controller: controller,
                        focusNode: focusNode,
                        enabled: enabled,
                        readOnly: locked,
                        hintText: '0',
                        style: _amountStyle(value.text.length),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        onChanged: onChanged,
                        onEditingComplete: onEditingComplete,
                      ),
                    ),
                  ),
                  SizedBox(width: AppSpacing.space4),
                  Text(
                    unit,
                    style: AppTypography.headline.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
                  if (locked)
                    Padding(
                      padding: EdgeInsets.only(left: AppSpacing.space4),
                      child: Icon(
                        Icons.lock_outline_rounded,
                        color: c.textSecondary,
                        size: AppSpacing.space8,
                      ),
                    ),
                ],
              ),
              _FiatValue(controller: controller, price: coinModel.coinPrice),
              SizedBox(height: AppSpacing.space4),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final line in lines)
                          Text(
                            line,
                            style: AppTypography.footnote.copyWith(
                              color: c.textSecondary,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (onMax != null && !locked) _MaxButton(onTap: onMax!),
                ],
              ),
            ],
          ),
        ),
        SendFieldError(errorMessage),
        SizedBox(height: AppSpacing.space8),
      ],
    );
  }

  /// Steps the size down so a full-precision amount stays readable.
  static TextStyle _amountStyle(int length) => switch (length) {
    <= 9 => AppTypography.displayXl,
    <= 14 => AppTypography.titleLg.copyWith(fontWeight: FontWeight.w700),
    _ => AppTypography.headline,
  };
}

/// A labelled optional field (memo, note, destination tag).
class SendExtraField extends StatelessWidget {
  const SendExtraField({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    this.focusNode,
    this.keyboardType,
    this.inputFormatters,
    this.onChanged,
    this.onEditingComplete,
    this.errorMessage = '',
    this.maxLines = 1,
    this.enabled = true,
    this.trailing,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;
  final String errorMessage;
  final int maxLines;
  final bool enabled;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.space8,
            AppSpacing.space6,
            AppSpacing.space8,
            AppSpacing.space2,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(child: _FieldLabel(label)),
                  if (trailing != null) _FieldLabel(trailing!),
                ],
              ),
              _PlainField(
                controller: controller,
                focusNode: focusNode,
                enabled: enabled,
                hintText: hintText,
                keyboardType: keyboardType,
                inputFormatters: inputFormatters,
                maxLines: maxLines,
                onChanged: onChanged,
                onEditingComplete: onEditingComplete,
              ),
            ],
          ),
        ),
        SendFieldError(errorMessage),
        SizedBox(height: AppSpacing.space8),
      ],
    );
  }
}

/// The transaction note, limited to 100 characters.
class SendNoteField extends StatelessWidget {
  const SendNoteField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.nextFocusNode,
    required this.errorMessage,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final FocusNode nextFocusNode;
  final String errorMessage;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => SendExtraField(
    label: S.of(context).g_key_wallet_k58,
    hintText: S.of(context).nicknameMessage(100),
    controller: controller,
    focusNode: focusNode,
    errorMessage: errorMessage,
    trailing: '${controller.text.length}/100',
    maxLines: 2,
    onChanged: onChanged,
    onEditingComplete: () => FocusScope.of(context).requestFocus(nextFocusNode),
  );
}

/// What the transfer costs and who pays for it.
class SendCostCard extends StatelessWidget {
  const SendCostCard({
    super.key,
    required this.coinModel,
    required this.fee,
    this.chainModel,
    this.feeExceedsBalance = false,
    this.rows = const [],
    this.advanced = const [],
  });

  final CoinModel coinModel;

  /// The fee row; it owns its horizontal padding so its ink spans the card.
  final Widget fee;

  /// The chain's native coin, which pays the fee of a token transfer.
  final CoinModel? chainModel;
  final bool feeExceedsBalance;

  /// Always visible rows, such as a total.
  final List<Widget> rows;

  /// Rows hidden behind "Advanced", such as the gas price and limit.
  final List<Widget> advanced;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final chain = chainModel;
    return AppCard(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          fee,
          if (feeExceedsBalance)
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.space8,
                0,
                AppSpacing.space8,
                AppSpacing.space4,
              ),
              child: SendErrorWidget(
                message: s.g_key_t_29(chain?.config.unit.toUpperCase() ?? ''),
              ),
            ),
          ...rows,
          if (coinModel.config.isContract)
            InfoRow(
              label: '${chain?.config.unit.toUpperCase() ?? ''} ${s.g_key_29}'
                  .trim(),
              value: chain == null
                  ? '—'
                  : '${chain.balanceStringAll()} ${chain.config.unit.toUpperCase()}',
            ),
          InfoRow(
            label: s.g_wallet_sender_address,
            value: shortenAddress(coinModel.address?.toString().trim() ?? ''),
            tooltip: coinModel.address?.toString().trim(),
          ),
          if (advanced.isNotEmpty)
            Material(
              type: MaterialType.transparency,
              child: ExpansionTile(
                shape: const Border(),
                collapsedShape: const Border(),
                minTileHeight: AppTouch.target,
                tilePadding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.space8,
                ),
                title: Text(
                  s.g_key_aa_details,
                  style: AppTypography.subheadline.copyWith(
                    color: AppColorTokens.of(context).textSecondary,
                  ),
                ),
                children: advanced,
              ),
            ),
        ],
      ),
    );
  }
}

/// Validation message under a field: the icon carries the state, not color.
class SendFieldError extends StatelessWidget {
  const SendFieldError(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    if (message.isEmpty) return const SizedBox.shrink();
    final c = AppColorTokens.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.space8,
        AppSpacing.space4,
        AppSpacing.space8,
        0,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.error_outline, size: AppSpacing.space8, color: c.danger),
          SizedBox(width: AppSpacing.space2),
          Expanded(
            child: Text(
              message,
              style: AppTypography.footnote.copyWith(
                color: AppContrast.ensure(c.danger, [
                  c.bgBase,
                  c.bgSurface,
                ], darken: Theme.of(context).brightness != Brightness.dark),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Form-level error, shown above the send button's content.
class SendErrorWidget extends StatelessWidget {
  const SendErrorWidget({super.key, required this.message, this.margin});

  final String message;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    if (message.isEmpty) return const SizedBox.shrink();
    final c = AppColorTokens.of(context);
    return Container(
      margin: margin,
      padding: EdgeInsets.all(AppSpacing.space6),
      decoration: BoxDecoration(
        borderRadius: AppRadius.brLg,
        color: c.dangerBg,
      ),
      // Red body text on the red tint measured about 2.6:1; the icon carries
      // the error state and the message uses the primary label color.
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.error_outline,
            size: AppTypography.title.fontSize,
            color: c.danger,
          ),
          SizedBox(width: AppSpacing.space4),
          Expanded(
            child: Text(
              message,
              style: AppTypography.subheadline.copyWith(color: c.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: AppTypography.footnote.copyWith(
      color: AppColorTokens.of(context).textSecondary,
    ),
  );
}

class _FiatValue extends StatelessWidget {
  const _FiatValue({required this.controller, required this.price});

  final TextEditingController controller;
  final double price;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: controller,
    builder: (context, value, _) {
      final text = fiatText(double.tryParse(value.text) ?? 0, price);
      if (text == null) return const SizedBox.shrink();
      return Text(
        text,
        style: AppTypography.subheadline.copyWith(
          color: AppColorTokens.of(context).textSecondary,
        ),
      );
    },
  );
}

class _MaxButton extends StatelessWidget {
  const _MaxButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    // The pill is 32 high; the ink target around it keeps 44.
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.brPill,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: AppTouch.target,
            minHeight: AppTouch.target,
          ),
          child: Center(
            widthFactor: 1,
            heightFactor: 1,
            child: Ink(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.space6,
                vertical: AppSpacing.space2,
              ),
              decoration: BoxDecoration(
                color: c.brandSubtle,
                borderRadius: AppRadius.brPill,
              ),
              child: Text(
                S.of(context).g_key_197,
                style: AppTypography.subheadline.copyWith(
                  color: c.brandOnTint,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Borderless input. The line-height multiplier is dropped because it pushes
/// the hint baseline up inside a single-line field.
class _PlainField extends StatelessWidget {
  const _PlainField({
    required this.controller,
    required this.hintText,
    this.focusNode,
    this.enabled = true,
    this.readOnly = false,
    this.style,
    this.keyboardType,
    this.inputFormatters,
    this.maxLines = 1,
    this.onChanged,
    this.onEditingComplete,
  });

  final TextEditingController controller;
  final String hintText;
  final FocusNode? focusNode;
  final bool enabled;
  final bool readOnly;
  final TextStyle? style;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final int maxLines;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final base = style ?? AppTypography.body;
    TextStyle flat(Color color) => TextStyle(
      color: color,
      fontFamily: base.fontFamily,
      fontSize: base.fontSize,
      fontWeight: base.fontWeight,
      letterSpacing: base.letterSpacing,
    );
    return TextField(
      controller: controller,
      focusNode: focusNode,
      enabled: enabled,
      readOnly: readOnly,
      style: flat(c.textPrimary),
      textAlignVertical: TextAlignVertical.top,
      textInputAction: TextInputAction.next,
      keyboardType: keyboardType ?? TextInputType.text,
      inputFormatters: inputFormatters,
      minLines: 1,
      maxLines: maxLines,
      onChanged: onChanged,
      onEditingComplete: onEditingComplete,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: flat(c.textTertiary),
        filled: false,
        contentPadding: EdgeInsets.zero,
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        focusedErrorBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
      ),
    );
  }
}
