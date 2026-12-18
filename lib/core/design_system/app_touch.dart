import 'dart:math' as math;

/// Tap-target sizes expressed directly in logical points.
///
/// Sizing no longer depends on screen width: [scaled] converts the legacy
/// 750-grid design pixels with a fixed 0.5 factor (the old 375pt baseline)
/// and clamps to [minTarget] so hit areas never drop below the 44pt minimum
/// (HIG accessibility / layout).
abstract final class AppTouch {
  /// Minimum hit area in logical points.
  static const double minTarget = 44;

  /// The standard 88-design-px hit area (44pt), never below [minTarget].
  static double get target => scaled(88);

  /// [designPx] on the legacy 750 grid, converted to logical points and never
  /// below [minTarget].
  static double scaled(double designPx) =>
      math.max((designPx) * 0.5, minTarget);
}
