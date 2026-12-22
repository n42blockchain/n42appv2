import 'dart:math';

import 'package:flutter/material.dart';

import 'package:n42_wallet/features/widgets/candlestick_chart.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';

import 'market_coin_info_helpers.dart';

// ─── chart section ─────────────────────────────────────────────────────────

Widget buildChartSection(
  BuildContext context, {
  required bool chartLoading,
  required String? chartError,
  required CoinChartType chartType,
  required List<OhlcPoint> ohlcvData,
  required List<double> volumeData,
  required Map<String, dynamic> coin,
  required ValueChanged<CoinChartType> onChartTypeChanged,
  required Future<void> Function() onRetry,
}) {
  final chartH = 180.0;
  final colors = AppColorTokens.of(context);

  return Padding(
    padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
    child: AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.space4,
              vertical: AppSpacing.space2,
            ),
            child: Row(
              children: [
                Text(
                  S.of(context).g_key_dex_price_chart,
                  style: AppTypography.bodySm.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                _chartTypeToggle(
                  type: chartType,
                  onChanged: onChartTypeChanged,
                ),
              ],
            ),
          ),
          SizedBox(
            height: chartH,
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(
                bottom: Radius.elliptical(
                  AppRadius.brXl.topLeft.x,
                  AppRadius.brXl.topLeft.y,
                ),
              ),
              child: _resolveChartChild(
                context,
                chartLoading: chartLoading,
                chartError: chartError,
                chartType: chartType,
                ohlcvData: ohlcvData,
                volumeData: volumeData,
                coin: coin,
                height: chartH,
                onRetry: onRetry,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _resolveChartChild(
  BuildContext context, {
  required bool chartLoading,
  required String? chartError,
  required CoinChartType chartType,
  required List<OhlcPoint> ohlcvData,
  required List<double> volumeData,
  required Map<String, dynamic> coin,
  required double height,
  required Future<void> Function() onRetry,
}) {
  if (chartError != null) {
    return _chartError(error: chartError, onRetry: onRetry);
  }
  if (chartLoading) return _chartSkeleton(height: height);

  final data = ohlcvData.isNotEmpty ? ohlcvData : _fallbackOhlc(coin);
  if (data.isEmpty) return _noChartData(context);

  return CoinPriceChart(
    chartType: chartType,
    ohlcData: data,
    volumeData: ohlcvData.isNotEmpty ? volumeData : const [],
    height: height,
  );
}

Widget _chartTypeToggle({
  required CoinChartType type,
  required ValueChanged<CoinChartType> onChanged,
}) {
  return Builder(
    builder: (context) {
      final colors = AppColorTokens.of(context);
      Widget item(String label, CoinChartType value) {
        final selected = type == value;
        return InkWell(
          onTap: () => onChanged(value),
          borderRadius: AppRadius.brPill,
          child: Container(
            constraints: BoxConstraints(minHeight: AppTouch.target),
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? colors.brandFill : Colors.transparent,
              borderRadius: AppRadius.brPill,
            ),
            child: Text(
              label,
              style: AppTypography.captionSm.copyWith(
                color: selected ? colors.onBrandFill : colors.textSecondary,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        );
      }

      return Container(
        decoration: BoxDecoration(
          color: colors.disabledBg,
          borderRadius: AppRadius.brPill,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            item('Candle', CoinChartType.candle),
            item('Line', CoinChartType.line),
          ],
        ),
      );
    },
  );
}

Widget _chartSkeleton({required double height}) {
  return Builder(
    builder: (context) {
      final color = AppColorTokens.of(context).border.withAlpha(40);
      return Column(
        children: List.generate(
          5,
          (i) => Padding(
            padding: EdgeInsets.only(
              top: AppSpacing.space4,
              left: AppSpacing.space8,
              right: AppSpacing.space8,
            ),
            child: Container(
              height: (height - AppSpacing.space12) / 5 - AppSpacing.space4,
              decoration: BoxDecoration(
                color: color,
                borderRadius: AppRadius.brSm,
              ),
            ),
          ),
        ),
      );
    },
  );
}

Widget _chartError({
  required String error,
  required Future<void> Function() onRetry,
}) {
  return Builder(
    builder: (context) {
      final colors = AppColorTokens.of(context);
      final s = S.of(context);
      // Compact layout: the chart body is only ~152pt tall under the header,
      // so AppEmptyState's 48pt icon + 44pt action would overflow.
      return Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.show_chart_rounded,
                size: 16.0,
                color: colors.textSecondary,
              ),
              SizedBox(height: AppSpacing.space4),
              Text(
                s.g_key_5,
                style: AppTypography.bodySm.copyWith(color: colors.textPrimary),
              ),
              SizedBox(height: AppSpacing.space2),
              Text(
                error,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: AppTypography.captionSm.copyWith(
                  color: colors.textSecondary,
                ),
              ),
              AppButton(
                label: s.g_key_retry,
                onPressed: () => onRetry(),
                variant: AppButtonVariant.text,
                expand: false,
              ),
            ],
          ),
        ),
      );
    },
  );
}

