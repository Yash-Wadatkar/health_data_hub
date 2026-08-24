import 'package:flutter/material.dart';
import 'package:health_data_hub/presentation/ui/component/glow_dot.dart';

enum GlowMarkerSide { left, right }

class GlowMarker extends StatelessWidget {
  const GlowMarker({
    required this.child,
    required this.color,
    this.side = GlowMarkerSide.right,
    this.overhang = 11,
    this.dotAlignment = 0,
    this.dotShift = 0,
    this.dotSize = 40,
    super.key,
  });

  final Widget child;
  final Color color;
  final GlowMarkerSide side;
  final double overhang;
  final double dotAlignment;
  final double dotShift;
  final double dotSize;

  @override
  Widget build(BuildContext context) {
    final double inset = -(overhang + dotSize / 2);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          top: 0,
          bottom: 0,
          width: dotSize,
          left: side == GlowMarkerSide.left ? inset : null,
          right: side == GlowMarkerSide.right ? inset : null,
          child: OverflowBox(
            minHeight: dotSize,
            maxHeight: dotSize,
            alignment: Alignment(0, dotAlignment),
            child: Transform.translate(
              offset: Offset(0, dotShift),
              child: GlowDot(color: color, size: dotSize),
            ),
          ),
        ),
      ],
    );
  }
}
