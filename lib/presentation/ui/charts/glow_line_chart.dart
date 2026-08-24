import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';

class GlowLinePoint {
  const GlowLinePoint(
    this.x,
    this.y, {
    this.marked = true,
    this.sharp = false,
  });

  final double x;
  final double y;
  final bool marked;
  final bool sharp;
}

class ChartAxis {
  const ChartAxis({
    required this.min,
    required this.max,
    required this.interval,
  });

  final double min;
  final double max;
  final double interval;

  double fraction(double value) => (value - min) / (max - min);

  Iterable<double> get ticks sync* {
    for (double tick = min; tick <= max; tick += interval) {
      yield tick;
    }
  }
}

class GlowLineChart extends StatelessWidget {
  const GlowLineChart({
    super.key,
    required this.points,
    required this.xAxis,
    required this.yAxis,
    required this.lineGradient,
    required this.plotHeight,
    required this.labelStyle,
    this.referenceY,
  });

  final List<GlowLinePoint> points;
  final ChartAxis xAxis;
  final ChartAxis yAxis;
  final LinearGradient lineGradient;
  final double plotHeight;
  final TextStyle labelStyle;
  final double? referenceY;

  @override
  Widget build(BuildContext context) {
    final double labelHeight =
        labelStyle.fontSize! * (labelStyle.height ?? _GlowLinePainter.lineHeight);

    return SizedBox(
      width: double.infinity,
      height: plotHeight + _GlowLinePainter.labelGap + labelHeight,
      child: CustomPaint(
        painter: _GlowLinePainter(
          points: points,
          xAxis: xAxis,
          yAxis: yAxis,
          lineGradient: lineGradient,
          labelStyle: labelStyle,
          referenceY: referenceY,
        ),
      ),
    );
  }
}

class _GlowLinePainter extends CustomPainter {
  _GlowLinePainter({
    required this.points,
    required this.xAxis,
    required this.yAxis,
    required this.lineGradient,
    required this.labelStyle,
    required this.referenceY,
  });

  final List<GlowLinePoint> points;
  final ChartAxis xAxis;
  final ChartAxis yAxis;
  final LinearGradient lineGradient;
  final TextStyle labelStyle;
  final double? referenceY;

  static const double labelGap = 6;
  static const double lineHeight = 1.2;
  static const double _lineWidth = 2;
  static const double _glowWidth = 44;
  static const double _glowBlur = 34;
  static const double _glowOpacity = 0.16;
  static const double _smoothness = 0.17;
  static const double _dotRadius = 2.8;
  static const double _dotHaloRadius = 4;
  static const double _dashLength = 3;
  static const double _dashGap = 3;

  final TextPainter _text = TextPainter(textDirection: TextDirection.ltr);

