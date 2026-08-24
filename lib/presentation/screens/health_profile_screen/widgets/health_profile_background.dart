import 'package:flutter/material.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/presentation/ui/component/noise_dither.dart';

class HealthProfileBackground extends StatelessWidget {
  const HealthProfileBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.backgroundDark,
            AppColors.backgroundBottom,
          ],
        ),
      ),
    );
  }
}

class HealthProfileWash extends StatelessWidget {
  const HealthProfileWash({this.tint = AppColors.backgroundGreen, super.key});

  static const double height = 860;

  final Color tint;

  LinearGradient get _gradient => LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    transform: const GradientRotation(0.14),
    colors: [AppColors.backgroundDark, tint, AppColors.backgroundDark],
    stops: const [0, 0.24, 0.74],
  );

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: NoiseDither(
          child: ShaderMask(
            blendMode: BlendMode.dstIn,
            shaderCallback: (rect) => const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFFFFFFF), Color(0x00FFFFFF)],
              stops: [0.62, 1],
            ).createShader(rect),
            child: SizedBox.expand(
              child: DecoratedBox(
                decoration: BoxDecoration(gradient: _gradient),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
