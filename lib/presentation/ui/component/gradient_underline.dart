import 'package:flutter/material.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';

/// Teal rule that sits under a section heading.
class GradientUnderline extends StatelessWidget {
  const GradientUnderline({this.height = 2, super.key});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.aboutUnderline,
            AppColors.aboutUnderlineLight,
            AppColors.aboutUnderlineDark,
          ],
          stops: [0, 0.3, 1],
        ),
      ),
    );
  }
}
