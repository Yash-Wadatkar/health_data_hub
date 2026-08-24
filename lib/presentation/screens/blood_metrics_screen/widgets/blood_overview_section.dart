import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/constants/image_manager.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/presentation/ui/component/glow_dot.dart';
import 'package:health_data_hub/presentation/ui/component/hologram_stage.dart';

class BloodOverviewSection extends StatelessWidget {
  const BloodOverviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return HologramStage(
      figureBottom: 296,
      children: [
        Positioned(
          left: 27,
          top: 82,
          child: Image.asset(ImageManager.redBloodCells, width: 348),
        ),
        _whiteCell(left: 158, top: 59, size: 41),
        _whiteCell(left: 72, top: 103, size: 14),
        _whiteCell(left: 104, top: 121, size: 22),
        _whiteCell(left: 208, top: 125, size: 20),
        _whiteCell(left: 298, top: 146, size: 49),
        _whiteCell(left: 258, top: 222, size: 45),
        Positioned(
          left: 12,
          top: 40,
          child: _bloodCallout(
            label: "Red Blood Cell (RBC)\nCount",
            value: "4.8",
            unit: " million/µL",
            width: 124,
          ),
        ),
        Positioned(
          left: 268,
          top: 37,
          child: _bloodCallout(
            label: "Blood Oxygen\nSaturation (Sp02)",
            value: "98%",
            width: 122,
            valueFontSize: 15,
            valueGlowColor: AppColors.negative,
          ),
        ),
        Positioned(
          left: 132,
          top: 161,
          child: _bloodCallout(
            label: "White Blood Cell\n(WBC) Count",
            value: "6,500",
            unit: " /µL",
            width: 130,
          ),
        ),
        const Positioned(
          left: 118,
          top: 59,
          child: GlowDot(color: AppColors.white, size: 36),
        ),
        const Positioned(
          left: 250,
          top: 65,
          child: GlowDot(color: AppColors.white, size: 36),
        ),
        const Positioned(
          left: 238,
          top: 207,
          child: GlowDot(color: AppColors.white, size: 36),
        ),
      ],
    );
  }

  Widget _whiteCell({
    required double left,
    required double top,
    required double size,
  }) {
    return Positioned(
      left: left,
      top: top,
      child: Image.asset(ImageManager.whiteBloodCells, height: size),
    );
  }

  Widget _bloodCallout({
    required String label,
    required String value,
    required double width,
    String unit = "",
    double valueFontSize = 13.5,
    Color? valueGlowColor,
  }) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: ShapeDecoration(
        color: AppColors.black.withValues(alpha: 0.35),
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: AppColors.white.withValues(alpha: 0.85),
            width: 0.8,
          ),
          borderRadius: BorderRadius.circular(9),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTypography.spaceGroteskRegular.copyWith(
              fontSize: 9.5,
              height: 1.3,
              color: AppColors.white,
            ),
          ),
          const Gap(4),
          Container(
            decoration: valueGlowColor == null
                ? null
                : BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: valueGlowColor.withValues(alpha: 0.65),
                        blurRadius: 16,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
            child: Text.rich(
              TextSpan(
                text: value,
                style: AppTypography.spaceGroteskBold.copyWith(
                  fontSize: valueFontSize,
                  height: 1,
                  color: AppColors.white,
                ),
                children: [
                  if (unit.isNotEmpty)
                    TextSpan(
                      text: unit,
                      style: AppTypography.spaceGroteskRegular.copyWith(
                        fontSize: 10.5,
                        height: 1,
                        color: AppColors.white,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
