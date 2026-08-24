import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';

class HologramDisk extends StatelessWidget {
  const HologramDisk({this.width = diskWidth, super.key});

  static const double diskWidth = _HologramDiskPainter.diskWidth;
  static const double totalHeight = _HologramDiskPainter.totalHeight;
  static const double standOffset = _HologramDiskPainter.standOffset;

  final double width;

  @override
  Widget build(BuildContext context) {
    final double scale = width / diskWidth;

    return CustomPaint(
      size: Size(width, totalHeight * scale),
      painter: const _HologramDiskPainter(),
    );
  }
}

class _Ellipse {
  const _Ellipse({required this.rx, required this.ry, required this.dy});

  final double rx;
  final double ry;
  final double dy;
}

class _HologramDiskPainter extends CustomPainter {
  const _HologramDiskPainter();

  static const double diskWidth = 228;
  static const double beamHeight = 73;
  static const double floorRy = 36;
  static const double headroom = 36;
  static const double ringRise = 15;
  static const double plateHeight = 4;
  static const double puckHeight = 6;
  static const double capRise = ringRise + plateHeight + puckHeight;
  static const double totalHeight = beamHeight + headroom + floorRy;
  static const double standOffset = beamHeight + headroom - capRise;

  static const Offset _floor = Offset(diskWidth / 2, beamHeight + headroom);

  static const _Ellipse _outer = _Ellipse(rx: 114, ry: floorRy, dy: 0);
  static const _Ellipse _outerInner = _Ellipse(rx: 109.5, ry: 34.5, dy: -0.5);
  static const _Ellipse _dotBandInner = _Ellipse(rx: 96.5, ry: 28.3, dy: -3);
  static const _Ellipse _tilesOuter = _Ellipse(rx: 92.5, ry: 26, dy: -3);
  static const _Ellipse _tilesInner = _Ellipse(rx: 78, ry: 21.9, dy: -6);
  static const _Ellipse _tierRing = _Ellipse(rx: 62.5, ry: 17, dy: -ringRise);
  static const _Ellipse _ring = _Ellipse(rx: 57, ry: 15.6, dy: -ringRise);
  static const _Ellipse _plate = _Ellipse(rx: 47, ry: 12.8, dy: -ringRise);
  static const _Ellipse _plateTop = _Ellipse(
    rx: 46,
    ry: 12.5,
    dy: -ringRise - plateHeight,
  );
  static const _Ellipse _foot = _Ellipse(
    rx: 34,
    ry: 9.4,
    dy: -ringRise - plateHeight - 0.5,
  );
  static const _Ellipse _cap = _Ellipse(rx: 32, ry: 8.9, dy: -capRise);

  static const List<double> _middleDotAngles = [
    math.pi * 0.06,
    math.pi * 0.94,
    math.pi * 1.06,
    math.pi * 1.94,
  ];

