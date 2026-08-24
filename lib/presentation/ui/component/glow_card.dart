import 'package:flutter/material.dart';
import 'package:health_data_hub/core/theme/foundations/borders/gradient_border.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';

class GlowCard extends StatelessWidget {
  const GlowCard({
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(16, 20, 16, 24),
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: ShapeDecoration(
        color: AppColors.black,
        shadows: [
          BoxShadow(
            color: AppColors.recommendationBorderLight.withValues(
              alpha: 0.55,
            ),
            blurRadius: 12,
            spreadRadius: -9,
            offset: const Offset(0, -5),
          ),
        ],
        shape: GradientBorder(
          side: const BorderSide(width: 1),
          borderRadius: BorderRadius.circular(12),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.recommendationBorderLight,
              AppColors.recommendationBorderDark,
            ],
            stops: [0, 0.35],
          ),
        ),
      ),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: const Alignment(-1, -0.6),
            end: const Alignment(1, 0),
            colors: [
              AppColors.recommendationGlow.withValues(alpha: 0),
              AppColors.recommendationGlow.withValues(alpha: 0.4),
              AppColors.recommendationGlow.withValues(alpha: 0),
            ],
            stops: const [0.18, 0.5, 0.82],
          ),
        ),
        child: child,
      ),
    );
  }
}
