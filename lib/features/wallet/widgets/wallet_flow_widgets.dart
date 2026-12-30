import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/utils/responsive_utils.dart';
import 'package:n42_wallet/features/wallet/models/mess_mnemonic_words_item.dart';
import 'package:n42_wallet/features/wallet/models/wallet_info.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/widgets/screen_capture_guard.dart';

/// Frame shared by the wallet setup, import, backup and address forms: a
/// scrolling body with the actions fixed under it, above the safe area.
class WalletFlowPage extends StatelessWidget {
  const WalletFlowPage({
    super.key,
    this.appBar,
    this.title,
    this.description,
    this.children = const [],
    this.actions = const [],
  });

  final PreferredSizeWidget? appBar;
  final String? title;
  final String? description;
  final List<Widget> children;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Scaffold(
      appBar: appBar,
      body: SafeArea(
        child: ResponsiveContainer(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(AppSpacing.space8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (title != null)
                        Text(
                          title!,
                          style: AppTypography.displayLg.copyWith(
                            color: c.textPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      if (description != null) ...[
                        SizedBox(height: AppSpacing.space4),
                        Text(
                          description!,
                          style: AppTypography.bodySm.copyWith(
                            color: c.textSecondary,
                          ),
                        ),
                      ],
                      if (title != null || description != null)
                        SizedBox(height: AppSpacing.space12),
                      ...children,
                    ],
                  ),
                ),
              ),
              if (actions.isNotEmpty) WalletFlowActions(children: actions),
            ],
          ),
        ),
      ),
    );
  }
}

/// Bottom action area; it grows with the text size instead of clipping.
class WalletFlowActions extends StatelessWidget {
  const WalletFlowActions({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      AppSpacing.space8,
      AppSpacing.space4,
      AppSpacing.space8,
      AppSpacing.space8,
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      spacing: AppSpacing.space4,
      children: children,
    ),
  );
}

/// App bar whose title is the progress of a multi-step flow.
AppBar walletStepAppBar(
  BuildContext context, {
  required int step,
  required int total,
  Widget? leading,
}) {
  final c = AppColorTokens.of(context);
  return AppBar(
    backgroundColor: c.bgBase,
    centerTitle: true,
    leading: leading,
    title: Semantics(
      label: '$step/$total',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSpacing.space2,
        children: [
          for (var i = 1; i <= total; i++)
            Container(
              width: AppSpacing.space16,
              height: AppSpacing.space2,
              decoration: BoxDecoration(
                color: i <= step ? c.brand : c.border,
                borderRadius: AppRadius.brPill,
              ),
            ),
        ],
      ),
    ),
  );
}

/// Large round symbol for intro, success and error screens.
class WalletFlowSymbol extends StatelessWidget {
  const WalletFlowSymbol(this.icon, {super.key, this.color});

  final IconData icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tint = color ?? AppColorTokens.of(context).brand;
    return Center(
      child: Container(
        width: 96,
        height: 96,
        decoration: BoxDecoration(
          color: tint.withValues(alpha: 0.12),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 48, color: tint),
      ),
    );
  }
}

enum WalletNoticeTone { info, warning, danger }

/// Tinted note: the icon carries the tone together with the color.
class WalletNotice extends StatelessWidget {
  const WalletNotice(
    this.text, {
    super.key,
    this.tone = WalletNoticeTone.info,
    this.icon,
  });