  @override
  void paint(Canvas canvas, Size size) {
    final Size maxLabel = _layoutLabel(yAxis.max);
    final Rect plot = Rect.fromLTRB(
      maxLabel.width + labelGap,
      0,
      size.width,
      size.height - maxLabel.height - labelGap,
    );

    canvas.drawRect(
      plot,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.chartPlotTop,
            AppColors.chartPlotMiddle,
            AppColors.chartPlotBottom,
          ],
        ).createShader(plot),
    );
    _paintGrid(canvas, plot);
    _paintLabels(canvas, plot);

    final Path line = _linePath(plot);

    canvas.save();
    canvas.clipRect(plot);
    canvas.drawPath(line, _glowPaint(plot));
    if (referenceY != null) _paintReference(canvas, plot, referenceY!);
    canvas.drawPath(line, _linePaint(plot));
    canvas.restore();

    _paintDots(canvas, plot);
  }

  Offset _toPixel(Rect plot, double x, double y) {
    return Offset(
      plot.left + xAxis.fraction(x) * plot.width,
      plot.bottom - yAxis.fraction(y) * plot.height,
    );
  }

  Size _layoutLabel(double value) {
    _text
      ..text = TextSpan(text: value.toInt().toString(), style: labelStyle)
      ..layout();
    return _text.size;
  }

  void _paintGrid(Canvas canvas, Rect plot) {
    final Path grid = Path();

    for (final double tick in xAxis.ticks) {
      final double x = _toPixel(plot, tick, yAxis.min).dx;
      grid
        ..moveTo(x, plot.top)
        ..lineTo(x, plot.bottom);
    }
    for (final double tick in yAxis.ticks) {
      final double y = _toPixel(plot, xAxis.min, tick).dy;
      grid
        ..moveTo(plot.left, y)
        ..lineTo(plot.right, y);
    }

    canvas.drawPath(
      _dashed(grid),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8
        ..color = AppColors.white.withValues(alpha: 0.18),
    );
  }

  void _paintLabels(Canvas canvas, Rect plot) {
    for (final double tick in yAxis.ticks) {
      final Size label = _layoutLabel(tick);
      final double y = _toPixel(plot, xAxis.min, tick).dy;
      _text.paint(
        canvas,
        Offset(plot.left - labelGap - label.width, y - label.height / 2),
      );
    }
    for (final double tick in xAxis.ticks) {
      final Size label = _layoutLabel(tick);
      final double x = _toPixel(plot, tick, yAxis.min).dx;
      _text.paint(
        canvas,
        Offset(x - label.width / 2, plot.bottom + labelGap),
      );
    }
  }

  void _paintReference(Canvas canvas, Rect plot, double value) {
    final double y = _toPixel(plot, xAxis.min, value).dy;
    final Path reference = Path()
      ..moveTo(plot.left, y)
      ..lineTo(plot.right, y);

    canvas.drawPath(
      _dashed(reference, dash: 2, gap: 2),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = AppColors.white,
    );
  }

  Path _linePath(Rect plot) {
    final List<Offset> pixels = [
      for (final GlowLinePoint point in points)
        _toPixel(plot, point.x, point.y),
    ];
    final List<Offset> tangents = [
      for (int i = 0; i < pixels.length; i++) _tangent(pixels, i),
    ];
    final Path path = Path()..moveTo(pixels.first.dx, pixels.first.dy);

    for (int i = 0; i < pixels.length - 1; i++) {
      final Offset next = pixels[i + 1];
      final Offset control1 = pixels[i] + tangents[i] * _smoothness;
      final Offset control2 = next - tangents[i + 1] * _smoothness;

      path.cubicTo(
        control1.dx,
        control1.dy,
        control2.dx,
        control2.dy,
        next.dx,
        next.dy,
      );
    }
    return path;
  }

  Offset _tangent(List<Offset> pixels, int index) {
    if (points[index].sharp) return Offset.zero;

    final Offset previous = pixels[index == 0 ? 0 : index - 1];
    final Offset next = pixels[index == pixels.length - 1 ? index : index + 1];
    final double dy = pixels[index].dy;
    final bool isExtremum =
        (dy < previous.dy && dy < next.dy) || (dy > previous.dy && dy > next.dy);

    return Offset(next.dx - previous.dx, isExtremum ? 0 : next.dy - previous.dy);
  }

  Paint _linePaint(Rect plot) {
    return Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _lineWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..shader = lineGradient.createShader(plot);
  }

  Paint _glowPaint(Rect plot) {
    final LinearGradient glow = LinearGradient(
      begin: lineGradient.begin,
      end: lineGradient.end,
      stops: lineGradient.stops,
      colors: [
        for (final Color color in lineGradient.colors)
          color.withValues(alpha: _glowOpacity),
      ],
    );

    return Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _glowWidth
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, _glowBlur)
      ..shader = glow.createShader(plot);
  }

  void _paintDots(Canvas canvas, Rect plot) {
    final Paint halo = Paint()
      ..color = AppColors.chartPoint.withValues(alpha: 0.2)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5);
    final Paint dot = Paint()..color = AppColors.chartPoint;

    for (final GlowLinePoint point in points) {
      if (!point.marked) continue;
      final Offset center = _toPixel(plot, point.x, point.y);
      canvas.drawCircle(center, _dotHaloRadius, halo);
      canvas.drawCircle(center, _dotRadius, dot);
    }
  }

  Path _dashed(Path source, {double dash = _dashLength, double gap = _dashGap}) {
    final Path result = Path();

    for (final ui.PathMetric metric in source.computeMetrics()) {
      for (double start = 0; start < metric.length; start += dash + gap) {
        result.addPath(metric.extractPath(start, start + dash), Offset.zero);
      }
    }
    return result;
  }

  @override
  bool shouldRepaint(covariant _GlowLinePainter oldDelegate) {
    return oldDelegate.points != points ||
        oldDelegate.xAxis != xAxis ||
        oldDelegate.yAxis != yAxis ||
        oldDelegate.lineGradient != lineGradient ||
        oldDelegate.labelStyle != labelStyle ||
        oldDelegate.referenceY != referenceY;
  }
}
