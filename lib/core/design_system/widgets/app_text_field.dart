import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_color_tokens.dart';
import '../app_contrast.dart';
import '../app_radius.dart';
import '../app_spacing.dart';
import '../app_typography.dart';
import 'app_password_toggle.dart';

/// 输入框样式变体。
enum AppTextFieldVariant {
  /// 规范 §2.3 标准表单框：描边 + `bgSurface` 填充，聚焦 `brand`，错误 `danger`。
  standard,

  /// 填色卡片式无边框输入（原 `textFieldStyle2/3`）：外层容器提供背景与可选描边。
  filled,

  /// 完全无边框输入（原页面内金额 / 搜索框）：由外层容器决定外观。
  borderless,

  /// 无边框但保留 `InputDecoration` 布局（填充、内边距、前后图标、约束）：
  /// 由外层卡片提供边框，替代散落的「逐状态清空 5 种 border」样板。
  flat,

  /// 大字密码 / 助记词输入（原 `CommInput`）：内置显隐切换按钮。
  password,
}

/// 输入框内嵌操作（MAX、地址簿、显隐等）。带 [onTap] 时自动套 44pt 命中区。
class AppFieldAction {
  const AppFieldAction({required this.child, this.onTap});

  final Widget? child;
  final VoidCallback? onTap;
}

/// 全 app 唯一通用输入控件；规范见 `docs/DESIGN_SYSTEM.md` §2.3。
///
/// 承接原 `AppTextField`、`textFieldStyle2/3`、`CommInput` 三套重叠实现。
/// 所有业务专用输入组件都应委托本控件，不再自行拼装 `InputDecoration`。
class AppTextField extends StatefulWidget {
  const AppTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.variant = AppTextFieldVariant.standard,
    this.label,
    this.hint,
    this.errorText,
    this.message = '',
    this.errorMessage = '',
    this.obscure = false,
    this.passwordToggle = false,
    this.keyboardType,
    this.textInputAction,
    this.inputFormatters,
    this.maxLength,
    this.maxLines,
    this.enabled = true,
    this.readOnly = false,
    this.autofocus = false,
    this.onChanged,
    this.onSubmitted,
    this.onEditingComplete,
    this.prefix,
    this.suffix,
    this.actions = const [],
    this.leftWidget,
    this.leftOnTap,
    this.style,
    this.hintStyle,
    this.fontSize,
    this.contentPadding,
    this.borderRadius,
    this.bgColor,
    this.boxShadow,
    this.borderColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    this.borderWidth = 0,
    this.height,
    this.padding,
    this.messageMargin,
    this.minHeight = 44,
    this.textAlign,
    this.textAlignVertical,
    this.autocorrect,
    this.enableSuggestions,
    this.autofillHints,
    this.minLines,
    this.expands = false,
    this.onTap,
    this.validator,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.cursorColor,
    this.textCapitalization = TextCapitalization.none,
    this.filled,
    this.isDense,
    this.isCollapsed,
    this.counterText,
    this.labelStyle,
    this.suffixText,
    this.suffixStyle,
    this.prefixText,
    this.prefixStyle,
    this.helperText,
    this.helperStyle,
    this.helperMaxLines,
    this.errorStyle,
    this.constraints,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final AppTextFieldVariant variant;
  final String? label;
  final String? hint;
  final String? errorText;
  final String message;
  final String errorMessage;
  final bool obscure;
  final bool passwordToggle;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;
  final int? maxLines;
  final bool enabled;
  final bool readOnly;
  final bool autofocus;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onEditingComplete;
  final Widget? prefix;
  final Widget? suffix;
  final List<AppFieldAction> actions;
  final Widget? leftWidget;
  final VoidCallback? leftOnTap;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final double? fontSize;
  final EdgeInsetsGeometry? contentPadding;
  final BorderRadius? borderRadius;
  final Color? bgColor;
  final BoxShadow? boxShadow;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? errorBorderColor;
  final double borderWidth;
  final double? height;
  final EdgeInsets? padding;
  final EdgeInsetsGeometry? messageMargin;
  final double minHeight;
  final TextAlign? textAlign;
  final TextAlignVertical? textAlignVertical;
  final bool? autocorrect;
  final bool? enableSuggestions;
  final Iterable<String>? autofillHints;
  final int? minLines;
  final bool expands;
  final GestureTapCallback? onTap;
  final String? Function(String?)? validator;
  final AutovalidateMode autovalidateMode;
  final Color? cursorColor;
  final TextCapitalization textCapitalization;
  final bool? filled;
  final bool? isDense;
  final bool? isCollapsed;
  final String? counterText;
  final TextStyle? labelStyle;
  final String? suffixText;
  final TextStyle? suffixStyle;
  final String? prefixText;
  final TextStyle? prefixStyle;
  final String? helperText;
  final TextStyle? helperStyle;
  final int? helperMaxLines;
  final TextStyle? errorStyle;
  final BoxConstraints? constraints;

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  FocusNode? _internalFocus;
  bool _focused = false;
  late bool _obscure;

