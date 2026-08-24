import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/presentation/ui/component/glow_card.dart';
import 'package:health_data_hub/models/health_marker.dart';
import 'package:health_data_hub/presentation/ui/component/marker_chip_grid.dart';

class RecommendationCard extends StatelessWidget {
  const RecommendationCard({
    required this.title,
    required this.recommendations,
    required this.strengths,
    required this.weaknesses,
    this.description,
    this.bodyStyle,
    super.key,
  });

  final String title;
  final String? description;
  final List<String> recommendations;
  final List<HealthMarker> strengths;
  final List<HealthMarker> weaknesses;
  final TextStyle? bodyStyle;

  @override
  Widget build(BuildContext context) {
    final String? description = this.description;

    return GlowCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              title,
              style: AppTypography.exo2Bold.copyWith(
                fontSize: 22,
                height: 1.3,
                color: AppColors.white,
              ),
            ),
          ),
          const Gap(4),
          if (description != null) Text(description, style: _bodyStyle),
          for (final String recommendation in recommendations)
            Padding(
              padding: const EdgeInsets.only(left: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("•  ", style: _bodyStyle),
                  Expanded(child: Text(recommendation, style: _bodyStyle)),
                ],
              ),
            ),
          const Gap(4),
          _sectionHeading("Strengths :"),
          const Gap(12),
          _markerGrid(strengths, isStrength: true),
          const Gap(22),
          _sectionHeading("Weakness :"),
          const Gap(12),
          _markerGrid(weaknesses, isStrength: false),
        ],
      ),
    );
  }

  TextStyle get _bodyStyle =>
      bodyStyle ??
      AppTypography.openSansBold.copyWith(
        fontSize: 11,
        height: 2.7,
        letterSpacing: 0,
        color: AppColors.white,
      );

  Widget _sectionHeading(String label) {
    return Text(
      label,
      style: AppTypography.exo2Bold.copyWith(
        fontSize: 24,
        height: 1.2,
        color: AppColors.white,
      ),
    );
  }

  Widget _markerGrid(List<HealthMarker> markers, {required bool isStrength}) {
    return Padding(
      padding: const EdgeInsets.only(right: 30),
      child: MarkerChipGrid(markers: markers, isStrength: isStrength),
    );
  }
}
