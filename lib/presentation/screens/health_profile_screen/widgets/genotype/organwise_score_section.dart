import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/data/organwise_scores_data.dart';
import 'package:health_data_hub/models/health_marker.dart';
import 'package:health_data_hub/presentation/ui/component/marker_chip_grid.dart';

class OrganwiseScoreSection extends StatelessWidget {
  const OrganwiseScoreSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "SLC6A4 Organwise  Score",
            style: AppTypography.orbitronSemiBold.copyWith(
              fontSize: 18,
              height: 1.2,
              color: AppColors.white,
            ),
          ),
          const Gap(18),
          _heading("Strengths :", AppColors.positive),
          const Gap(10),
          _markerGrid(organwiseStrengths, isStrength: true),
          const Gap(36),
          _heading("Weakness :", AppColors.negative),
          const Gap(10),
          _markerGrid(organwiseWeaknesses, isStrength: false),
        ],
      ),
    );
  }

  Widget _heading(String label, Color color) {
    return Text(
      label,
      style: AppTypography.exo2SemiBold.copyWith(
        fontSize: 14,
        height: 1.2,
        color: color,
      ),
    );
  }

  Widget _markerGrid(List<HealthMarker> markers, {required bool isStrength}) {
    return Padding(
      padding: const EdgeInsets.only(right: 28),
      child: MarkerChipGrid(
        markers: markers,
        isStrength: isStrength,
        spacing: 6,
        runSpacing: 7,
      ),
    );
  }
}
