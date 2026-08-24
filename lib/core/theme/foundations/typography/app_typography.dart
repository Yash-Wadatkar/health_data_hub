import 'package:flutter/painting.dart' show FontWeight, TextStyle;

/// Font families registered in pubspec.yaml.
abstract final class AppFontFamily {
  static const String inter = 'Inter';
  static const String orbitron = 'Orbitron';
  static const String exo2 = 'Exo 2';
  static const String openSans = 'Open Sans';
  static const String spaceGrotesk = 'Space Grotesk';
  static const String spaceMono = 'Space Mono';
}


abstract final class AppTypography {

  static const double _openSansBodyTracking = -0.14;
  static const double _openSansHeadingTracking = -0.16;
  static const double _spaceMonoTracking = -0.1;

  static const double _openSansLineHeight = 1.4;
  static const double _displayLineHeight = 1.6;
  static const double _solidLineHeight = 1;

  static const TextStyle interRegular = TextStyle(
    fontFamily: AppFontFamily.inter,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle interBold = TextStyle(
    fontFamily: AppFontFamily.inter,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle orbitronRegular = TextStyle(
    fontFamily: AppFontFamily.orbitron,
    fontWeight: FontWeight.w400,
    height: _displayLineHeight,
  );

  static const TextStyle orbitronSemiBold = TextStyle(
    fontFamily: AppFontFamily.orbitron,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle orbitronBold = TextStyle(
    fontFamily: AppFontFamily.orbitron,
    fontWeight: FontWeight.w700,
    height: _displayLineHeight,
  );

  static const TextStyle exo2Regular = TextStyle(
    fontFamily: AppFontFamily.exo2,
    fontWeight: FontWeight.w400,
    height: _solidLineHeight,
  );

  static const TextStyle exo2Medium = TextStyle(
    fontFamily: AppFontFamily.exo2,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle exo2SemiBold = TextStyle(
    fontFamily: AppFontFamily.exo2,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle exo2Bold = TextStyle(
    fontFamily: AppFontFamily.exo2,
    fontWeight: FontWeight.w700,
    height: _solidLineHeight,
  );

  static const TextStyle openSansRegular = TextStyle(
    fontFamily: AppFontFamily.openSans,
    fontWeight: FontWeight.w400,
    height: _openSansLineHeight,
    letterSpacing: _openSansBodyTracking,
  );

  static const TextStyle openSansSemiBold = TextStyle(
    fontFamily: AppFontFamily.openSans,
    fontWeight: FontWeight.w600,
    height: _openSansLineHeight,
    letterSpacing: _openSansHeadingTracking,
  );

  static const TextStyle openSansBold = TextStyle(
    fontFamily: AppFontFamily.openSans,
    fontWeight: FontWeight.w700,
    height: _openSansLineHeight,
    letterSpacing: _openSansBodyTracking,
  );

  static const TextStyle spaceGroteskRegular = TextStyle(
    fontFamily: AppFontFamily.spaceGrotesk,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle spaceGroteskBold = TextStyle(
    fontFamily: AppFontFamily.spaceGrotesk,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle spaceMonoBold = TextStyle(
    fontFamily: AppFontFamily.spaceMono,
    fontWeight: FontWeight.w700,
    height: _openSansLineHeight,
    letterSpacing: _spaceMonoTracking,
  );
}