  static const double _ringStrokeWidth = 5;
  static const double _tierRingWidth = 2.6;
  static const double _twoPi = math.pi * 2;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / diskWidth);

    _paintBeam(canvas);
    _paintBand(canvas, _outer, _outerInner, AppColors.diskRing);
    _paintBand(canvas, _outerInner, _dotBandInner, AppColors.diskDarkBand);
    _paintDots(
      canvas,
      _outerInner,
      _dotBandInner,
      angles: List<double>.generate(14, (i) => _twoPi * i / 14),
      rx: 2.2,
      ry: 0.7,
    );
    _paintBand(canvas, _dotBandInner, _tilesOuter, AppColors.diskRing);
    _paintBand(canvas, _tilesOuter, _tilesInner, AppColors.diskTickBand);
    _paintTiles(canvas, _tilesOuter, _tilesInner, count: 40);
    _paintDots(
      canvas,
      _tilesOuter,
      _tilesInner,
      angles: _middleDotAngles,
      rx: 2,
      ry: 0.6,
    );
    _paintTickTier(canvas);
    _paintPlatform(canvas);
    _paintGradientRing(canvas);
    _paintPuck(canvas);
  }

  Rect _oval(_Ellipse e) {
    return Rect.fromCenter(
      center: _floor.translate(0, e.dy),
      width: e.rx * 2,
      height: e.ry * 2,
    );
  }

  Offset _pointOn(Rect oval, double angle) {
    return Offset(
      oval.center.dx + oval.width / 2 * math.cos(angle),
      oval.center.dy + oval.height / 2 * math.sin(angle),
    );
  }

  double _bottomWeight(double angle) => (math.sin(angle) + 1) / 2;

  double _rightWeight(double angle) => (math.cos(angle) + 1) / 2;

  void _paintBand(Canvas canvas, _Ellipse outer, _Ellipse inner, Color color) {
    final Path band = Path()
      ..fillType = PathFillType.evenOdd
      ..addOval(_oval(outer))
      ..addOval(_oval(inner));

    canvas.drawPath(band, Paint()..color = color);
  }

  void _paintDots(
    Canvas canvas,
    _Ellipse outer,
    _Ellipse inner, {
    required List<double> angles,
    required double rx,
    required double ry,
  }) {
    final Rect outerOval = _oval(outer);
    final Rect innerOval = _oval(inner);
    final Paint paint = Paint()..color = AppColors.white;

    for (final double angle in angles) {
      final Offset center = Offset.lerp(
        _pointOn(outerOval, angle),
        _pointOn(innerOval, angle),
        0.5,
      )!;

      canvas.drawOval(
        Rect.fromCenter(center: center, width: rx * 2, height: ry * 2),
        paint,
      );
    }
  }

  void _paintTiles(
    Canvas canvas,
    _Ellipse outer,
    _Ellipse inner, {
    required int count,
  }) {
    final Rect outerOval = _oval(outer);
    final Rect innerOval = _oval(inner);
    final double step = _twoPi / count;
    final double gap = step * 0.12;
    final Paint paint = Paint();

    for (int i = 0; i < count; i++) {
      final double start = step * i + gap / 2;
      final double sweep = step - gap;
      final double mid = start + sweep / 2;
      final double light =
          0.3 + 0.7 * (0.65 * _bottomWeight(mid) + 0.35 * _rightWeight(mid));
      final Offset outerStart = _pointOn(outerOval, start);
      final Offset innerEnd = _pointOn(innerOval, start + sweep);

      final Path tile = Path()
        ..moveTo(outerStart.dx, outerStart.dy)
        ..arcTo(outerOval, start, sweep, false)
        ..lineTo(innerEnd.dx, innerEnd.dy)
        ..arcTo(innerOval, start + sweep, -sweep, false)
        ..close();

      paint.color = Color.lerp(
        AppColors.diskTileDark,
        AppColors.diskTileLight,
        light,
      )!;
      canvas.drawPath(tile, paint);
    }
  }

  void _paintTickTier(Canvas canvas) {
    final Rect tier = _oval(_tilesInner);
    final Rect tierRing = _oval(_tierRing);
    final Rect plate = _oval(_plate);
    const int count = 30;
    const double step = _twoPi / count;

    canvas.drawOval(tier, Paint()..color = AppColors.diskTickBand);

    canvas.save();
    canvas.clipPath(Path()..addOval(tier));

    final Paint tick = Paint()
      ..strokeWidth = 0.75
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < count; i++) {
      final double angle = step * i;
      final double weight = _bottomWeight(angle);
      if (weight < 0.25) continue;

      final Offset edge = _pointOn(tier, angle);
      final Offset toCenter = tierRing.center - edge;
      final Offset direction = toCenter / toCenter.distance;
      final double span = (_pointOn(tierRing, angle) - edge).distance;
      final double inset = math.max(span * 0.45, 4);

      tick.color = AppColors.white.withValues(alpha: 0.95 * weight);
      canvas.drawLine(
        edge + direction * inset,
        _pointOn(plate, angle),
        tick,
      );
    }

    canvas.restore();

    canvas.drawOval(
      tierRing,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = _tierRingWidth
        ..color = AppColors.diskTileLight,
    );
  }

  void _paintPlatform(Canvas canvas) {
    final Rect base = _oval(_ring);
    final Color center = Color.lerp(
      AppColors.diskGradientWhite,
      AppColors.diskPlatformBlue,
      0.15,
    )!;
    final Color edge = Color.lerp(
      AppColors.diskGradientWhite,
      AppColors.diskGradientBlue,
      0.35,
    )!;

    canvas.drawOval(
      base,
      Paint()
        ..shader = RadialGradient(
          colors: [
            center.withValues(alpha: 0.85),
            center.withValues(alpha: 0.75),
            edge.withValues(alpha: 0.6),
          ],
          stops: const [0, 0.6, 1],
        ).createShader(base),
    );
    final Rect plateTop = _oval(_plateTop);
    final Path plateSide = _frustum(_oval(_plate), plateTop);

    canvas.drawPath(
      plateSide,
      Paint()
        ..shader = _verticalGradient(
          plateSide.getBounds(),
          [
            Color.lerp(
              AppColors.diskPlatformBlue,
              AppColors.diskGradientBlue,
              0.35,
            )!,
            Color.lerp(
              AppColors.diskPlatformBlue,
              AppColors.diskTickBand,
              0.45,
            )!,
          ],
        ),
    );
    canvas.drawOval(
      plateTop,
      Paint()
        ..shader = _verticalGradient(
          plateTop,
          [
            Color.lerp(
              AppColors.diskGradientWhite,
              AppColors.diskGradientBlue,
              0.2,
            )!,
            Color.lerp(
              AppColors.diskGradientWhite,
              AppColors.diskGradientBlue,
              0.45,
            )!,
          ],
        ),
    );
    canvas.drawOval(
      plateTop,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = AppColors.white.withValues(alpha: 0.8),
    );
  }

  Path _frustum(Rect bottom, Rect top) {
    return Path()
      ..moveTo(bottom.left, bottom.center.dy)
      ..arcTo(bottom, math.pi, -math.pi, false)
      ..lineTo(top.right, top.center.dy)
      ..arcTo(top, 0, -math.pi, false)
      ..close();
  }

  void _paintGradientRing(Canvas canvas) {
    final Rect oval = _oval(_ring);
    final Paint paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = _ringStrokeWidth
      ..shader = const LinearGradient(
        begin: Alignment(1, 0.5),
        end: Alignment(-1, -0.5),
        colors: [
          AppColors.diskGradientOrange,
          AppColors.diskGradientWhite,
          AppColors.diskGradientBlue,
        ],
        stops: [0, 0.59, 1],
      ).createShader(oval);

    canvas.drawOval(oval, paint);
  }

  void _paintPuck(Canvas canvas) {
    final Rect cap = _oval(_cap);
    final Path side = _frustum(_oval(_foot), cap);

    canvas.drawPath(
      side,
      Paint()
        ..shader = _verticalGradient(
          side.getBounds(),
          [
            Color.lerp(
              AppColors.diskGradientWhite,
              AppColors.diskGradientBlue,
              0.15,
            )!,
            Color.lerp(
              AppColors.diskGradientWhite,
              AppColors.diskPlatformBlue,
              0.45,
            )!,
          ],
        ),
    );
    canvas.drawOval(
      cap,
      Paint()
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.2)
        ..shader = _verticalGradient(
          cap,
          [
            Color.lerp(
              AppColors.diskPlatformLight,
              AppColors.white,
              0.35,
            )!,
            AppColors.diskPlatformLight,
            Color.lerp(
              AppColors.diskPlatformLight,
              AppColors.diskPlatformBlue,
              0.3,
            )!,
          ],
          stops: const [0, 0.55, 1],
        ),
    );
    canvas.drawOval(
      Rect.fromCenter(
        center: cap.center.translate(0, -cap.height * 0.15),
        width: cap.width * 0.7,
        height: cap.height * 0.5,
      ),
      Paint()
        ..color = AppColors.white.withValues(alpha: 0.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );
  }

  void _paintBeam(Canvas canvas) {
    const double topHalfWidth = 61;
    const double bottomHalfWidth = 30;
    final double bottom = _oval(_cap).center.dy;
    final double top = bottom - beamHeight;

    final Path beam = Path()
      ..moveTo(_floor.dx - topHalfWidth, top)
      ..lineTo(_floor.dx + topHalfWidth, top)
      ..lineTo(_floor.dx + bottomHalfWidth, bottom)
      ..lineTo(_floor.dx - bottomHalfWidth, bottom)
      ..close();

    final Paint paint = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10)
      ..shader = _verticalGradient(
        beam.getBounds(),
        [
          AppColors.diskGradientBlue.withValues(alpha: 0.08),
          AppColors.diskGradientBlue.withValues(alpha: 0.32),
          Color.lerp(
            AppColors.diskGradientBlue,
            AppColors.diskGradientWhite,
            0.5,
          )!.withValues(alpha: 0.55),
        ],
        stops: const [0, 0.55, 1],
      );

    canvas.drawPath(beam, paint);
  }

  Shader _verticalGradient(Rect bounds, List<Color> colors, {List<double>? stops}) {
    return LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: colors,
      stops: stops,
    ).createShader(bounds);
  }

  @override
  bool shouldRepaint(covariant _HologramDiskPainter oldDelegate) => false;
}
