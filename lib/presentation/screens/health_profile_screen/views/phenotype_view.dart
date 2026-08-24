import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/constants/image_manager.dart';
import 'package:health_data_hub/core/theme/foundations/borders/gradient_border.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/gradients/elliptical_gradient_transform.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/data/health_markers_data.dart';
import 'package:health_data_hub/data/phenotype_data.dart';
import 'package:health_data_hub/presentation/ui/component/recommendation_card.dart';
import 'package:health_data_hub/presentation/ui/charts/glow_line_chart.dart';
import 'package:health_data_hub/presentation/ui/component/glow_marker.dart';
import 'package:health_data_hub/presentation/ui/component/hologram_stage.dart';
import 'package:health_data_hub/presentation/ui/component/section_title.dart';
import 'package:health_data_hub/presentation/ui/component/strength_meter.dart';

class PhenotypeView extends StatelessWidget {
  const PhenotypeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(28),

        /// health condition text
        _healthConditionOverviewText(),
        Gap(7),

        /// human anantomy image with hologram disk
        _humanAnatomyView(),
        Gap(40),

        /// neurotransmitter toggle
        _neurotransmitterToggle(),
        Gap(22),

        /// dopamine level chart
        _dopamineLevelChart(),
        Gap(14),

        /// about hyperprolactinemia
        _aboutHyperprolactinemia(),
        Gap(10),
        Text(
          "Immune system strength",
          style: AppTypography.orbitronBold.copyWith(
            fontSize: 20,
            color: AppColors.white,
          ),
        ),
        Gap(21),

        /// immune system strength meter
        const StrengthMeter(value: 0.3, valueLabel: "30%", size: 264),

        /// immune system recommendation
        _immuneRecommendation(),
        Gap(40),
      ],
    );
  }

  /// health condition overview text
  Widget _healthConditionOverviewText() {
    return const SectionTitle("Health Conditions Overview");
  }

  /// human anatomy view
  Widget _humanAnatomyView() {
    const double bodyHeight = 345;
    const double bodyWidth = 234;
    const double bodyLeft = (HologramStage.width - bodyWidth) / 2;

    return HologramStage(
      figureBottom: 329,
      children: [
        Positioned(
          left: bodyLeft,
          top: 0,
          child: Image.asset(
            ImageManager.humanAnatomy,
            height: bodyHeight,
            width: bodyWidth,
          ),
        ),
        _conditionMarker(
          "Chronics Lungs Problem",
          isProblem: true,
          left: 68,
          top: 59,
        ),
        _conditionMarker("Knee Problem", isProblem: true, left: 64, top: 200),
        _conditionMarker(
          "Recovery slight pain in the left side neck.",
          isProblem: false,
          left: 246,
          top: 0,
        ),
      ],
    );
  }

  /// condition marker (information box + glow dot)
  Widget _conditionMarker(
    String information, {
    required bool isProblem,
    required double left,
    required double top,
  }) {
    return Positioned(
      left: left,
      top: top,
      child: GlowMarker(
        color: isProblem
            ? AppColors.negative
            : AppColors.positive,
        side: isProblem ? GlowMarkerSide.right : GlowMarkerSide.left,
        dotAlignment: isProblem ? 0 : 1,
        child: _informationBox(information, isProblem: isProblem),
      ),
    );
  }

  /// information box
  Widget _informationBox(String information, {required bool isProblem}) {
    final Color color = isProblem
        ? AppColors.negative
        : AppColors.positive;

    return Container(
      width: isProblem ? 103 : 126,
      padding: isProblem
          ? const EdgeInsets.symmetric(horizontal: 10, vertical: 4)
          : const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isProblem ? null : AppColors.black.withValues(alpha: 0.35),
        border: BoxBorder.all(width: 1, color: color),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            information,
            style: AppTypography.spaceGroteskBold.copyWith(
              fontSize: isProblem ? 10 : 12,
              height: isProblem ? null : 1.3,
              color: isProblem ? AppColors.greyText : AppColors.white,
            ),
          ),
          if (!isProblem) ...[
            const Gap(4),
            Text(
              "View in Details →",
              style: AppTypography.spaceMonoBold.copyWith(
                fontSize: 8,
                color: color,
              ),
            ),
          ],
        ],
      ),
    );
  }

}

