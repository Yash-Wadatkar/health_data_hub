import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/di/injection.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/presentation/screens/blood_metrics_screen/widgets/blood_health_overview_section.dart';
import 'package:health_data_hub/presentation/screens/blood_metrics_screen/widgets/blood_overview_section.dart';
import 'package:health_data_hub/presentation/screens/blood_metrics_screen/widgets/blood_quality_section.dart';
import 'package:health_data_hub/presentation/screens/blood_metrics_screen/widgets/blood_recommendations_section.dart';
import 'package:health_data_hub/presentation/screens/blood_metrics_screen/widgets/blood_vitals_cards.dart';
import 'package:health_data_hub/presentation/screens/health_profile_screen/cubit/health_profile_cubit.dart';
import 'package:health_data_hub/presentation/screens/health_profile_screen/widgets/health_profile_background.dart';
import 'package:health_data_hub/presentation/ui/component/profile_app_bar.dart';
import 'package:health_data_hub/presentation/ui/component/profile_tab_switch.dart';

class BloodMetricsScreen extends StatelessWidget {
  const BloodMetricsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HealthProfileTab selectedTab =
        getIt<HealthProfileCubit>().state.selectedTab;

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const HealthProfileBackground(),
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: HealthProfileWash(tint: AppColors.backgroundBlue),
          ),
          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const Gap(12),
                  ProfileAppBar(
                    tab: selectedTab,
                    onBack: () => Navigator.of(context).pop(),
                  ),
                  const Gap(17),
                  ProfileTabSwitch(
                    selectedTab: selectedTab,
                    onTabSelected: (tab) => _openProfileTab(context, tab),
                  ),
                  const Gap(16),
                  const BloodOverviewSection(),
                  const Gap(26),
                  const BloodVitalsCards(),
                  const Gap(40),
                  const BloodQualitySection(),
                  const Gap(34),
                  const BloodHealthOverviewSection(),
                  const Gap(26),
                  const BloodRecommendationsSection(),
                  const Gap(40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// switching tabs belongs to the profile screen, so the drill down unwinds
  void _openProfileTab(BuildContext context, HealthProfileTab tab) {
    getIt<HealthProfileCubit>().selectTab(tab);
    Navigator.of(context).popUntil((route) => route.isFirst);
  }
}
