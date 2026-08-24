import 'package:flutter/material.dart';
import 'package:health_data_hub/core/constants/image_manager.dart';
import 'package:health_data_hub/core/theme/foundations/borders/gradient_border.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';

class SectionDropdownButton extends StatelessWidget {
  const SectionDropdownButton({super.key, this.size = 25, this.pointsUp = false});

  final double size;
  final bool pointsUp;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: ShapeDecoration(
        shape: GradientBorder(
          side: const BorderSide(width: 1),
          borderRadius: BorderRadius.circular(size / 2),
          gradient: const LinearGradient(
            begin: Alignment.bottomRight,
            end: Alignment.topLeft,
            colors: [
              AppColors.black,
              AppColors.sectionDropdownAccent,
            ],
          ),
        ),
      ),
      child: RotatedBox(
        quarterTurns: pointsUp ? 2 : 0,
        child: Image.asset(
          ImageManager.dropdownArrow,
          width: size * 0.6,
          height: size * 0.6,
        ),
      ),
    );
  }
}