/// NEUROTRANSMITTER TOGGLE
Widget _neurotransmitterToggle() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 72),
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: ShapeDecoration(
        shape: GradientBorder(
          side: const BorderSide(width: 0.8),
          borderRadius: BorderRadius.circular(22),
          gradient: RadialGradient(
            center: Alignment.topLeft,
            radius: 0.8,
            transform: const EllipticalGradientTransform(),
            colors: [
              AppColors.toggleBorder,
              AppColors.toggleBorder.withValues(alpha: 0.85),
              AppColors.white.withValues(alpha: 0.22),
              AppColors.white.withValues(alpha: 0.18),
            ],
            stops: const [0, 0.55, 0.85, 1],
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(child: _neurotransmitterItem("Dopamine", isSelected: false)),
          Expanded(child: _neurotransmitterItem("Serotonin", isSelected: true)),
        ],
      ),
    ),
  );
}

Widget _neurotransmitterItem(String label, {required bool isSelected}) {
  return Container(
    alignment: Alignment.center,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30),
      gradient: isSelected
          ? const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.toggleFillLight,
                AppColors.toggleFillDark,
              ],
            )
          : null,
      boxShadow: isSelected
          ? [
              BoxShadow(
                color: AppColors.toggleFillLight.withValues(alpha: 0.35),
                blurRadius: 18,
                spreadRadius: -2,
              ),
            ]
          : null,
    ),
    child: Text(
      label,
      style: AppTypography.exo2Bold.copyWith(
        fontSize: 12,
        color: isSelected
            ? AppColors.toggleSelectedText
            : AppColors.toggleUnselectedText,
      ),
    ),
  );
}

