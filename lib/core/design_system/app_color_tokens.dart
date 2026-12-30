import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import '../../presentation/themes/theme_adapter.dart';
import 'app_contrast.dart';

/// 语义颜色令牌。见 `docs/DESIGN_SYSTEM.md` §1.1 / §1.2。
///
/// 分两组：
/// - **随主题色（实例 getter，需 context）**：普通页面 / 模态使用，亮暗自动切换。
///   封装现有 [AppThemeKeys] 主题表为语义层，保证迁移**零视觉断层**。
/// - **固定叠层色（static const）**：直播 / 图片上的叠层语境——背景永远深色，
///   前景必须固定为亮色，**不能**随 app 主题变（否则亮色主题下叠层文字会变黑、
///   在视频上不可见）。直播间 top bar / 弹幕 / 侧栏 / 预测卡等一律用这组。
///
/// 用法：
/// ```dart
/// // 普通页 / 模态（随主题）
/// final c = AppColorTokens.of(context);
/// Container(color: c.bgSurface, child: Text('x', style: TextStyle(color: c.textPrimary)));
///
/// // 直播叠层（固定深色语境）
/// Container(color: AppColorTokens.overlay,
///   child: Text('x', style: TextStyle(color: AppColorTokens.onOverlayPrimary)));
/// ```
class AppColorTokens {
  const AppColorTokens(this._context, this._isDark);

  factory AppColorTokens.of(BuildContext context) =>
      AppColorTokens(context, Theme.of(context).brightness == Brightness.dark);

  /// 通用 key 解析入口（旧主题表 → 令牌层的过渡桥）。
  ///
  /// 供尚未语义化的调用点统一走令牌层；底层委托 [AppThemeUtils.getColorByKey]，
  /// 完整保留其 mainBlueColor→自定义强调色、Apple 动态色与明暗切换逻辑，零视觉断层。
  /// 新代码应优先使用下方语义 getter（textPrimary / danger / bgSurface …）。
  static Color resolve(BuildContext? context, String key) =>
      AppThemeUtils.getColorByKey(context, key);

  final BuildContext _context;
  final bool _isDark;

  Color _key(AppThemeKeys k) => AppThemeUtils.getColorByKey(_context, k.name);
  Color _tone(Color light, Color dark) => _isDark ? dark : light;

  bool get _apple {
    final theme = Theme.of(_context);
    final accent = theme.cupertinoOverrideTheme?.primaryColor;
    return accent == CupertinoColors.systemBlue ||
        (accent == null &&
            theme.colorScheme.primary == ThemeAdapter.defaultAccent);
  }

  Color _system(Color color) => CupertinoDynamicColor.resolve(color, _context);

  // ════════ 随主题色（普通页 / 模态）════════

  // ── 品牌 ──
  // mainBlueColor 经 colorScheme.primary 解析，自动反映用户自定义 accent。
  Color get brand => _key(AppThemeKeys.mainBlueColor);
  Color get brandSubtle => brand.withValues(alpha: 0.12);

  /// Brand shade for fills that carry white text (filled buttons, the asset
  /// card): same hue, darkened only until white reaches 4.5:1. System blue
  /// gives about 4.0:1 (light) / 3.65:1 (dark) with white; this gives 4.5:1+.
  /// Keep [brand] itself for icons, outlines and other accents.
  Color get brandFill => AppContrast.fillForWhiteText(brand);

  /// Foreground on [brandFill].
  Color get onBrandFill => const Color(0xFFFFFFFF);

  /// Brand-colored text or icon on a brand tint (up to 15% alpha, such as
  /// [brandSubtle]) over any page or card background: >= 4.5:1, where the
  /// plain brand measures about 3.0-3.5:1.
  Color get brandOnTint => brandOnTintAt(AppContrast.maxTintAlpha);

  /// [brandOnTint] for a stronger brand tint of [alpha].
  Color brandOnTintAt(double alpha) => AppContrast.textOnTint(
    brand,
    [bgBase, bgSurface, bgElevated],
    dark: _isDark,
    alpha: alpha,
  );

  /// [color] as a label on its own tint of up to [alpha] (0 = plain page
  /// or card background): lightness shifted until it reaches 4.5:1. Use for
  /// semantic text such as success / warning / danger labels and badges;
  /// system green / orange / red text measure about 2.2 / 2.2 / 3.6:1.
  Color textOnTintOf(Color color, {double alpha = AppContrast.maxTintAlpha}) =>
      AppContrast.textOnTint(
        color,
        [bgBase, bgSurface, bgElevated],
        dark: _isDark,
        alpha: alpha,
      );

  // ── 语义（复用现有表，缺失者补常量）──
  Color get success => _key(AppThemeKeys.rightTextColor); // #44A677
  Color get danger => _key(AppThemeKeys.errorTextColor); // #F03450
  Color get warning => _key(AppThemeKeys.textColorOrange); // #FF6F16
  Color get info => _apple
      ? _system(CupertinoColors.systemBlue)
      : _tone(const Color(0xFF2E90FA), const Color(0xFF4FACFE));

