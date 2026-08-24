import 'package:flutter/material.dart';
import 'package:health_data_hub/core/constants/image_manager.dart';
import 'package:health_data_hub/presentation/screens/health_profile_screen/cubit/health_profile_cubit.dart';

class ProfileTabIcon extends StatelessWidget {
  const ProfileTabIcon({required this.tab, super.key});

  static const double _size = 36;
  static const double _geneOverflow = 44;

  final HealthProfileTab tab;

  @override
  Widget build(BuildContext context) {
    return switch (tab) {
      HealthProfileTab.genotype => const SizedBox(
        width: _size,
        height: _size,
        child: OverflowBox(
          maxWidth: _geneOverflow,
          maxHeight: _geneOverflow,
          child: Image(
            image: AssetImage(ImageManager.geneIcon),
            width: _geneOverflow,
            height: _geneOverflow,
          ),
        ),
      ),
      HealthProfileTab.phenotype => Image.asset(
        ImageManager.skeletonIcon,
        height: _size,
        width: _size,
      ),
    };
  }
}
