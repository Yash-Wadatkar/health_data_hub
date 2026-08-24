import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/di/injection.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/presentation/screens/health_profile_screen/cubit/health_profile_cubit.dart';
import 'package:health_data_hub/presentation/screens/health_profile_screen/views/genotype_view.dart';
import 'package:health_data_hub/presentation/screens/health_profile_screen/views/phenotype_view.dart';
import 'package:health_data_hub/presentation/screens/health_profile_screen/widgets/health_profile_background.dart';
import 'package:health_data_hub/presentation/ui/component/profile_app_bar.dart';
import 'package:health_data_hub/presentation/ui/component/profile_tab_switch.dart';

class HealthProfileScreen extends StatelessWidget {
  const HealthProfileScreen({super.key});

  static const double _headerHeight = 113;
  static const Duration _tabFadeDuration = Duration(milliseconds: 260);

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<HealthProfileCubit>(),
      child: Scaffold(
        backgroundColor: AppColors.backgroundDark,
        body: Stack(
          fit: StackFit.expand,
          children: [
            const HealthProfileBackground(),
            BlocBuilder<HealthProfileCubit, HealthProfileState>(
              buildWhen: (p, c) => p.selectedTab != c.selectedTab,
              builder: (context, state) {
                return CustomScrollView(
                  slivers: [
                    /// appbar + tab switch, hides on scroll down
                    SliverAppBar(
                      floating: true,
                      snap: true,
                      automaticallyImplyLeading: false,
                      backgroundColor: Colors.transparent,
                      surfaceTintColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      elevation: 0,
                      scrolledUnderElevation: 0,
                      toolbarHeight: _headerHeight,
                      flexibleSpace: Stack(
                        fit: StackFit.expand,
                        children: [
                          const ClipRect(
                            child: OverflowBox(
                              alignment: Alignment.topCenter,
                              minHeight: HealthProfileWash.height,
                              maxHeight: HealthProfileWash.height,
                              child: HealthProfileWash(),
                            ),
                          ),
                          SafeArea(
                            bottom: false,
                            child: Column(
                              children: [
                                const Gap(12),
                                ProfileAppBar(tab: state.selectedTab),
                                const Gap(17),
                                ProfileTabSwitch(
                                  selectedTab: state.selectedTab,
                                  onTabSelected: context
                                      .read<HealthProfileCubit>()
                                      .selectTab,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// selected tab content
                    SliverToBoxAdapter(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Positioned(
                            top:
                                -(MediaQuery.paddingOf(context).top +
                                    _headerHeight),
                            left: 0,
                            right: 0,
                            child: const HealthProfileWash(),
                          ),
                          AnimatedSwitcher(
                            duration: _tabFadeDuration,

                            /// only the incoming view takes part in layout, so
                            /// swapping tabs of different heights cannot jolt
                            /// the scroll position mid-fade
                            layoutBuilder: (current, _) =>
                                current ?? const SizedBox.shrink(),
                            child: switch (state.selectedTab) {
                              HealthProfileTab.genotype => const GenotypeView(
                                key: ValueKey(HealthProfileTab.genotype),
                              ),
                              HealthProfileTab.phenotype => const PhenotypeView(
                                key: ValueKey(HealthProfileTab.phenotype),
                              ),
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
