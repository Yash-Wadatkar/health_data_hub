import 'package:flutter/material.dart';
import 'package:health_data_hub/core/theme/foundations/borders/gradient_border.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';

class GeneMarkerChip extends StatelessWidget {
  const GeneMarkerChip({
    required this.title,
    required this.subtitle,
    this.width,
    this.muted = false,
    this.green = false,
    super.key,
  });

  final String title;
  final String subtitle;
  final double? width;
  final bool muted;
  final bool green;

  @override
  Widget build(BuildContext context) {
    return muted ? _mutedChip() : _highlightedChip();
  }

  Widget _highlightedChip() {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: ShapeDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.geneChipFillTop,
            AppColors.geneChipFillBottom.withValues(alpha: 0.45),
            AppColors.geneChipFillBottom.withValues(alpha: 0.08),
          ],
          stops: const [0, 0.5, 1],
        ),
        shape: GradientBorder(
          side: const BorderSide(width: 1.6),
          borderRadius: BorderRadius.circular(14),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: green
                ? const [
                    AppColors.geneChipGreenBorderLight,
                    AppColors.geneChipGreenBorderDark,
                  ]
                : const [
                    AppColors.geneChipTealBorderLight,
                    AppColors.geneChipTealBorderDark,
                  ],
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: AppTypography.exo2SemiBold.copyWith(
              fontSize: 16,
              height: 1.2,
              color: AppColors.white,
            ),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              subtitle,
              style: AppTypography.spaceGroteskBold.copyWith(
                fontSize: 9.5,
                height: 1.25,
                color: AppColors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mutedChip() {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.geneMutedChipFill.withValues(alpha: 0.8),
        border: Border.all(
          width: 0.6,
          color: AppColors.geneMutedChipBorder.withValues(alpha: 0.8),
        ),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: AppTypography.spaceGroteskBold.copyWith(
              fontSize: 8,
              height: 1.2,
              color: AppColors.white,
            ),
          ),
          Text(
            subtitle,
            style: AppTypography.spaceGroteskRegular.copyWith(
              fontSize: 4,
              height: 1.2,
              color: AppColors.greyText,
            ),
          ),
        ],
      ),
    );
  }
}
