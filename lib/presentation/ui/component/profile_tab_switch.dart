import 'package:flutter/material.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/presentation/screens/health_profile_screen/cubit/health_profile_cubit.dart';

/// Genotype / Phenotype switch. The selected pill slides between the two
/// halves rather than blinking across, so the tab change reads as one motion.
class ProfileTabSwitch extends StatelessWidget {
  const ProfileTabSwitch({
    required this.selectedTab,
    required this.onTabSelected,
    super.key,
  });

  static const Duration _slideDuration = Duration(milliseconds: 280);
  static const double _radius = 100;

  final HealthProfileTab selectedTab;
  final ValueChanged<HealthProfileTab> onTabSelected;

  /// -1 parks the pill on the first tab, 1 on the last
  double get _pillAlignmentX {
    const List<HealthProfileTab> tabs = HealthProfileTab.values;
    return -1 + 2 * selectedTab.index / (tabs.length - 1);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 42),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 5),
        decoration: BoxDecoration(
          color: AppColors.black,
          borderRadius: BorderRadius.circular(_radius),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: AnimatedAlign(
                alignment: Alignment(_pillAlignmentX, 0),
                duration: _slideDuration,
                curve: Curves.easeOutCubic,
                child: FractionallySizedBox(
                  widthFactor: 1 / HealthProfileTab.values.length,

                  /// without this the undecorated box collapses to zero height
                  heightFactor: 1,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.greyBox,
                      borderRadius: BorderRadius.circular(_radius),
                    ),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                for (final HealthProfileTab tab in HealthProfileTab.values)
                  Expanded(child: _tabItem(tab)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabItem(HealthProfileTab tab) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: tab == selectedTab ? null : () => onTabSelected(tab),
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Text(
          tab.label,
          style: AppTypography.exo2Regular.copyWith(
            fontSize: 16,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }
}
