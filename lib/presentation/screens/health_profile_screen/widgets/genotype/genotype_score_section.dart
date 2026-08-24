import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/presentation/ui/component/glow_card.dart';
import 'package:health_data_hub/presentation/ui/component/strength_meter.dart';

class GenotypeScoreSection extends StatelessWidget {
  const GenotypeScoreSection({super.key});

  static const String _description =
      " Your SLC6A4 genotype score of 66% indicates a "
      "moderate efficiency in serotonin transport. This gene "
      "plays a vital role in regulating serotonin levels in the "
      "brain, influencing mood, emotional balance, and how "
      "you respond to stress.\n"
      "A moderate score suggests that while your serotonin "
      "system is functional, you may experience mild "
      "sensitivity to stress or fluctuating moods under "
      "challenging circumstances. Supporting your mental "
      "wellness through stress management techniques, "
      "mindfulness, and a balanced lifestyle can help "
      "optimize your serotonin function.";

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "SLC6A4\nGenotype Score",
          textAlign: TextAlign.center,
          style: AppTypography.orbitronSemiBold.copyWith(
            fontSize: 21,
            height: 1.35,
            color: AppColors.white,
          ),
        ),
        const Gap(16),

        /// genotype score meter
        const StrengthMeter(
          value: 0.66,
          valueLabel: "66%",
          size: 264,
          palette: StrengthMeterPalette.gold,
        ),

        /// gene description card
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: GlowCard(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "SLC6A4",
                  style: AppTypography.exo2Bold.copyWith(
                    fontSize: 26,
                    height: 1.2,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                  ),
                ),
                Text(
                  "(Serotonin Transporter Gene)",
                  style: AppTypography.exo2Regular.copyWith(
                    fontSize: 20,
                    height: 1.2,
                    color: AppColors.white,
                  ),
                ),
                const Gap(10),
                Text.rich(
                  TextSpan(
                    text: "Genotype Score: ",
                    style: AppTypography.exo2SemiBold.copyWith(
                      fontSize: 15,
                      color: AppColors.white,
                    ),
                    children: [
                      TextSpan(
                        text: "66%",
                        style: AppTypography.exo2Medium.copyWith(
                          fontSize: 18,
                          color: AppColors.genotypeScore,
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(8),
                Text(
                  _description,
                  style: AppTypography.openSansRegular.copyWith(
                    fontSize: 13,
                    height: 1.75,
                    color: AppColors.greyText,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
