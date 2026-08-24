import 'package:flutter/material.dart';
import 'package:health_data_hub/presentation/ui/component/hologram_disk.dart';

class HologramStage extends StatelessWidget {
  const HologramStage({
    required this.figureBottom,
    required this.children,
    this.hover = 12,
    super.key,
  });

  static const double width = 402;

  final double figureBottom;
  final double hover;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final double diskTop = figureBottom + hover - HologramDisk.standOffset;

    return SizedBox(
      width: double.infinity,
      child: FittedBox(
        fit: BoxFit.fitWidth,
        child: SizedBox(
          width: width,
          height: diskTop + HologramDisk.totalHeight,
          child: Stack(
            children: [
              Positioned(
                left: (width - HologramDisk.diskWidth) / 2,
                top: diskTop,
                child: const HologramDisk(),
              ),
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}