/// DOPAMINE LEVEL CHART
Widget _dopamineLevelChart() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12),
    child: Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(10, 20, 14, 40),
      decoration: ShapeDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.black.withValues(alpha: 0),
            AppColors.black.withValues(alpha: 0.8),
          ],
        ),
        shape: _greenGradientBorder(radius: 16),
      ),
      child: Column(
        children: [
          Text(
            "Dopamine Levels During Physical Activity",
            style: AppTypography.orbitronBold.copyWith(
              fontSize: 11,
              height: 1,
              fontWeight: FontWeight.w800,
              color: AppColors.white,
            ),
          ),
          const Gap(11),
          Row(
            children: [
              RotatedBox(
                quarterTurns: 3,
                child: Text(
                  "Meditation Stats",
                  style: AppTypography.orbitronBold.copyWith(
                    fontSize: 14,
                    height: 1,
                    color: AppColors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const Gap(10),
              Expanded(
                child: Stack(
                  children: [
                    GlowLineChart(
                      points: dopamineLevels,
                      xAxis: const ChartAxis(min: 0, max: 128, interval: 20),
                      yAxis: const ChartAxis(min: 50, max: 105, interval: 10),
                      plotHeight: 185,
                      referenceY: dopamineLevels.first.y,
                      lineGradient: const LinearGradient(
                        colors: [
                          AppColors.chartWarmUp,
                          AppColors.chartWarmUp,
                          AppColors.chartRecovery,
                          AppColors.negative,
                          AppColors.negative,
                        ],
                        stops: [0, 0.08, 0.62, 0.84, 1],
                      ),
                      labelStyle: AppTypography.interRegular.copyWith(
                        fontSize: 10,
                        height: 1.2,
                        color: AppColors.greyText,
                      ),
                    ),
                    Positioned(right: 6, top: 10, child: _chartLegend()),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget _chartLegend() {
  return Container(
    width: 69,
    height: 36,
    padding: const EdgeInsets.only(left: 11, top: 7.5),
    decoration: BoxDecoration(
      color: AppColors.chartLegendFill.withValues(alpha: 0.45),
      borderRadius: BorderRadius.circular(4),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _legendItem("Warm Up Phase", AppColors.chartWarmUp),
        const Gap(4),
        _legendItem("Peak Activity", AppColors.negative),
        const Gap(4),
        _legendItem("Recovery Phase", AppColors.chartRecovery),
      ],
    ),
  );
}

Widget _legendItem(String label, Color color) {
  return Row(
    children: [
      Container(
        width: 5,
        height: 5,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [color, AppColors.white],
            stops: const [0.05, 0.95],
          ),
          boxShadow: [
            BoxShadow(color: color.withValues(alpha: 0.8), blurRadius: 5),
          ],
        ),
      ),
      const Gap(3),
      Text(
        label,
        style: AppTypography.interBold.copyWith(
          fontSize: 4.5,
          height: 1,
          color: AppColors.white,
        ),
      ),
    ],
  );
}

/// ABOUT HYPERPROLACTINEMIA
Widget _aboutHyperprolactinemia() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 152, child: _hyperprolactinemiaScoreCard()),
        const Expanded(flex: 12, child: SizedBox.shrink()),
        Expanded(
          flex: 214,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "ABOUT Hyperprolactinemia",
                style: AppTypography.openSansSemiBold.copyWith(
                  fontSize: 16,
                  height: 1.1,
                  color: AppColors.white,
                ),
              ),
              const Gap(11),
              Text(
                "This condition is characterized by abnormally high "
                "levels of prolactin in the blood, which can result "
                "from various factors, including dopamine dysfunction, "
                "certain medications, or tumors of the pituitary gland "
                "(prolactinomas).",
                style: AppTypography.openSansRegular.copyWith(
                  fontSize: 13,
                  height: 1.6,
                  color: AppColors.aboutBodyText,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

Widget _hyperprolactinemiaScoreCard() {
  return AspectRatio(
    aspectRatio: 152 / 136,
    child: Container(
      padding: const EdgeInsets.fromLTRB(9, 9, 9, 8),
      decoration: ShapeDecoration(
        shape: GradientBorder(
          side: const BorderSide(width: 1),
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            begin: Alignment.bottomRight,
            end: Alignment.topLeft,
            colors: [
              AppColors.black.withValues(alpha: 0),
              AppColors.scoreCardBorderLight,
            ],
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Hyperprolactinemia Score",
            style: AppTypography.spaceGroteskBold.copyWith(
              fontSize: 9.5,
              height: 1.1,
              color: AppColors.white,
            ),
          ),
          const Gap(2),
          Text(
            "From all projects",
            style: AppTypography.spaceGroteskRegular.copyWith(
              fontSize: 6.5,
              height: 1.1,
              color: AppColors.scoreCaption,
            ),
          ),
          Expanded(
            child: ClipRect(
              child: Image.asset(
                ImageManager.hyperprolactinemiaChart,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const Gap(4),
          _hyperprolactinemiaScoreBox(),
        ],
      ),
    ),
  );
}

Widget _hyperprolactinemiaScoreBox() {
  return Container(
    width: double.infinity,
    height: 32,
    decoration: BoxDecoration(
      color: AppColors.scoreBox,
      borderRadius: BorderRadius.circular(9),
    ),
    child: Stack(
      alignment: Alignment.center,
      children: [
        Positioned(left: 8, top: 8, child: _scoreBoundLabel("0%")),
        Positioned(right: 8, top: 8, child: _scoreBoundLabel("100%")),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "95%",
              style: AppTypography.exo2Regular.copyWith(
                fontSize: 23,
                height: 1,
                color: AppColors.white,
              ),
            ),
            Text(
              "Based on Hormone",
              style: AppTypography.spaceGroteskRegular.copyWith(
                fontSize: 5.5,
                height: 1.1,
                color: AppColors.scoreCaption,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget _scoreBoundLabel(String label) {
  return Text(
    label,
    style: AppTypography.spaceGroteskRegular.copyWith(
      fontSize: 6.5,
      height: 1.1,
      color: AppColors.scoreCaption,
    ),
  );
}

/// IMMUNE SYSTEM RECOMMENDATION
Widget _immuneRecommendation() {
  return const Padding(
    padding: EdgeInsets.symmetric(horizontal: 12),
    child: RecommendationCard(
      title: "Immune System Recommendation:",
      description:
          "Maintaining a strong immune system is essential for\n"
          "overall health and protection against illness.\n"
          "We recommend:",
      recommendations: [
        "Eating a balanced diet rich in fruits, vegetables, and proteins.",
        "Staying hydrated and getting enough sleep (7–8\nhours).",
        "Regular exercise to boost immunity and reduce stress.",
      ],
      strengths: sampleHealthMarkers,
      weaknesses: sampleHealthMarkers,
    ),
  );
}

GradientBorder _greenGradientBorder({required double radius}) {
  return GradientBorder(
    side: const BorderSide(width: 0.5),
    borderRadius: BorderRadius.circular(radius),
    gradient: const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [AppColors.toggleBorder, AppColors.white],
    ),
  );
}