// ─── interactive chart ─────────────────────────────────────────────────────

class CoinPriceChart extends StatefulWidget {
  final CoinChartType chartType;
  final List<OhlcPoint> ohlcData;
  final List<double> volumeData;
  final double height;

  const CoinPriceChart({
    super.key,
    required this.chartType,
    required this.ohlcData,
    required this.volumeData,
    required this.height,
  });

  @override
  State<CoinPriceChart> createState() => _CoinPriceChartState();
}

class _CoinPriceChartState extends State<CoinPriceChart> {
  int? _hoverIndex;

  void _updateHover(double dx, double width) {
    if (width <= 0 || widget.ohlcData.isEmpty) return;
    final index = (dx / width * widget.ohlcData.length).floor().clamp(
      0,
      widget.ohlcData.length - 1,
    );
    if (index == _hoverIndex) return;
    setState(() => _hoverIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColorTokens.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (d) => _updateHover(d.localPosition.dx, width),
          onHorizontalDragUpdate: (d) =>
              _updateHover(d.localPosition.dx, width),
          onHorizontalDragEnd: (_) => setState(() => _hoverIndex = null),
          child: Stack(
            children: [
              widget.chartType == CoinChartType.candle
                  ? CandlestickChart(
                      ohlcData: widget.ohlcData,
                      volumeData: widget.volumeData,
                      height: widget.height,
                      volumeHeightRatio: widget.volumeData.isEmpty ? 0 : 0.22,
                      upColor: colors.success,
                      downColor: colors.danger,
                      gridColor: colors.border.withAlpha(50),
                      labelColor: colors.textSecondary,
                      // Opaque chip so candles never bleed through the price axis.
                      labelBackgroundColor: colors.bgSurface,
                      labelFontSize: 10,
                    )
                  : _LineChart(data: widget.ohlcData, height: widget.height),
              if (_hoverIndex != null && width > 0)
                _buildCrosshair(width, colors),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCrosshair(double width, AppColorTokens colors) {
    final index = _hoverIndex!.clamp(0, widget.ohlcData.length - 1);
    final point = widget.ohlcData[index];
    final slotWidth = width / widget.ohlcData.length;
    final x = (index + 0.5) * slotWidth;
    final volumeRatio = widget.volumeData.isEmpty ? 0.0 : 0.22;
    final chartHeight = widget.height * (1 - volumeRatio);

    var lowest = point.low;
    var highest = point.high;
    for (final p in widget.ohlcData) {
      lowest = min(lowest, p.low);
      highest = max(highest, p.high);
    }
    final pad = (highest - lowest) * 0.05;
    final floor = lowest - pad;
    final ceil = highest + pad;
    final span = ceil - floor;
    final y = span == 0
        ? chartHeight / 2
        : chartHeight - ((point.close - floor) / span) * chartHeight;

    const tooltipWidth = 150.0;
    final left = (x + 10 + tooltipWidth > width)
        ? x - tooltipWidth - 10
        : x + 10;
    final volume = index < widget.volumeData.length
        ? widget.volumeData[index]
        : null;

    return IgnorePointer(
      child: Stack(
        children: [
          CustomPaint(
            size: Size(width, widget.height),
            painter: _CrosshairPainter(
              x: x,
              y: y,
              chartHeight: chartHeight,
              color: colors.textSecondary.withAlpha(140),
            ),
          ),
          Positioned(
            left: left.clamp(0.0, max(0.0, width - tooltipWidth)),
            top: 8,
            child: Container(
              width: tooltipWidth,
              padding: EdgeInsets.all(AppSpacing.space2),
              decoration: BoxDecoration(
                color: colors.bgElevated,
                borderRadius: AppRadius.brSm,
                boxShadow: [
                  BoxShadow(
                    color: AppColorTokens.shadow.withValues(alpha: 0.08),
                    offset: const Offset(0, 2),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'O ${fmtPrice(point.open)}',
                    style: AppTypography.captionSm.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                  Text(
                    'H ${fmtPrice(point.high)}  L ${fmtPrice(point.low)}',
                    style: AppTypography.captionSm.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                  Text(
                    'C ${fmtPrice(point.close)}',
                    style: AppTypography.captionSm.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                  if (volume != null)
                    Text(
                      'Vol ${volume.toStringAsFixed(2)}',
                      style: AppTypography.captionSm.copyWith(
                        color: colors.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CrosshairPainter extends CustomPainter {
  final double x;
  final double y;
  final double chartHeight;
  final Color color;

  const _CrosshairPainter({
    required this.x,
    required this.y,
    required this.chartHeight,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 0.5;
    canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
  }

  @override
  bool shouldRepaint(covariant _CrosshairPainter old) =>
      old.x != x ||
      old.y != y ||
      old.chartHeight != chartHeight ||
      old.color != color;
}

// ─── line chart ────────────────────────────────────────────────────────────

class _LineChart extends StatelessWidget {
  final List<OhlcPoint> data;
  final double height;

  const _LineChart({required this.data, required this.height});

  @override
  Widget build(BuildContext context) {
    final colors = AppColorTokens.of(context);
    return CustomPaint(
      size: Size(double.infinity, height),
      painter: _LineChartPainter(
        data: data,
        color: colors.brand,
        gridColor: colors.border.withAlpha(50),
        labelColor: colors.textSecondary,
        labelBackgroundColor: colors.bgSurface.withValues(alpha: 0.85),
      ),
    );
  }
}

class _LineChartPainter extends CustomPainter {
  final List<OhlcPoint> data;
  final Color color;
  final Color gridColor;
  final Color labelColor;
  final Color labelBackgroundColor;

  const _LineChartPainter({
    required this.data,
    required this.color,
    required this.gridColor,
    required this.labelColor,
    required this.labelBackgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;
    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;
    for (var i = 1; i < 4; i++) {
      final y = size.height * i / 4;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    var lowest = data.first.low;
    var highest = data.first.high;
    for (final p in data) {
      lowest = min(lowest, p.low);
      highest = max(highest, p.high);
    }
    final pad = (highest - lowest) * 0.05;
    final floor = lowest - pad;
    final ceil = highest + pad;
    final span = ceil - floor;
    if (span == 0) return;

    final points = <Offset>[];
    for (var i = 0; i < data.length; i++) {
      final x = size.width * (i / max(1, data.length - 1));
      final y = size.height - ((data[i].close - floor) / span) * size.height;
      points.add(Offset(x, y));
    }

    final fillPaint = Paint()
      ..color = color.withValues(alpha: 0.10)
      ..style = PaintingStyle.fill;
    final path = Path()..moveTo(points.first.dx, size.height);
    for (final p in points) {
      path.lineTo(p.dx, p.dy);
    }
    path.lineTo(points.last.dx, size.height);
    path.close();
    canvas.drawPath(path, fillPaint);

    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    final linePath = Path()..moveTo(points.first.dx, points.first.dy);
    for (final p in points.skip(1)) {
      linePath.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(linePath, linePaint);

    for (var i = 0; i <= 4; i++) {
      final price = floor + span * (i / 4);
      final y = size.height - size.height * (i / 4);
      final tp = TextPainter(
        text: TextSpan(
          text: '\$${_formatPrice(price)}',
          style: TextStyle(color: labelColor, fontSize: 10),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final left = size.width - tp.width - 6;
      if (y - tp.height / 2 >= 0 && y + tp.height / 2 <= size.height) {
        canvas.drawRRect(
          RRect.fromLTRBR(
            left - 4,
            y - tp.height / 2 - 2,
            size.width - 2,
            y + tp.height / 2 + 2,
            const Radius.circular(3),
          ),
          Paint()..color = labelBackgroundColor,
        );
        tp.paint(canvas, Offset(left, y - tp.height / 2));
      }
    }
  }

  @override
  bool shouldRepaint(covariant _LineChartPainter old) =>
      old.data != data ||
      old.color != color ||
      old.gridColor != gridColor ||
      old.labelColor != labelColor;

  String _formatPrice(double price) {
    if (price >= 100000) return '${(price / 1000).toStringAsFixed(0)}K';
    if (price >= 1000) return '${(price / 1000).toStringAsFixed(1)}K';
    if (price >= 1) return price.toStringAsFixed(2);
    if (price >= 0.01) return price.toStringAsFixed(4);
    return price.toStringAsFixed(6);
  }
}

// ─── fallback data ─────────────────────────────────────────────────────────

List<OhlcPoint> _fallbackOhlc(Map<String, dynamic> coin) {
  final raw = coin['kline_default'];
  if (raw is! List) return const [];
  final prices = raw
      .map((v) => toDouble(v))
      .where((v) => v.isFinite && v > 0)
      .toList();
  if (prices.isEmpty) return const [];

  const buckets = 40;
  final step = max(1, prices.length ~/ buckets);
  final ohlc = <OhlcPoint>[];
  for (int i = 0; i + step <= prices.length; i += step) {
    final slice = prices.sublist(i, i + step);
    final point = OhlcPoint(
      open: slice.first,
      close: slice.last,
      high: slice.reduce(max),
      low: slice.reduce(min),
    );
    if (point.isValid) ohlc.add(point);
  }
  return ohlc;
}

Widget _noChartData(BuildContext context) => AppEmptyState(
  icon: Icons.show_chart_rounded,
  title: S.of(context).g_market_no_chart,
);