  /// Fill shade of [danger] for solid buttons carrying white text: same
  /// hue, darkened until white reaches 4.5:1 (system red + white is about
  /// 3.55:1 light / 3.4:1 dark).
  Color get dangerFill => AppContrast.fillForWhiteText(danger);

  /// Foreground on a [warning] fill. Orange cannot carry white text (about
  /// 2.2:1) without turning brown, so solid warning buttons keep the orange
  /// and use a dark label (about 8:1).
  Color get onWarningFill => const Color(0xFF1C1C1E);

  /// 危险态背景填充（errorBgColor）——错误提示卡 / 横幅底。
  Color get dangerBg =>
      _apple ? danger.withValues(alpha: 0.12) : _key(AppThemeKeys.errorBgColor);

  // ── 中性分层 ──
  Color get bgBase => _key(AppThemeKeys.backGroundColor);
  Color get bgSurface => _key(AppThemeKeys.itemBgColor);

  /// 表单字段填充色（itemBgColor2）。
  Color get bgField => _key(AppThemeKeys.itemBgColor2);

  /// 表单字段描边色（itemBorderColor）。
  Color get fieldBorder => _key(AppThemeKeys.itemBorderColor);

  /// 输入框提示文字色（hintTextColor）。
  Color get hint => _key(AppThemeKeys.hintTextColor);
  Color get bgElevated => _apple
      ? _system(CupertinoColors.secondarySystemGroupedBackground)
      : _tone(const Color(0xFFFFFFFF), const Color(0xFF222222));
  Color get border => _key(AppThemeKeys.dividerColor);
  Color get textPrimary => _key(AppThemeKeys.mainTextColor);
  Color get textSecondary =>
      _key(AppThemeKeys.mainTextColor6); // light #5C616D / dark #BEBEBE
  Color get textTertiary => _key(AppThemeKeys.mainTextColor4); // #8A8A8E

  /// 列表项标题文字（itemTextColor）。
  Color get textItem => _key(AppThemeKeys.itemTextColor);

  /// 列表项副标题 / 说明文字（itemSubtitleTextColor）——全 app 高频（341 处）。
  Color get textSubtitle => _key(AppThemeKeys.itemSubtitleTextColor);

  // ── 禁用态 ──
  /// 禁用控件底色（iconTextDisableColor：light #EDEFF2 / dark #373739）。
  Color get disabledBg => _key(AppThemeKeys.iconTextDisableColor);

  /// 禁用控件前景文字（textColorGrey）。
  Color get disabledText => _key(AppThemeKeys.textColorGrey);

  // ── 聊天专用（勿外溢到钱包 / 直播）──
  Color get chatBubbleSelf =>
      _apple ? brand : _tone(const Color(0xFF95EC69), const Color(0xFF3EB575));

  // ════════ 固定叠层色（直播 / 图片语境，不随主题）════════

  /// 半透明黑叠层（rgba(0,0,0,.55)）——直播间面板 / 标签底。
  static const Color overlay = Color(0x8C000000);

  /// 更深叠层（0.7）——需更高对比时。
  static const Color overlayStrong = Color(0xB3000000);

  /// 叠层前景主文字（固定白）。
  static const Color onOverlayPrimary = Color(0xFFFFFFFF);

  /// 叠层前景次文字（white70）。
  static const Color onOverlaySecondary = Color(0xB3FFFFFF);

  /// 叠层前景弱文字 / 占位（≈white55）。
  static const Color onOverlayTertiary = Color(0x8CFFFFFF);

  /// 叠层细描边（white12）。
  static const Color onOverlayBorder = Color(0x1FFFFFFF);

  // 叠层语境下的语义色（取规范 dark 列定值，保证深背景上对比足够）。
  static const Color brandOnOverlay = Color(0xFF7E8CFF);
  static const Color successOnOverlay = Color(0xFF2ED391);
  static const Color dangerOnOverlay = Color(0xFFFF5C6C);
  static const Color warningOnOverlay = Color(0xFFFFA53D);

  /// 「我的内容」强调金（持仓、自己的弹幕名）——功能性区分，非装饰。
  static const Color highlight = Color(0xFFFFD24D);

  // ════════ 阴影色（固定，不随主题）════════

  /// 卡片投影色（§1.6 elevCard：亮色 y2/blur8/black8%）。
  /// 用于 `BoxShadow(color: AppColorTokens.shadow)`，再由调用方设置 alpha。
  static const Color shadow = Color(0xFF101828);

  // ════════ 主题模式选项的预览色（固定，不随当前主题变化）════════

  /// 「深色」模式选项缩略图：深底 + 亮字。
  static const Color themeOptionDarkBg = Color(0xFF1E1E1E);
  static const Color themeOptionDarkFg = Color(0xFFFFFFFF);

  /// 「浅色」模式选项缩略图：浅底 + 深字。
  static const Color themeOptionLightBg = Color(0xFFFFFFFF);
  static const Color themeOptionLightFg = Color(0xFF121212);

  /// 「跟随系统」模式选项缩略图：中灰底 + 深灰字。
  static const Color themeOptionSystemBg = Color(0xFFBEBEBE);
  static const Color themeOptionSystemFg = Color(0xFF373739);
}
