import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:health_data_hub/core/constants/icon_manager.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';

class StrengthMeterLabel {
  const StrengthMeterLabel(
    this.text, {
    required this.angle,
    this.radius = 0.83,
    this.rotation = 0,
    this.color,
  });

  final String text;
  final double angle;
  final double radius;
  final double rotation;
  final Color? color;
}

class StrengthMeterPalette {
  const StrengthMeterPalette({
    required this.ringLight,
    required this.ringDark,
    required this.faceLight,
    required this.faceDark,
    required this.faceSheen,
    required this.progress,
    required this.progressTail,
    required this.progressDim,
    required this.reflectionHot,
    required this.reflectionCore,
    required this.reflectionEdge,
  });

  static const StrengthMeterPalette red = StrengthMeterPalette(
    ringLight: AppColors.meterRingLight,
    ringDark: AppColors.meterRingDark,
    faceLight: AppColors.meterFaceLight,
    faceDark: AppColors.meterFaceDark,
    faceSheen: AppColors.meterFaceSheen,
    progress: AppColors.meterProgress,
    progressTail: AppColors.meterProgressTail,
    progressDim: AppColors.meterProgressDim,
    reflectionHot: AppColors.meterReflectionHot,
    reflectionCore: AppColors.meterReflectionCore,
    reflectionEdge: AppColors.meterReflectionEdge,
  );

  static const StrengthMeterPalette gold = StrengthMeterPalette(
    ringLight: AppColors.meterGoldRingLight,
    ringDark: AppColors.meterGoldRingDark,
    faceLight: AppColors.meterGoldFaceLight,
    faceDark: AppColors.meterFaceDark,
    faceSheen: AppColors.meterGoldFaceSheen,
    progress: AppColors.meterGoldProgress,
    progressTail: AppColors.meterGoldProgressTail,
    progressDim: AppColors.meterGoldProgressDim,
    reflectionHot: AppColors.meterGoldReflectionHot,
    reflectionCore: AppColors.meterGoldReflectionCore,
    reflectionEdge: AppColors.meterGoldReflectionEdge,
  );

  static const StrengthMeterPalette green = StrengthMeterPalette(
    ringLight: AppColors.meterGreenRingLight,
    ringDark: AppColors.meterGreenRingDark,
    faceLight: AppColors.meterGreenFaceLight,
    faceDark: AppColors.meterFaceDark,
    faceSheen: AppColors.meterGreenFaceSheen,
    progress: AppColors.meterGreenProgress,
    progressTail: AppColors.meterGreenProgressTail,
    progressDim: AppColors.meterGreenProgressDim,
    reflectionHot: AppColors.meterGreenReflectionHot,
    reflectionCore: AppColors.meterGreenReflectionCore,
    reflectionEdge: AppColors.meterGreenReflectionEdge,
  );

  final Color ringLight;
  final Color ringDark;
  final Color faceLight;
  final Color faceDark;
  final Color faceSheen;
  final Color progress;
  final Color progressTail;
  final Color progressDim;
  final Color reflectionHot;
  final Color reflectionCore;
  final Color reflectionEdge;

  LinearGradient get faceGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [faceLight, faceDark],
  );
}

class StrengthMeter extends StatelessWidget {
  const StrengthMeter({
    required this.value,
    required this.valueLabel,
    this.size = 300,
    this.palette = StrengthMeterPalette.red,
    this.indicatorAngle = 0,
    this.labels = defaultLabels,
    this.valueStyle,
    this.reflectionScale = 0.42,
    super.key,
  });

  static const List<StrengthMeterLabel> defaultLabels = [
    StrengthMeterLabel("0", angle: 214, radius: 0.76),
    StrengthMeterLabel("20", angle: 280, radius: 0.64),
    StrengthMeterLabel(
      "40",
      angle: 0,
      radius: 0.66,
      color: AppColors.meterLabelAccent,
    ),
    StrengthMeterLabel("60", angle: 80, radius: 0.64),
    StrengthMeterLabel("80", angle: 152, radius: 0.76),
  ];

