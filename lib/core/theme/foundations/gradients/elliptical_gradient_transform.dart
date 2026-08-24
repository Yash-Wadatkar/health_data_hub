import 'package:flutter/material.dart';

class EllipticalGradientTransform extends GradientTransform {
  const EllipticalGradientTransform();

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    final double shortest = bounds.shortestSide;
    if (shortest == 0) return null;

    final double sx = bounds.width / shortest;
    final double sy = bounds.height / shortest;

    return Matrix4.diagonal3Values(sx, sy, 1)
      ..setTranslationRaw(bounds.left * (1 - sx), bounds.top * (1 - sy), 0);
  }
}