  bool get _isStandard => widget.variant == AppTextFieldVariant.standard;
  bool get _isPassword => widget.variant == AppTextFieldVariant.password;

  FocusNode? get _effectiveFocus =>
      _isStandard ? widget.focusNode : (widget.focusNode ?? _internalFocus);

  @override
  void initState() {
    super.initState();
    _obscure = widget.obscure;
    if (!_isStandard && widget.focusNode == null) {
      _internalFocus = FocusNode();
    }
    _effectiveFocus?.addListener(_handleFocusChange);
    _focused = _effectiveFocus?.hasFocus ?? false;
  }

  @override
  void didUpdateWidget(AppTextField oldWidget) {
    super.didUpdateWidget(oldWidget);
    final wasStandard = oldWidget.variant == AppTextFieldVariant.standard;
    if (oldWidget.focusNode != widget.focusNode || wasStandard != _isStandard) {
      _effectiveFocus?.removeListener(_handleFocusChange);
      _internalFocus?.dispose();
      _internalFocus = null;
      if (!_isStandard && widget.focusNode == null) {
        _internalFocus = FocusNode();
      }
      _effectiveFocus?.addListener(_handleFocusChange);
      _focused = _effectiveFocus?.hasFocus ?? false;
    }
    if (oldWidget.obscure != widget.obscure) {
      _obscure = widget.obscure;
    }
  }

  @override
  void dispose() {
    _effectiveFocus?.removeListener(_handleFocusChange);
    _internalFocus?.dispose();
    super.dispose();
  }

  void _handleFocusChange() {
    final focused = _effectiveFocus?.hasFocus ?? false;
    if (focused != _focused) setState(() => _focused = focused);
  }

  @override
  Widget build(BuildContext context) {
    if (_isStandard) return _buildStandard(context);
    if (widget.variant == AppTextFieldVariant.flat) return _buildFlat(context);
    return _buildDecorated(context);
  }

  /// 规范 §2.3 标准描边输入框（保持原 `AppTextField` 外观与行为）。
  Widget _buildStandard(BuildContext context) {
    final c = AppColorTokens.of(context);
    OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: widget.borderRadius ?? AppRadius.brMd,
      borderSide: BorderSide(color: color),
    );

    final Widget? prefixIcon =
        widget.prefix ??
        (widget.leftWidget == null
            ? null
            : _FieldAction(
                action: AppFieldAction(
                  child: widget.leftWidget!,
                  onTap: widget.leftOnTap,
                ),
              ));

