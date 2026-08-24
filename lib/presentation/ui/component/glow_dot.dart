import 'package:flutter/material.dart';

class GlowDot extends StatelessWidget {
  const GlowDot({required this.color, this.size = 40, super.key});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          _circle(size, color.withValues(alpha: 0.1)),
          _circle(size * 0.6, color.withValues(alpha: 0.2)),
          _circle(size * 0.2, color),
        ],
      ),
    );
  }

  Widget _circle(double diameter, Color color) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}
