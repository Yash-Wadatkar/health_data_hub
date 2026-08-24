import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/constants/image_manager.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/presentation/screens/health_profile_screen/widgets/genotype/gene_marker_chip.dart';
import 'package:health_data_hub/presentation/ui/component/glow_marker.dart';
import 'package:health_data_hub/presentation/ui/component/hologram_stage.dart';
import 'package:health_data_hub/presentation/ui/component/section_title.dart';

class GeneToHealthOverview extends StatelessWidget {
  const GeneToHealthOverview({super.key});

  static const double _helixWidth = 192;
  static const double _helixHeight = 388;
  static const double _helixVisualOffset = 14;
  static const double _helixLeft =
      (HologramStage.width - _helixWidth) / 2 + _helixVisualOffset;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _title(),
        const Gap(20),
        _geneStage(),
      ],
    );
  }

  /// section title with dropdown button
  Widget _title() {
    return const SectionTitle("Gene-to-Health Overview");
  }

  /// dna helix with hologram disk and gene markers
  Widget _geneStage() {
    return HologramStage(
      figureBottom: _helixHeight,
      hover: 13,
      children: [
        Positioned(
          left: _helixLeft,
          top: 0,
          child: Image.asset(
            ImageManager.geneHelix,
            width: _helixWidth,
            height: _helixHeight,
          ),
        ),
        const Positioned(
          left: 254,
          top: 81,
          child: GeneMarkerChip(
            title: "OXTR",
            subtitle: "(Oxytocin Receptor Gene)",
            muted: true,
          ),
        ),
        _geneMarker(
          "DRD4",
          "(Dopamine\nReceptor D4)",
          left: 30,
          top: 102,
          dotShift: 22,
          dotSize: 72,
          overhang: 10,
        ),
        Positioned(left: 30, top: 174, child: _bloodOxygenBox()),
        _geneMarker(
          "COMT",
          "(Catechol-O-\nMethyltransferase)",
          left: 30,
          top: 248,
          dotShift: 17,
          dotSize: 72,
          overhang: 10,
        ),
        _geneMarker(
          "SLC6A4",
          "(Serotonin\nTransporter Gene)",
          left: 296,
          top: 206,
          width: 102,
          green: true,
          side: GlowMarkerSide.left,
          overhang: 16,
          dotShift: 8,
        ),
        const Positioned(
          left: 112,
          top: 362,
          child: GeneMarkerChip(
            title: "OXTR",
            subtitle: "(Oxytocin Receptor Gene)",
            muted: true,
          ),
        ),
      ],
    );
  }

  /// gene marker (chip + glow dot)
  Widget _geneMarker(
    String title,
    String subtitle, {
    required double left,
    required double top,
    required double dotShift,
    double width = 94,
    bool green = false,
    GlowMarkerSide side = GlowMarkerSide.right,
    double overhang = 6,
    double dotSize = 40,
  }) {
    return Positioned(
      left: left,
      top: top,
      child: GlowMarker(
        color: AppColors.positive,
        side: side,
        overhang: overhang,
        dotAlignment: 1,
        dotShift: dotShift,
        dotSize: dotSize,
        child: GeneMarkerChip(
          title: title,
          subtitle: subtitle,
          width: width,
          green: green,
        ),
      ),
    );
  }

  /// blood oxygen saturation box
  Widget _bloodOxygenBox() {
    return Container(
      width: 124,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.black.withValues(alpha: 0.75),
        border: Border.all(width: 1.5, color: AppColors.white),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Blood Oxygen\nSaturation (SpO2)",
            style: AppTypography.spaceGroteskBold.copyWith(
              fontSize: 11,
              height: 1.2,
              color: AppColors.white,
            ),
          ),
          const Gap(4),
          Text(
            "98%",
            style: AppTypography.exo2Regular.copyWith(
              fontSize: 24,
              height: 1,
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }
}