    final Widget? suffixIcon = widget.actions.isEmpty
        ? widget.suffix
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.suffix != null) widget.suffix!,
              for (final action in widget.actions) _FieldAction(action: action),
            ],
          );

    return _buildField(
      InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        errorText:
            widget.errorText ??
            (widget.errorMessage.isEmpty ? null : widget.errorMessage),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        prefixText: widget.prefixText,
        prefixStyle: widget.prefixStyle,
        suffixText: widget.suffixText,
        suffixStyle: widget.suffixStyle,
        counterText: widget.counterText,
        helperText: widget.helperText,
        helperStyle: widget.helperStyle,
        helperMaxLines: widget.helperMaxLines,
        errorStyle: widget.errorStyle,
        isDense: widget.isDense ?? false,
        hintStyle:
            widget.hintStyle ??
            AppTypography.body.copyWith(color: c.textTertiary),
        labelStyle:
            widget.labelStyle ??
            AppTypography.body.copyWith(color: c.textSecondary),
        contentPadding:
            widget.contentPadding ??
            const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        constraints:
            widget.constraints ?? BoxConstraints(minHeight: widget.minHeight),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 44,
          minHeight: 44,
        ),
        suffixIconConstraints: const BoxConstraints(
          minWidth: 44,
          minHeight: 44,
        ),
        filled: widget.filled ?? true,
        fillColor: widget.bgColor ?? c.bgSurface,
        border: border(widget.borderColor ?? c.border),
        enabledBorder: border(widget.borderColor ?? c.border),
        focusedBorder: border(widget.focusedBorderColor ?? c.brand),
        errorBorder: border(widget.errorBorderColor ?? c.danger),
        focusedErrorBorder: border(widget.errorBorderColor ?? c.danger),
      ),
      defaultStyle: AppTypography.body.copyWith(
        color: c.textPrimary,
        fontSize: widget.fontSize,
      ),
      alignVertical: widget.textAlignVertical,
    );
  }

  /// 无边框但保留 `InputDecoration` 排版能力（填充、padding、前后图标等）。
  Widget _buildFlat(BuildContext context) {
    final c = AppColorTokens.of(context);
    // 无描边但保留圆角，让 InputDecorator 按圆角裁剪填充底色。
    final InputBorder flatBorder = widget.borderRadius == null
        ? InputBorder.none
        : OutlineInputBorder(
            borderRadius: widget.borderRadius!,
            borderSide: BorderSide.none,
          );
    return _buildField(
      InputDecoration(
        hintText: widget.hint,
        labelText: widget.label,
        errorText:
            widget.errorText ??
            (widget.errorMessage.isEmpty ? null : widget.errorMessage),
        prefixIcon: widget.prefix,
        suffixIcon: widget.suffix,
        prefixText: widget.prefixText,
        prefixStyle: widget.prefixStyle,
        suffixText: widget.suffixText,
        suffixStyle: widget.suffixStyle,
        counterText: widget.counterText,
        helperText: widget.helperText,
        helperStyle: widget.helperStyle,
        helperMaxLines: widget.helperMaxLines,
        errorStyle: widget.errorStyle,
        isDense: widget.isDense,
        isCollapsed: widget.isCollapsed,
        hintStyle: widget.hintStyle,
        labelStyle: widget.labelStyle,
        contentPadding: widget.contentPadding,
        constraints: widget.constraints,
        filled: widget.filled,
        fillColor: widget.bgColor,
        border: flatBorder,
        enabledBorder: flatBorder,
        focusedBorder: flatBorder,
        disabledBorder: flatBorder,
        errorBorder: flatBorder,
        focusedErrorBorder: flatBorder,
      ),
      defaultStyle: AppTypography.body.copyWith(
        color: c.textPrimary,
        fontSize: widget.fontSize,
      ),
      alignVertical: widget.textAlignVertical,
    );
  }

  /// 构建底层 `TextField`；仅当传入 [validator] 时使用 `TextFormField`。
  Widget _buildField(
    InputDecoration decoration, {
    required TextStyle defaultStyle,
    TextAlignVertical? alignVertical,
    TextInputAction? defaultInputAction,
    int? defaultMaxLines,
  }) {
    final inputAction = widget.textInputAction ?? defaultInputAction;
    final maxLines =
        widget.maxLines ?? defaultMaxLines ?? (_obscure ? 1 : null);
    if (widget.validator != null) {
      return TextFormField(
        controller: widget.controller,
        focusNode: _effectiveFocus,
        obscureText: _obscure,
        autocorrect: widget.autocorrect ?? true,
        enableSuggestions: widget.enableSuggestions ?? true,
        autofillHints: widget.autofillHints,
        keyboardType: widget.keyboardType,
        textInputAction: inputAction,
        textCapitalization: widget.textCapitalization,
        inputFormatters: widget.inputFormatters,
        maxLength: widget.maxLength,
        maxLines: maxLines,
        minLines: widget.minLines,
        expands: widget.expands,
        enabled: widget.enabled,
        readOnly: widget.readOnly,
        autofocus: widget.autofocus,
        textAlign: widget.textAlign ?? TextAlign.start,
        textAlignVertical: alignVertical ?? widget.textAlignVertical,
        cursorColor: widget.cursorColor,
        style: widget.style ?? defaultStyle,
        onChanged: widget.onChanged,
        onFieldSubmitted: widget.onSubmitted,
        onEditingComplete: widget.onEditingComplete,
        onTap: widget.onTap,
        validator: widget.validator,
        autovalidateMode: widget.autovalidateMode,
        decoration: decoration,
      );
    }
    return TextField(
      controller: widget.controller,
      focusNode: _effectiveFocus,
      obscureText: _obscure,
      autocorrect: widget.autocorrect ?? true,
      enableSuggestions: widget.enableSuggestions ?? true,
      autofillHints: widget.autofillHints,
      keyboardType: widget.keyboardType,
      textInputAction: inputAction,
      textCapitalization: widget.textCapitalization,
      inputFormatters: widget.inputFormatters,
      maxLength: widget.maxLength,
      maxLines: maxLines,
      minLines: widget.minLines,
      expands: widget.expands,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      autofocus: widget.autofocus,
      textAlign: widget.textAlign ?? TextAlign.start,
      textAlignVertical: alignVertical ?? widget.textAlignVertical,
      cursorColor: widget.cursorColor,
      style: widget.style ?? defaultStyle,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      onEditingComplete: widget.onEditingComplete,
      onTap: widget.onTap,
      decoration: decoration,
    );
  }

  /// 卡片填色 / 无边框 / 密码输入框（承接 `textFieldStyle2/3`、`CommInput`）。
  Widget _buildDecorated(BuildContext context) {
    final colors = AppColorTokens.of(context);
    final hasError = widget.errorMessage.isNotEmpty;
    final textColor = hasError ? colors.danger : colors.textItem;
    final defaultBorder = widget.borderColor ?? colors.fieldBorder;
    final focusedBorder = widget.borderColor ?? colors.brand;
    final borderColor = hasError
        ? colors.danger
        : (_focused ? focusedBorder : defaultBorder);

    final field = _buildField(
      InputDecoration(
        contentPadding:
            widget.contentPadding ??
            (widget.variant == AppTextFieldVariant.filled
                ? EdgeInsets.symmetric(
                    vertical: (widget.maxLines ?? 1) == 1
                        ? AppSpacing.space4
                        : AppSpacing.space2,
                  )
                : EdgeInsets.symmetric(horizontal: AppSpacing.space6)),
        isCollapsed: widget.variant == AppTextFieldVariant.filled,
        hintText: widget.hint ?? '',
        hintStyle:
            widget.hintStyle ??
            (widget.variant == AppTextFieldVariant.filled
                ? null
                : AppTypography.body.copyWith(color: colors.hint)),
        // isCollapsed + InputBorder.none 让 InputDecorator 默认顶对齐；
        // 单行框显式垂直居中，才能与左侧图标及容器居中对齐。
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        focusedErrorBorder: InputBorder.none,
        suffix: widget.suffix,
      ),
      defaultStyle: _isPassword
          ? AppTypography.headline.copyWith(color: colors.textPrimary)
          : AppTypography.body.copyWith(
              color: textColor,
              fontSize: widget.fontSize,
            ),
      defaultInputAction: _isPassword ? null : TextInputAction.next,
      defaultMaxLines: 1,
      alignVertical:
          widget.textAlignVertical ??
          (widget.variant == AppTextFieldVariant.filled
              ? ((widget.maxLines ?? 1) == 1
                    ? TextAlignVertical.center
                    : TextAlignVertical.top)
              : null),
    );

    final actions = <AppFieldAction>[...widget.actions];
    if (_isPassword && widget.passwordToggle) {
      actions.add(
        AppFieldAction(
          child: AppPasswordToggle(
            obscure: _obscure,
            onTap: () => setState(() => _obscure = !_obscure),
          ),
        ),
      );
    }

    // password / borderless 沿用原 CommInput 的无容器 Row 布局，由外层决定尺寸与背景。
    if (_isPassword || widget.variant == AppTextFieldVariant.borderless) {
      return Row(
        children: [
          if (widget.leftWidget != null)
            _FieldAction(
              action: AppFieldAction(
                child: widget.leftWidget!,
                onTap: widget.leftOnTap,
              ),
            ),
          if (widget.prefix != null)
            _FieldAction(action: AppFieldAction(child: widget.prefix!)),
          Expanded(child: field),
          for (final action in actions) _FieldAction(action: action),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding:
              widget.padding ??
              EdgeInsets.symmetric(horizontal: AppSpacing.space8),
          decoration: BoxDecoration(
            borderRadius: widget.borderRadius ?? AppRadius.brMd,
            color:
                widget.bgColor ??
                (widget.variant == AppTextFieldVariant.filled
                    ? colors.bgField
                    : null),
            boxShadow: [
              if (widget.variant == AppTextFieldVariant.filled)
                widget.boxShadow ??
                    BoxShadow(
                      color: AppColorTokens.shadow.withAlpha(
                        (0.05 * 255).round(),
                      ),
                      offset: const Offset(0, 1),
                      blurRadius: 2.0,
                      spreadRadius: 0,
                    ),
            ],
            border: widget.borderWidth == 0
                ? null
                : Border.all(width: widget.borderWidth, color: borderColor),
          ),
          constraints: BoxConstraints(
            minHeight: (widget.height ?? widget.minHeight).clamp(
              44.0,
              double.infinity,
            ),
          ),
          alignment: Alignment.center,
          child: Row(
            children: [
              if (widget.leftWidget != null)
                _FieldAction(
                  action: AppFieldAction(
                    child: widget.leftWidget!,
                    onTap: widget.leftOnTap,
                  ),
                ),
              if (widget.prefix != null)
                _FieldAction(action: AppFieldAction(child: widget.prefix!)),
              Expanded(child: field),
              for (final action in actions) _FieldAction(action: action),
            ],
          ),
        ),
        ?_buildMessage(context),
      ],
    );
  }

  /// 危险红在页面/卡片底色上保证 ≥ 4.5:1，用于字段下方错误文案。
  static Color _dangerText(BuildContext context) {
    final colors = AppColorTokens.of(context);
    return AppContrast.ensure(colors.danger, [
      colors.bgBase,
      colors.bgSurface,
    ], darken: Theme.of(context).brightness != Brightness.dark);
  }

  Widget? _buildMessage(BuildContext context) {
    final colors = AppColorTokens.of(context);
    if (widget.errorMessage.isNotEmpty) {
      return Container(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
        margin: widget.messageMargin,
        width: double.infinity,
        child: Row(
          children: [
            Image.asset(
              'assets/img/details.png',
              width: AppSpacing.space8,
              height: AppSpacing.space8,
              color: colors.danger,
            ),
            const SizedBox(width: 5),
            Expanded(
              child: Text(
                widget.errorMessage,
                style: AppTypography.body.copyWith(color: _dangerText(context)),
              ),
            ),
          ],
        ),
      );
    }
    if (widget.message.isNotEmpty) {
      return Container(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.space2),
        margin: widget.messageMargin,
        width: double.infinity,
        child: Text(
          widget.message,
          style: AppTypography.body.copyWith(color: colors.brandOnTint),
        ),
      );
    }
    return null;
  }
}

/// 可点操作槽：透明 `Material` 承接 ripple，命中区 ≥ 44pt。
class _FieldAction extends StatelessWidget {
  const _FieldAction({required this.action});

  final AppFieldAction action;

  @override
  Widget build(BuildContext context) {
    if (action.child == null) return const SizedBox.shrink();
    if (action.onTap == null) return action.child!;
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: action.onTap,
        borderRadius: AppRadius.brPill,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
          child: Center(widthFactor: 1, heightFactor: 1, child: action.child),
        ),
      ),
    );
  }
}
