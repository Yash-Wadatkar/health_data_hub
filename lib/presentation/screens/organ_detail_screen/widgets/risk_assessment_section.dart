import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/constants/icon_manager.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/data/risk_metrics_data.dart';
import 'package:health_data_hub/models/risk_metric.dart';

class RiskAssessmentSection extends StatelessWidget {
  const RiskAssessmentSection({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTypography.exo2SemiBold.copyWith(
            fontSize: 15,
            height: 1.2,
            color: AppColors.white,
          ),
        ),
        const Gap(14),
        for (final RiskMetric metric in riskMetrics) ...[
          _RiskMetricCard(metric: metric),
          const Gap(12),
        ],
      ],
    );
  }
}

class _RiskMetricCard extends StatelessWidget {
  const _RiskMetricCard({required this.metric});

  final RiskMetric metric;

  Color get _border => switch (metric.level) {
    RiskLevel.moderate => AppColors.riskOrangeBorder,
    RiskLevel.low => AppColors.riskGreenBorder,
    RiskLevel.high => AppColors.riskRedBorder,
  };

  Color get _accent => switch (metric.level) {
    RiskLevel.moderate => AppColors.riskOrangeStart,
    RiskLevel.low => AppColors.riskGreenStart,
    RiskLevel.high => AppColors.riskRedStart,
  };

  Color get _gradientEnd => switch (metric.level) {
    RiskLevel.moderate => AppColors.riskOrangeEnd,
    RiskLevel.low => AppColors.riskGreenEnd,
    RiskLevel.high => AppColors.riskRedEnd,
  };

  static final BorderRadius _radius = BorderRadius.circular(12);

  /// diagonal tint, brightest at the top left and fading into the right edge
  Gradient get _fill => LinearGradient(
    begin: const Alignment(-1, -0.6),
    end: const Alignment(1, 0.6),
    colors: [
      Color.alphaBlend(_accent.withValues(alpha: 0.4), AppColors.black),
      Color.alphaBlend(
        _gradientEnd.withValues(alpha: 0.22),
        AppColors.black,
      ),
    ],
  );

  /// sinks the bottom left corner into the same darkness as the right edge
  Gradient get _cornerShade => LinearGradient(
    begin: Alignment.bottomLeft,
    end: const Alignment(0.35, -1),
    colors: [
      AppColors.black.withValues(alpha: 0.8),
      AppColors.black.withValues(alpha: 0),
    ],
    stops: const [0, 0.6],
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        borderRadius: _radius,
        border: Border.all(width: 1, color: _border),
        gradient: _fill,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: _radius,
          gradient: _cornerShade,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            children: [
              _sealIcon(),
              const Gap(14),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      metric.title,
                      style: AppTypography.openSansBold.copyWith(
                        fontSize: 14,
                        height: 1.2,
                        letterSpacing: 0,
                        color: AppColors.white,
                      ),
                    ),
                    const Gap(3),
                    Text(
                      metric.range,
                      style: AppTypography.openSansRegular.copyWith(
                        fontSize: 11,
                        height: 1.2,
                        color: AppColors.greyText.withValues(alpha: 0.75),
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(10),
              Text(
                metric.value,
                style: AppTypography.orbitronBold.copyWith(
                  fontSize: 32,
                  height: 1,
                  letterSpacing: 0,
                  color: _accent,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sealIcon() {
    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: AppColors.white.withValues(alpha: 0.08),
      ),
      child: ShaderMask(
        blendMode: BlendMode.srcIn,
        shaderCallback: (rect) => LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color.lerp(_accent, AppColors.white, 0.35)!, _accent],
        ).createShader(rect),
        child: SvgPicture.asset(IconManager.sealCheck, width: 26, height: 26),
      ),
    );
  }
}
