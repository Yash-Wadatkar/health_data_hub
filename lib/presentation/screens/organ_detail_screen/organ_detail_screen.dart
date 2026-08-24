import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/di/injection.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/presentation/screens/health_profile_screen/cubit/health_profile_cubit.dart';
import 'package:health_data_hub/presentation/screens/health_profile_screen/widgets/health_profile_background.dart';
import 'package:health_data_hub/presentation/ui/component/profile_app_bar.dart';
import 'package:health_data_hub/models/organ_detail.dart';
import 'package:health_data_hub/presentation/screens/organ_detail_screen/widgets/organ_overview_section.dart';
import 'package:health_data_hub/presentation/screens/organ_detail_screen/widgets/risk_assessment_section.dart';
import 'package:health_data_hub/presentation/ui/component/recommendation_card.dart';
import 'package:health_data_hub/presentation/ui/component/section_title.dart';
import 'package:health_data_hub/presentation/ui/component/strength_meter.dart';

class OrganDetailScreen extends StatelessWidget {
  const OrganDetailScreen({required this.detail, super.key});

  /// top of the meter dial scale, the needle never travels past it
  static const double _dialMax = 0.8;

  final OrganDetail detail;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const HealthProfileBackground(),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: HealthProfileWash(tint: detail.wash),
          ),
          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const Gap(12),
                  _appBar(context),
                  const Gap(20),
                  SectionTitle(
                    "${detail.name} Conditions Overview",
                    fontSize: 20,
                    currentOrgan: detail.name,
                    replacesRoute: true,
                  ),
                  const Gap(4),

                  /// organ figure with markers and hologram disk
                  OrganOverviewSection(figure: detail.figure),
                  const Gap(30),

                  /// organ condition meter
                  _title("${detail.name} Condition"),
                  const Gap(18),
                  _conditionMeter(),
                  const Gap(8),

                  /// health recommendation with strengths and weakness
                  _recommendation(),
                  const Gap(28),

                  /// chronic disease risk assessment
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: RiskAssessmentSection(title: detail.riskTitle),
                  ),
                  const Gap(32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// titled after the profile tab the screen was opened from
  Widget _appBar(BuildContext context) {
    return ProfileAppBar(
      tab: getIt<HealthProfileCubit>().state.selectedTab,
      onBack: () => Navigator.of(context).pop(),
    );
  }

  Widget _title(String text) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: AppTypography.orbitronBold.copyWith(
        fontSize: 20,
        height: 1.2,
        fontWeight: FontWeight.bold,
        color: AppColors.white,
      ),
    );
  }

  /// condition meter animating up to its value on entry,
  /// the needle travels the dial scale so the reading rests inside it
  Widget _conditionMeter() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: detail.condition / _dialMax),
      duration: const Duration(milliseconds: 1100),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return StrengthMeter(
          value: value,
          valueLabel: "${(value * _dialMax * 100).round()}%",
          palette: detail.meterPalette,
          size: 264,
        );
      },
    );
  }

  Widget _recommendation() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: RecommendationCard(
        title: "${detail.name} Health Recommendation :",
        description: detail.description,
        recommendations: detail.recommendations,
        bodyStyle: AppTypography.openSansRegular.copyWith(
          fontSize: 11.5,
          height: 1.9,
          color: AppColors.white,
        ),
        strengths: detail.strengths,
        weaknesses: detail.weaknesses,
      ),
    );
  }
}