  final String text;
  final WalletNoticeTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final tint = switch (tone) {
      WalletNoticeTone.info => c.brand,
      WalletNoticeTone.warning => c.warning,
      WalletNoticeTone.danger => c.danger,
    };
    return Container(
      padding: AppSpacing.cardInset,
      decoration: BoxDecoration(
        color: tint.withValues(alpha: 0.1),
        borderRadius: AppRadius.brLg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.space4,
        children: [
          Icon(
            icon ??
                switch (tone) {
                  WalletNoticeTone.info => Icons.info_outline_rounded,
                  WalletNoticeTone.warning => Icons.warning_amber_rounded,
                  WalletNoticeTone.danger => Icons.error_outline_rounded,
                },
            size: 20,
            color: c.textOnTintOf(tint),
          ),
          Expanded(
            child: Text(
              text,
              style: AppTypography.footnote.copyWith(
                color: tone == WalletNoticeTone.danger
                    ? c.textOnTintOf(tint)
                    : c.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Labelled input. [secret] hides the text behind a show/hide button;
/// [sensitive] keeps visible secrets (seed phrase, private key) out of the
/// keyboard's suggestions and learning.
class WalletFormField extends StatefulWidget {
  const WalletFormField({
    super.key,
    required this.controller,
    this.label,
    this.hint,
    this.error,
    this.focusNode,
    this.secret = false,
    this.sensitive = false,
    this.required = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onEditingComplete,
    this.autofocus = false,
    this.trailing,
  });

  final TextEditingController controller;
  final String? label;
  final String? hint;
  final String? error;
  final FocusNode? focusNode;
  final bool secret;
  final bool sensitive;
  final bool required;
  final int maxLines;
  final int? minLines;
  final int? maxLength;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;
  final bool autofocus;

  /// Shown at the end of the label row, for example a paste button.
  final Widget? trailing;

  @override
  State<WalletFormField> createState() => _WalletFormFieldState();
}

class _WalletFormFieldState extends State<WalletFormField> {
  late bool _obscure = widget.secret;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    final private = widget.secret || widget.sensitive;
    OutlineInputBorder border([Color? color]) => OutlineInputBorder(
      borderRadius: AppRadius.brLg,
      borderSide: color == null ? BorderSide.none : BorderSide(color: color),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.label != null || widget.trailing != null)
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.space8,
                    vertical: AppSpacing.space4,
                  ),
                  child: Text.rich(
                    TextSpan(
                      text: widget.label ?? '',
                      children: [
                        if (widget.required)
                          TextSpan(
                            text: ' *',
                            style: TextStyle(color: c.textOnTintOf(c.danger)),
                          ),
                      ],
                    ),
                    style: AppTypography.bodySm.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
                ),
              ),
              ?widget.trailing,
            ],
          ),
        TextField(
          controller: widget.controller,
          focusNode: widget.focusNode,
          autofocus: widget.autofocus,
          obscureText: _obscure,
          autocorrect: !private,
          enableSuggestions: !private,
          enableIMEPersonalizedLearning: !private,
          minLines: widget.minLines,
          maxLines: widget.maxLines,
          maxLength: widget.maxLength,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          onChanged: widget.onChanged,
          onEditingComplete: widget.onEditingComplete,
          style: AppTypography.body.copyWith(color: c.textPrimary),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintMaxLines: 3,
            hintStyle: AppTypography.body.copyWith(color: c.textTertiary),
            counterText: '',
            errorText: (widget.error?.isEmpty ?? true) ? null : widget.error,
            errorMaxLines: 4,
            errorStyle: AppTypography.footnote.copyWith(
              color: c.textOnTintOf(c.danger),
            ),
            filled: true,
            fillColor: c.bgSurface,
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space8,
              vertical: 14,
            ),
            suffixIcon: widget.secret
                ? IconButton(
                    onPressed: () => setState(() => _obscure = !_obscure),
                    tooltip: _obscure
                        ? S.of(context).g_a11y_show_password
                        : S.of(context).g_a11y_hide_password,
                    icon: Icon(
                      _obscure
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: c.textSecondary,
                    ),
                  )
                : null,
            enabledBorder: border(),
            focusedBorder: border(c.brand),
            errorBorder: border(c.danger),
            focusedErrorBorder: border(c.danger),
          ),
        ),
      ],
    );
  }
}

/// Text button that fits the label row of [WalletFormField].
class WalletFieldAction extends StatelessWidget {
  const WalletFieldAction({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
  });

  final String label;
  final IconData? icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = AppColorTokens.of(context).brandOnTint;
    return AppTapArea(
      onTap: onTap,
      tooltip: icon == null ? null : label,
      borderRadius: AppRadius.brMd,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
        child: icon != null
            ? Icon(icon, size: 22, color: color)
            : Text(
                label,
                style: AppTypography.bodySm.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }
}

/// Reads plain text from the clipboard; null when there is none.
Future<String?> readClipboardText() async {
  final text = (await Clipboard.getData(Clipboard.kTextPlain))?.text;
  return text == 'null' ? null : text;
}

/// Rows on one card, separated by an inset hairline.
class WalletRowGroup extends StatelessWidget {
  const WalletRowGroup({super.key, this.label, required this.children});

  final String? label;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (label != null) WalletGroupLabel(label!),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (final (i, child) in children.indexed) ...[
                if (i > 0)
                  Divider(
                    height: 1,
                    thickness: 0.5,
                    indent: AppSpacing.space8,
                    endIndent: AppSpacing.space8,
                    color: c.border,
                  ),
                child,
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class WalletGroupLabel extends StatelessWidget {
  const WalletGroupLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      AppSpacing.space8,
      0,
      AppSpacing.space8,
      AppSpacing.space4,
    ),
    child: Text(
      text,
      style: AppTypography.footnote.copyWith(
        color: AppColorTokens.of(context).textSecondary,
      ),
    ),
  );
}

/// One settings-style row; at least 52pt tall and as tall as its text needs.
class WalletRow extends StatelessWidget {
  const WalletRow({
    super.key,
    required this.title,
    this.subtitle,
    this.value,
    this.leading,
    this.trailing,
    this.onTap,
    this.danger = false,
  });

