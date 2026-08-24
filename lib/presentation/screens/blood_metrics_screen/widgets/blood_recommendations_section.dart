import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/data/blood_metrics_data.dart';
import 'package:health_data_hub/models/recommendation_group.dart';
import 'package:health_data_hub/presentation/ui/component/gradient_underline.dart';

class BloodRecommendationsSection extends StatelessWidget {
  const BloodRecommendationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Our Recommendations",
            style: AppTypography.orbitronSemiBold.copyWith(
              fontSize: 15,
              height: 1.2,
              color: AppColors.white,
            ),
          ),
          const Gap(8),
          const GradientUnderline(),
          const Gap(14),
          for (final RecommendationGroup group in bloodRecommendations) ...[
            Text(
              group.title,
              style: AppTypography.openSansBold.copyWith(
                fontSize: 12.5,
                height: 1.3,
                color: AppColors.white,
              ),
            ),
            const Gap(5),
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("•   ", style: _bodyStyle),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        text: group.lead,
                        style: _bodyStyle.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                        children: [
                          TextSpan(text: group.detail, style: _bodyStyle),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Gap(12),
          ],
        ],
      ),
    );
  }

  static final TextStyle _bodyStyle = AppTypography.openSansRegular.copyWith(
    fontSize: 11.5,
    height: 1.55,
    color: AppColors.greyText,
  );
}
