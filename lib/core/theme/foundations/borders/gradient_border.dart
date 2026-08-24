import 'package:flutter/material.dart';

class GradientBorder extends OutlinedBorder {
  const GradientBorder({
    required this.gradient,
    super.side = BorderSide.none,
    this.borderRadius = BorderRadius.zero,
  });

  final Gradient gradient;
  final BorderRadiusGeometry borderRadius;

  RoundedRectangleBorder get _shape =>
      RoundedRectangleBorder(side: side, borderRadius: borderRadius);

  @override
  EdgeInsetsGeometry get dimensions => _shape.dimensions;

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) =>
      _shape.getOuterPath(rect, textDirection: textDirection);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      _shape.getInnerPath(rect, textDirection: textDirection);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side.style == BorderStyle.none || side.width == 0) return;

    final Path ring = Path.combine(
      PathOperation.difference,
      getOuterPath(rect, textDirection: textDirection),
      getInnerPath(rect, textDirection: textDirection),
    );

    canvas.drawPath(ring, Paint()..shader = gradient.createShader(rect));
  }

  @override
  GradientBorder copyWith({
    BorderSide? side,
    Gradient? gradient,
    BorderRadiusGeometry? borderRadius,
  }) {
    return GradientBorder(
      gradient: gradient ?? this.gradient,
      side: side ?? this.side,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  @override
  ShapeBorder scale(double t) {
    return GradientBorder(
      gradient: gradient.scale(t),
      side: side.scale(t),
      borderRadius: borderRadius * t,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GradientBorder &&
        other.gradient == gradient &&
        other.side == side &&
        other.borderRadius == borderRadius;
  }

  @override
  int get hashCode => Object.hash(gradient, side, borderRadius);
}