  final String title;
  final String? subtitle;
  final String? value;
  final Widget? leading;

  /// Replaces the chevron shown when the row can be tapped.
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.brXl,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 52),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space8,
              vertical: AppSpacing.space6,
            ),
            child: Row(
              spacing: AppSpacing.space6,
              children: [
                ?leading,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style: AppTypography.body.copyWith(
                          color: danger
                              ? c.textOnTintOf(c.danger)
                              : c.textPrimary,
                        ),
                      ),
                      if (subtitle != null && subtitle!.isNotEmpty)
                        Text(
                          subtitle!,
                          style: AppTypography.footnote.copyWith(
                            color: c.textSecondary,
                          ),
                        ),
                    ],
                  ),
                ),
                if (value != null)
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 140),
                    child: Text(
                      value!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.end,
                      style: AppTypography.bodySm.copyWith(
                        color: c.textSecondary,
                      ),
                    ),
                  ),
                if (trailing != null)
                  trailing!
                else if (onTap != null && !danger)
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 20,
                    color: c.textTertiary,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Round neutral-tint icon used as a row's leading symbol.
class WalletRowIcon extends StatelessWidget {
  const WalletRowIcon(this.icon, {super.key});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(color: c.brandSubtle, shape: BoxShape.circle),
      child: Icon(icon, size: 20, color: c.brandOnTint),
    );
  }
}

/// Placeholder shaped like [count] rows of a list with a leading icon.
class WalletRowsSkeleton extends StatelessWidget {
  const WalletRowsSkeleton({super.key, this.count = 5});

  final int count;

