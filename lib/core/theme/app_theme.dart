import 'package:flutter/material.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';

abstract final class AppTheme {
  static ThemeData get dark => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    fontFamily: AppFontFamily.exo2,
    colorScheme: const ColorScheme.dark(
      surface: AppColors.backgroundDark,
      primary: AppColors.positive,
    ),
    splashFactory: InkRipple.splashFactory,

    /// screens paint their own chrome, so Material adds nothing on top
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
  );
}
