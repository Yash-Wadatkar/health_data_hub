import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';

class BloodQualityGauge extends StatelessWidget {
  const BloodQualityGauge({required this.value, this.size = 340, super.key});

  final double value;
  final double size;

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(painter: _BloodQualityGaugePainter(value: value)),
            Center(
              child: Text(
                "${(value * 100).round()}%",
                style: AppTypography.interBold.copyWith(
                  fontSize: 40,
                  height: 1,
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BloodQualityGaugePainter extends CustomPainter {
  const _BloodQualityGaugePainter({required this.value});

  final double value;

  static const double _startDeg = -150;
  static const double _sweepDeg = 300;
  static const double _labelRadius = 0.91;
  static const double _arcRadius = 0.645;
  static const double _arcWidth = 0.105;
  static const double _orbRadius = 0.50;
  static const double _combInner = 0.405;
  static const double _combOuter = 0.495;

  static Offset _polar(double degrees, double radius) {
    final double theta = (degrees - 90) * math.pi / 180;
    return Offset(math.cos(theta) * radius, math.sin(theta) * radius);
  }

  static double _radians(double degrees) => (degrees - 90) * math.pi / 180;

  @override
  void paint(Canvas canvas, Size size) {
    final Offset center = size.center(Offset.zero);
    final double r = size.shortestSide / 2;

    _paintOuterDecor(canvas, center, r);
    _paintOrb(canvas, center, r);
    _paintInnerRing(canvas, center, r);
    _paintComb(canvas, center, r);
    _paintTrack(canvas, center, r);
    _paintProgress(canvas, center, r);
    _paintLabels(canvas, center, r);
  }

  void _paintOuterDecor(Canvas canvas, Offset center, double r) {
    const double bandInner = 0.725;
    const double bandOuter = 0.835;
    final double bandMid = r * (bandInner + bandOuter) / 2;

    canvas.drawCircle(
      center,
      bandMid,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * (bandOuter - bandInner)
        ..color = AppColors.gaugeBand.withValues(alpha: 0.9),
    );

    final Paint dash = Paint()
      ..strokeWidth = 0.8
      ..color = AppColors.gaugeBandDash.withValues(alpha: 0.3);

    for (double deg = 0; deg < 360; deg += 1.8) {
      final double toSegment = deg % 30;
      if (toSegment < 2.2 || toSegment > 27.8) continue;
      canvas.drawLine(
        center + _polar(deg, r * (bandInner + 0.014)),
        center + _polar(deg, r * (bandOuter - 0.014)),
        dash,
      );
    }

    canvas.drawCircle(
      center,
      r * bandInner,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1
        ..color = AppColors.gaugeBandEdge.withValues(alpha: 0.7),
    );
    canvas.drawCircle(
      center,
      r * bandOuter,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1
        ..color = AppColors.gaugeBandEdge.withValues(alpha: 0.5),
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: r * bandOuter),
      _radians(112),
      52 * math.pi / 180,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.012
        ..strokeCap = StrokeCap.round
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.012)
        ..color = AppColors.gaugeBlueAccent.withValues(alpha: 0.55),
    );
  }

  void _paintOrb(Canvas canvas, Offset center, double r) {
    final double radius = r * _orbRadius;
    final Rect rect = Rect.fromCircle(center: center, radius: radius);

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.06)
        ..color = AppColors.gaugeProgress.withValues(alpha: 0.16),
    );
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(0, -0.25),
          colors: [
            AppColors.gaugeOrbCenter,
            AppColors.gaugeOrbCenter.withValues(alpha: 0.85),
            AppColors.gaugeOrbEdge,
          ],
          stops: const [0, 0.55, 1],
        ).createShader(rect),
    );
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.012
        ..color = AppColors.gaugeOrbRim.withValues(alpha: 0.9),
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - r * 0.01),
      _radians(166),
      28 * math.pi / 180,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.026
        ..strokeCap = StrokeCap.round
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.018)
        ..color = AppColors.gaugeCyanGlow.withValues(alpha: 0.8),
    );
  }

  void _paintInnerRing(Canvas canvas, Offset center, double r) {
    canvas.drawCircle(
      center,
      r * 0.548,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.088
        ..color = AppColors.gaugeInnerRing.withValues(alpha: 0.85),
    );
  }

  void _paintComb(Canvas canvas, Offset center, double r) {
    final Paint tick = Paint()
      ..strokeWidth = r * 0.009
      ..strokeCap = StrokeCap.butt;

    const double from = 0.13;
    const double to = 0.87;
    const double fade = 0.08;

    for (double t = from; t <= to; t += 0.0105) {
      final double edge = math.min(t - from, to - t);
      final double alpha = (edge / fade).clamp(0, 1) * 0.95;
      tick.color = AppColors.gaugeTick.withValues(alpha: alpha);
      final double deg = _startDeg + _sweepDeg * t;
      canvas.drawLine(
        center + _polar(deg, r * _combInner),
        center + _polar(deg, r * _combOuter),
        tick,
      );
    }
  }

  void _paintTrack(Canvas canvas, Offset center, double r) {
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: r * _arcRadius),
      _radians(_startDeg),
      _sweepDeg * math.pi / 180,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * _arcWidth
        ..strokeCap = StrokeCap.round
        ..color = AppColors.gaugeTrack,
    );
  }

  void _paintProgress(Canvas canvas, Offset center, double r) {
    final Rect rect = Rect.fromCircle(center: center, radius: r * _arcRadius);
    final double sweep = _sweepDeg * value;
    final double sweepRad = sweep * math.pi / 180;
    final Shader shader = SweepGradient(
      endAngle: sweepRad,
      transform: GradientRotation(_radians(_startDeg)),
      colors: const [
        AppColors.gaugeProgressDeep,
        AppColors.gaugeProgress,
      ],
    ).createShader(rect);

    canvas.drawArc(
      rect,
      _radians(_startDeg),
      sweepRad,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * _arcWidth * 1.35
        ..strokeCap = StrokeCap.round
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.025)
        ..color = AppColors.gaugeProgress.withValues(alpha: 0.18),
    );
    canvas.drawArc(
      rect,
      _radians(_startDeg),
      sweepRad,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * _arcWidth
        ..strokeCap = StrokeCap.round
        ..shader = shader,
    );
    canvas.drawArc(
      Rect.fromCircle(
        center: center,
        radius: r * (_arcRadius - _arcWidth * 0.24),
      ),
      _radians(_startDeg + 6),
      (sweep - 12).clamp(0, _sweepDeg) * math.pi / 180,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * _arcWidth * 0.28
        ..strokeCap = StrokeCap.round
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.008)
        ..color = AppColors.gaugeProgressSheen.withValues(alpha: 0.75),
    );

    final Offset knob = center + _polar(_startDeg + sweep, r * _arcRadius);
    final double knobRadius = r * 0.072;
    canvas.drawCircle(
      knob,
      knobRadius * 1.15,
      Paint()
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.02)
        ..color = AppColors.black.withValues(alpha: 0.35),
    );
    final Rect knobRect = Rect.fromCircle(center: knob, radius: knobRadius);
    canvas.drawCircle(
      knob,
      knobRadius,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.gaugeKnobLight,
            AppColors.gaugeKnob,
          ],
          stops: [0.05, 0.95],
        ).createShader(knobRect),
    );
    canvas.drawCircle(
      knob,
      knobRadius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = r * 0.006
        ..color = AppColors.gaugeKnobLight.withValues(alpha: 0.6),
    );
  }

  void _paintLabels(Canvas canvas, Offset center, double r) {
    for (int i = 0; i <= 10; i++) {
      final double deg = _startDeg + _sweepDeg * i / 10;
      final TextPainter painter = TextPainter(
        text: TextSpan(
          text: "${i * 10}%",
          style: AppTypography.orbitronRegular.copyWith(
            fontSize: 13,
            height: 1,
            fontWeight: FontWeight.w600,
            color: AppColors.gaugeLabel,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      final Offset position = center + _polar(deg, r * _labelRadius);
      painter.paint(
        canvas,
        position - Offset(painter.width / 2, painter.height / 2),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BloodQualityGaugePainter oldDelegate) {
    return oldDelegate.value != value;
  }
}
