import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/models/health_marker.dart';

class MarkerChipGrid extends StatelessWidget {
  const MarkerChipGrid({
    required this.markers,
    required this.isStrength,
    this.columns = 3,
    this.spacing = 12,
    this.runSpacing = 12,
    super.key,
  });

  final List<HealthMarker> markers;
  final bool isStrength;
  final int columns;
  final double spacing;
  final double runSpacing;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int i = 0; i < markers.length; i += columns)
          Padding(
            padding: EdgeInsets.only(top: i == 0 ? 0 : runSpacing),
            child: Row(
              children: [
                for (int j = i; j < i + columns; j++) ...[
                  if (j != i) Gap(spacing),
                  Expanded(
                    child: j < markers.length
                        ? _markerChip(markers[j], isStrength: isStrength)
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }

  Widget _markerChip(HealthMarker marker, {required bool isStrength}) {
    return Container(
      padding: const EdgeInsets.fromLTRB(11, 6, 6, 7),
      decoration: BoxDecoration(
        color: isStrength
            ? AppColors.strengthChipFill
            : AppColors.weaknessChipFill,
        border: Border.all(
          width: 1.3,
          color: isStrength
              ? AppColors.strengthChipBorder
              : AppColors.weaknessChipBorder,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            marker.value,
            style: AppTypography.exo2Bold.copyWith(
              fontSize: 13,
              height: 1.2,
              letterSpacing: 0,
              color: isStrength
                  ? AppColors.strengthChipBorder
                  : AppColors.weaknessValue,
            ),
          ),
          const Gap(2),
          Text(
            marker.label,
            style: AppTypography.spaceMonoBold.copyWith(
              fontSize: 9.5,
              height: 1.1,
              letterSpacing: 0,
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }
}