  final double value;
  final String valueLabel;
  final double size;
  final StrengthMeterPalette palette;
  final double? indicatorAngle;
  final List<StrengthMeterLabel> labels;
  final TextStyle? valueStyle;
  final double reflectionScale;

  @override
  Widget build(BuildContext context) {
    final double radius = size / 2;
    final double indicatorSize = radius * _StrengthMeterPainter.indicatorSize;
    final double indicatorRadius =
        radius * _StrengthMeterPainter.indicatorRadius;
    final double? angle = indicatorAngle;

    return RepaintBoundary(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CustomPaint(
                  painter: _StrengthMeterPainter(
                    value: value.clamp(0, 1),
                    palette: palette,
                    labels: labels,
                  ),
                ),
                if (angle != null)
                  Transform.translate(
                    offset: _StrengthMeterPainter.polar(angle, indicatorRadius),
                    child: Center(
                      child: Transform.rotate(
                        angle: angle * math.pi / 180,
                        child: SvgPicture.asset(
                          IconManager.meterIndicator,
                          width: indicatorSize,
                          height: indicatorSize,
                        ),
                      ),
                    ),
                  ),
                Center(
                  child: Text(
                    valueLabel,
                    style: (valueStyle ?? AppTypography.interBold).copyWith(
                      fontSize: valueStyle?.fontSize ?? 40,
                      height: 1,
                      color: valueStyle?.color ?? AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 68),
            child: SizedBox(
              width: double.infinity,
              height: size * reflectionScale * 0.45,
              child: OverflowBox(
                alignment: Alignment.topCenter,
                maxHeight: size * reflectionScale,
                child: SizedBox(
                  width: double.infinity,
                  height: size * reflectionScale,
                  child: CustomPaint(
                    painter: _MeterReflectionPainter(palette: palette),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MeterReflectionPainter extends CustomPainter {
  const _MeterReflectionPainter({required this.palette});

  final StrengthMeterPalette palette;

  static const double _crest = 0.03;
  static const double _drop = 0.25;
  static const double _bloomBias = 0.15;
  static const List<double> _stops = [0, 0.06, 0.26, 0.5, 0.74, 0.94, 1];

  Shader _shader(Rect bounds, double alpha) {
    final Color hot = palette.reflectionHot;
    final Color core = palette.reflectionCore;
    final Color edge = palette.reflectionEdge;

    return LinearGradient(
      colors: [
        edge.withValues(alpha: 0),
        edge.withValues(alpha: 0.6 * alpha),
        core.withValues(alpha: 0.9 * alpha),
        hot.withValues(alpha: alpha),
        core.withValues(alpha: 0.9 * alpha),
        edge.withValues(alpha: 0.6 * alpha),
        edge.withValues(alpha: 0),
      ],
      stops: _stops,
    ).createShader(bounds);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;
    final double crestY = h * _crest;
    final double drop = h * _drop;
    final Rect bounds = Offset.zero & size;

    final double bloomY = crestY + h * _bloomBias;

    final Path arc = Path()
      ..moveTo(0, crestY + drop)
      ..quadraticBezierTo(w / 2, crestY - drop, w, crestY + drop);
    final Path bloom = Path()
      ..moveTo(0, bloomY + drop)
      ..quadraticBezierTo(w / 2, bloomY - drop, w, bloomY + drop);

    canvas.drawPath(
      bloom,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = h * 0.18
        ..strokeCap = StrokeCap.round
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, h * 0.09)
        ..shader = _shader(bounds, 0.2),
    );
    canvas.drawPath(
      arc,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = h * 0.07
        ..strokeCap = StrokeCap.round
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, h * 0.035)
        ..shader = _shader(bounds, 0.34),
    );
    canvas.drawPath(
      arc,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = h * 0.026
        ..strokeCap = StrokeCap.round
        ..shader = _shader(bounds, 1),
    );
  }

  @override
  bool shouldRepaint(covariant _MeterReflectionPainter oldDelegate) {
    return oldDelegate.palette != palette;
  }
}

class _StrengthMeterPainter extends CustomPainter {
  const _StrengthMeterPainter({
    required this.value,
    required this.palette,
    required this.labels,
  });

  final double value;
  final StrengthMeterPalette palette;
  final List<StrengthMeterLabel> labels;

  static const double indicatorSize = 0.12;
  static const double indicatorRadius = 0.80;

  static const double _arcStart = 210;
  static const double _arcSweep = 300;
  static const double _ringWidth = 0.012;
  static const double _tickInner = 0.740;
  static const double _tickOuter = 0.800;
  static const double _faceOuter = 0.644;
  static const double _faceInner = 0.41;
  static const double _haloOuter = 0.9;
  static const double _progressInner = 0.5;
  static const double _progressOuter = 0.575;
  static const double _needleInner = 0.3;
  static const double _needleOuter = 0.65;
  static const double _highlightStart = 230;
  static const double _highlightSweep = 150;

  static const double _tickStep = 6;
  static const double _trackStart = 225;
  static const double _trackSweep = 270;
  static const double _progressStep = 4.8;
  static const double _progressDimSpan = 0.2;

  static Offset polar(double degrees, double radius) {
    final double theta = _radians(degrees);
    return Offset(math.cos(theta) * radius, math.sin(theta) * radius);
  }

  static double _radians(double degrees) => (degrees - 90) * math.pi / 180;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = size.center(Offset.zero);
    final double r = size.shortestSide / 2;

    _paintRing(canvas, center, r);
    _paintTicks(canvas, center, r);
    _paintFace(canvas, center, r);
    _paintLabels(canvas, center, r);
    _paintProgress(canvas, center, r);
    _paintNeedle(canvas, center, r);
  }

  Rect _circle(Offset center, double radius) {
    return Rect.fromCircle(center: center, radius: radius);
  }

  void _paintRing(Canvas canvas, Offset center, double r) {
    final double ringRadius = r * 0.900;
    final double half = r * _ringWidth / 2;
    const double taper = 16;
    const double a0 = _arcStart;
    const double a1 = _arcStart + _arcSweep;

    final Offset tipStart = center + polar(a0, ringRadius);
    final Path ring = Path()..moveTo(tipStart.dx, tipStart.dy);
    for (double a = a0 + taper; a <= a1 - taper; a += 3) {
      final Offset p = center + polar(a, ringRadius + half);
      ring.lineTo(p.dx, p.dy);
    }
    final Offset tipEnd = center + polar(a1, ringRadius);
    ring.lineTo(tipEnd.dx, tipEnd.dy);
    for (double a = a1 - taper; a >= a0 + taper; a -= 3) {
      final Offset p = center + polar(a, ringRadius - half);
      ring.lineTo(p.dx, p.dy);
    }
    ring.close();

    canvas.drawArc(
      _circle(center, ringRadius),
      _radians(a0),
      _arcSweep * math.pi / 180,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.035
        ..strokeCap = StrokeCap.round
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.03)
        ..color = palette.ringDark.withValues(alpha: 0.22),
    );
    canvas.drawPath(ring, Paint()..color = palette.ringLight);
    canvas.drawArc(
      _circle(center, ringRadius),
      _radians(330),
      55 * math.pi / 180,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * _ringWidth
        ..strokeCap = StrokeCap.round
        ..shader = SweepGradient(
          startAngle: 240 * math.pi / 180,
          endAngle: 295 * math.pi / 180,
          colors: [
            palette.ringDark.withValues(alpha: 0.22),
            palette.ringDark.withValues(alpha: 0.22),
            palette.ringLight,
          ],
        ).createShader(_circle(center, ringRadius)),
    );
  }

  void _paintTicks(Canvas canvas, Offset center, double r) {
    final Paint tick = Paint()
      ..strokeWidth = r * 0.006
      ..strokeCap = StrokeCap.round;

    for (
      double angle = _arcStart;
      angle <= _arcStart + _arcSweep;
      angle += _tickStep
    ) {
      if ((angle - 360).abs() <= 8 ||
          (angle - 211).abs() <= 8 ||
          (angle - 509).abs() <= 8) {
        continue;
      }
      final bool dim = angle < 228 || angle > 492;
      tick.color = dim
          ? AppColors.white.withValues(alpha: 0.3)
          : palette.ringDark.withValues(alpha: 0.9);
      canvas.drawLine(
        center + polar(angle, r * _tickInner),
        center + polar(angle, r * _tickOuter),
        tick,
      );
    }
  }

  void _paintLabels(Canvas canvas, Offset center, double r) {
    for (final StrengthMeterLabel label in labels) {
      final TextPainter painter = TextPainter(
        text: TextSpan(
          text: label.text,
          style: AppTypography.exo2Bold.copyWith(
            fontSize: 8,
            height: 1,
            letterSpacing: 0,
            color: label.color ?? AppColors.white,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      final Offset position = center + polar(label.angle, r * label.radius);
      canvas.save();
      canvas.translate(position.dx, position.dy);
      canvas.rotate(label.rotation * math.pi / 180);
      painter.paint(canvas, -Offset(painter.width / 2, painter.height / 2));
      canvas.restore();
    }
  }

  void _paintFace(Canvas canvas, Offset center, double r) {
    final double outer = r * _faceOuter;
    final double inner = r * _faceInner;
    final Rect outerRect = _circle(center, outer);

    final Rect haloRect = _circle(center, r * _haloOuter);
    canvas.drawCircle(
      center,
      r * _haloOuter,
      Paint()
        ..shader = RadialGradient(
          colors: [
            palette.faceLight.withValues(alpha: 0),
            palette.faceLight.withValues(alpha: 0),
            palette.faceLight.withValues(alpha: 0.55),
            palette.faceLight.withValues(alpha: 0.22),
            palette.faceLight.withValues(alpha: 0),
          ],
          stops: const [
            0,
            _faceInner / _haloOuter,
            _faceOuter / _haloOuter,
            0.86,
            1,
          ],
        ).createShader(haloRect),
    );
    final Path annulus = Path()
      ..fillType = PathFillType.evenOdd
      ..addOval(outerRect)
      ..addOval(_circle(center, inner));

    canvas.drawPath(
      annulus,
      Paint()
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.02)
        ..color = AppColors.black.withValues(alpha: 0.5),
    );
    canvas.drawPath(
      annulus,
      Paint()..shader = palette.faceGradient.createShader(outerRect),
    );
    canvas.drawPath(
      annulus,
      Paint()
        ..shader = RadialGradient(
          colors: [
            AppColors.black.withValues(alpha: 0.5),
            AppColors.black.withValues(alpha: 0.3),
            AppColors.black.withValues(alpha: 0.4),
            AppColors.black.withValues(alpha: 0.2),
            AppColors.black.withValues(alpha: 0.1),
          ],
          stops: const [
            _faceInner / _faceOuter,
            0.78,
            _progressInner / _faceOuter,
            0.94,
            1,
          ],
        ).createShader(outerRect),
    );

    canvas.save();
    canvas.clipPath(annulus);
    canvas.drawCircle(
      center,
      outer,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.04
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.02)
        ..color = palette.ringDark.withValues(alpha: 0.3),
    );
    canvas.drawArc(
      outerRect,
      _radians(_highlightStart),
      _highlightSweep * math.pi / 180,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.07
        ..strokeCap = StrokeCap.round
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.04)
        ..color = palette.ringDark.withValues(alpha: 0.5),
    );
    canvas.drawArc(
      _circle(center, (outer + inner) / 2),
      _radians(260),
      140 * math.pi / 180,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = outer - inner
        ..strokeCap = StrokeCap.round
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.05)
        ..color = palette.faceLight.withValues(alpha: 0.6),
    );
    canvas.drawCircle(
      center,
      inner,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.05
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.03)
        ..color = AppColors.black.withValues(alpha: 0.75),
    );
    canvas.restore();

    canvas.drawArc(
      _circle(center, inner + r * 0.012),
      _radians(100),
      150 * math.pi / 180,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.025
        ..strokeCap = StrokeCap.round
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.018)
        ..color = palette.faceSheen.withValues(alpha: 0.85),
    );

    canvas.drawCircle(
      center,
      outer,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.008
        ..color = AppColors.white.withValues(alpha: 0.28),
    );
    canvas.drawCircle(
      center,
      inner,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.006
        ..color = AppColors.white.withValues(alpha: 0.08),
    );
  }

  void _paintProgress(Canvas canvas, Offset center, double r) {
    final int total = _trackSweep ~/ _progressStep;
    final int lit = (value * total).round();
    final double pitch = r * _progressStep * math.pi / 180;
    final double midRadius = (_progressInner + _progressOuter) / 2;
    final Paint glow = Paint()
      ..strokeWidth = pitch * midRadius * 0.7
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.012);
    final Paint bar = Paint()
      ..strokeWidth = pitch * midRadius * 0.4
      ..strokeCap = StrokeCap.butt;

    for (int i = 0; i <= lit; i++) {
      final double angle = _trackStart + _progressStep * i;
      final double t = lit == 0 ? 1 : i / lit;
      final Color color = t < _progressDimSpan
          ? Color.lerp(
              palette.progressDim,
              palette.progressTail,
              t / _progressDimSpan,
            )!
          : Color.lerp(
              palette.progressTail,
              palette.progress,
              (t - _progressDimSpan) / (1 - _progressDimSpan),
            )!;
      final double brightness = (t / _progressDimSpan).clamp(0, 1);
      final Offset start = center + polar(angle, r * _progressInner);
      final Offset end = center + polar(angle, r * _progressOuter);

      if (brightness > 0) {
        canvas.drawLine(
          start,
          end,
          glow..color = color.withValues(alpha: 0.35 * brightness),
        );
      }
      canvas.drawLine(start, end, bar..color = color);
    }
  }

  void _paintNeedle(Canvas canvas, Offset center, double r) {
    final double angle = _trackStart + _trackSweep * value;
    final Offset inner = center + polar(angle, r * _needleInner);
    final Offset outer = center + polar(angle, r * _needleOuter);
    final Offset along = (outer - inner) / (outer - inner).distance;
    final Offset perp = Offset(-along.dy, along.dx);
    final double outerHalf = r * 0.0015;
    final double innerHalf = r * 0.01;

    final Path needle = Path()
      ..moveTo(outer.dx + perp.dx * outerHalf, outer.dy + perp.dy * outerHalf)
      ..lineTo(outer.dx - perp.dx * outerHalf, outer.dy - perp.dy * outerHalf)
      ..lineTo(inner.dx - perp.dx * innerHalf, inner.dy - perp.dy * innerHalf)
      ..lineTo(inner.dx + perp.dx * innerHalf, inner.dy + perp.dy * innerHalf)
      ..close();

    canvas.drawPath(
      needle,
      Paint()
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.02)
        ..color = AppColors.black.withValues(alpha: 0.55),
    );
    canvas.drawPath(needle, Paint()..color = AppColors.white);
  }

  @override
  bool shouldRepaint(covariant _StrengthMeterPainter oldDelegate) {
    return oldDelegate.value != value ||
        oldDelegate.palette != palette ||
        oldDelegate.labels != labels;
  }
}
