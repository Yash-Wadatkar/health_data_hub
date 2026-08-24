import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/presentation/ui/component/blood_quality_gauge.dart';

class BloodQualitySection extends StatelessWidget {
  const BloodQualitySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Overall Blood Quality",
          style: AppTypography.orbitronBold.copyWith(
            fontSize: 20,
            height: 1.2,
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
        ),
        const Gap(12),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 0.73),
          duration: const Duration(milliseconds: 1100),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return BloodQualityGauge(value: value);
          },
        ),
        const Gap(30),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "RANGES",
                style: AppTypography.orbitronBold.copyWith(
                  fontSize: 18,
                  height: 1.2,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
              const Gap(16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _rangeItem(
                      color: AppColors.statusOptimal,
                      title: "High (80% – 100%)",
                      description:
                          "You may naturally feel more motivated, focused, "
                          "and reward-driven.",
                    ),
                  ),
                  const Gap(18),
                  Expanded(
                    child: _rangeItem(
                      color: AppColors.statusModerate,
                      title: "Moderate (50% – 79%)",
                      description:
                          "You may benefit from lifestyle habits that help "
                          "boost and stabilize dopamine levels.",
                    ),
                  ),
                ],
              ),
              const Gap(14),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: _rangeItem(
                      color: AppColors.statusLow,
                      title: "Low (Below 50%)",
                      description:
                          "You may be prone to low motivation or mood dips; "
                          "consistent routines and dopamine-supportive habits "
                          "can help maintain balance.",
                    ),
                  ),
                  const Expanded(child: SizedBox.shrink()),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _rangeItem({
    required Color color,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 16,
          height: 16,
          margin: const EdgeInsets.only(top: 1),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.65),
                blurRadius: 12,
                spreadRadius: 2,
              ),
            ],
          ),
        ),
        const Gap(9),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTypography.openSansBold.copyWith(
                  fontSize: 12.5,
                  height: 1.2,
                  color: AppColors.white,
                ),
              ),
              const Gap(5),
              Text(
                description,
                style: AppTypography.openSansRegular.copyWith(
                  fontSize: 10,
                  height: 1.45,
                  color: AppColors.rangeDescription,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