  @override
  Widget build(BuildContext context) {
    final color = AppColorTokens.of(context).disabledBg;
    Widget bar(double width) => Container(
      width: width,
      height: 12,
      decoration: BoxDecoration(color: color, borderRadius: AppRadius.brSm),
    );
    return Semantics(
      label: S.of(context).g_key_106,
      child: AppCard(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
        child: Column(
          children: [
            for (var i = 0; i < count; i++)
              Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.space6),
                child: Row(
                  spacing: AppSpacing.space6,
                  children: [
                    CircleAvatar(radius: 20, backgroundColor: color),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: AppSpacing.space4,
                      children: [bar(112), bar(176)],
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// How a wallet holds its key, as an icon and a label.
(IconData, String) walletKind(BuildContext context, WalletInfo wallet) {
  final s = S.of(context);
  if (wallet.watchOnly) {
    return (Icons.visibility_outlined, s.g_key_watch_wallet);
  }
  if (wallet.isMpc) return (Icons.shield_outlined, s.g_ui_mpc_no_phrase);
  if (wallet.hasMnemonic) {
    return (Icons.account_balance_wallet_outlined, s.g_ui_mnemonic_wallet);
  }
  return (Icons.key_rounded, s.g_ui_private_key_wallet);
}

/// Two columns of equal cells; rows grow with the text size.
class _WordGrid extends StatelessWidget {
  const _WordGrid({required this.count, required this.cell, this.columns});

  final int count;

  /// Defaults to three, which keeps a phrase and its warnings on one screen,
  /// or two when the text is large or the screen narrow.
  final int? columns;
  final Widget Function(int index) cell;

  @override
  Widget build(BuildContext context) {
    final roomy =
        MediaQuery.textScalerOf(context).scale(1) <= 1.1 &&
        MediaQuery.sizeOf(context).width >= 360;
    final columns = this.columns ?? (roomy ? 3 : 2);
    return Column(
      spacing: AppSpacing.space4,
      children: [
        for (var row = 0; row < count; row += columns)
          Row(
            spacing: AppSpacing.space4,
            children: [
              for (var i = row; i < row + columns; i++)
                Expanded(child: i < count ? cell(i) : const SizedBox.shrink()),
            ],
          ),
      ],
    );
  }
}

class _WordCell extends StatelessWidget {
  const _WordCell({
    this.number,
    this.word = '',
    this.background,
    this.foreground,
    this.icon,
  });

  final int? number;
  final String word;
  final Color? background;
  final Color? foreground;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return Container(
      constraints: const BoxConstraints(minHeight: 48),
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.space6,
        vertical: AppSpacing.space4,
      ),
      decoration: BoxDecoration(
        color: background ?? c.bgSurface,
        borderRadius: AppRadius.brLg,
      ),
      alignment: AlignmentDirectional.centerStart,
      child: Row(
        spacing: AppSpacing.space4,
        children: [
          if (number != null)
            Text(
              '$number',
              style: AppTypography.footnote.copyWith(
                color: foreground ?? c.textSecondary,
              ),
            ),
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: number == null
                  ? Alignment.center
                  : AlignmentDirectional.centerStart,
              child: Text(
                word,
                style: AppTypography.headline.copyWith(
                  color: foreground ?? c.textPrimary,
                ),
              ),
            ),
          ),
          if (icon != null) Icon(icon, size: 20, color: foreground),
        ],
      ),
    );
  }
}

/// Numbered seed phrase. The order matters as much as the words.
class MnemonicWordGrid extends StatelessWidget {
  const MnemonicWordGrid({super.key, required this.words});

  final List<String> words;

  @override
  Widget build(BuildContext context) => ScreenCaptureGuard(
    child: _WordGrid(
      count: words.length,
      cell: (i) => _WordCell(number: i + 1, word: words[i]),
    ),
  );
}

/// Same footprint as [MnemonicWordGrid] while the phrase is generated.
class MnemonicSkeleton extends StatelessWidget {
  const MnemonicSkeleton({super.key, required this.count});

  final int count;

  @override
  Widget build(BuildContext context) => Semantics(
    label: S.of(context).g_key_106,
    child: ExcludeSemantics(
      child: _WordGrid(
        count: count,
        cell: (_) =>
            _WordCell(background: AppColorTokens.of(context).disabledBg),
      ),
    ),
  );
}

/// Cover shown until the user asks to see the phrase.
class MnemonicCover extends StatelessWidget {
  const MnemonicCover({super.key, required this.onReveal, this.unavailable});

  final VoidCallback? onReveal;

  /// Reason shown when there is no phrase to reveal.
  final String? unavailable;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return AppCard(
      onTap: onReveal,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 200),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              unavailable == null
                  ? Icons.visibility_off_outlined
                  : Icons.key_off_outlined,
              size: 40,
              color: unavailable == null ? c.brand : c.textSecondary,
            ),
            SizedBox(height: AppSpacing.space6),
            Text(
              unavailable ?? S.of(context).g_key_wallet_c44,
              textAlign: TextAlign.center,
              style: AppTypography.headline.copyWith(color: c.textPrimary),
            ),
            if (unavailable == null) ...[
              SizedBox(height: AppSpacing.space2),
              Text(
                S.of(context).g_key_wallet_c45,
                textAlign: TextAlign.center,
                style: AppTypography.bodySm.copyWith(color: c.textSecondary),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Re-entry check: numbered slots above the shuffled words.
class MnemonicConfirm extends StatelessWidget {
  const MnemonicConfirm({
    super.key,
    required this.words,
    required this.picked,
    required this.pool,
    required this.onPick,
    required this.onRemove,
  });

  /// The phrase in its real order.
  final List<String> words;
  final List<MessMnemonicWordsItem> picked;
  final List<MessMnemonicWordsItem> pool;
  final ValueChanged<MessMnemonicWordsItem> onPick;

  /// Called with the slot index of a misplaced word.
  final ValueChanged<int> onRemove;

  @override
  Widget build(BuildContext context) {
    final c = AppColorTokens.of(context);
    return ScreenCaptureGuard(
      child: Column(
        children: [
          _WordGrid(
            count: words.length,
            cell: (i) {
              if (i >= picked.length) {
                return _WordCell(number: i + 1, background: c.disabledBg);
              }
              final word = picked[i].word;
              if (word == words[i]) {
                return _WordCell(
                  number: i + 1,
                  word: word,
                  background: c.brandSubtle,
                  foreground: c.brandOnTint,
                );
              }
              return Semantics(
                button: true,
                label: S.of(context).g_alert_remove,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onRemove(i),
                  child: _WordCell(
                    number: i + 1,
                    word: word,
                    background: c.danger.withValues(alpha: 0.12),
                    foreground: c.textOnTintOf(c.danger),
                    icon: Icons.cancel_rounded,
                  ),
                ),
              );
            },
          ),
          SizedBox(height: AppSpacing.space12),
          _WordGrid(
            count: pool.length,
            columns: 3,
            cell: (i) {
              final item = pool[i];
              return Semantics(
                button: true,
                selected: item.isSelected,
                child: GestureDetector(
                  key: ValueKey(item),
                  onTap: () => onPick(item),
                  child: _WordCell(
                    word: item.word,
                    background: item.isSelected ? c.bgBase : null,
                    foreground: item.isSelected ? c.textTertiary : null,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
