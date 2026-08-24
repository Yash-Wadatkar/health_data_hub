import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:health_data_hub/core/constants/icon_manager.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/presentation/screens/health_profile_screen/cubit/health_profile_cubit.dart';
import 'package:health_data_hub/presentation/ui/component/profile_tab_icon.dart';

/// Header shared by the profile screen and every screen drilled down from it,
/// titled after the tab the viewer came in through.
class ProfileAppBar extends StatelessWidget {
  const ProfileAppBar({required this.tab, this.onBack, super.key});

  static const double iconSize = 32;

  final HealthProfileTab tab;

  /// omitted on the profile screen itself, where there is nothing to go back to
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 34),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(
            tab.label,
            style: AppTypography.exo2Medium.copyWith(
              fontSize: 17.31,
              color: AppColors.white,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onBack,
                child: SvgPicture.asset(
                  IconManager.arrowLeft,
                  height: iconSize,
                  width: iconSize,
                ),
              ),
              ProfileTabIcon(tab: tab),
            ],
          ),
        ],
      ),
    );
  }
}
