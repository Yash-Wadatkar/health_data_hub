import 'package:flutter/painting.dart';
import 'package:health_data_hub/core/constants/image_manager.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/data/health_markers_data.dart';
import 'package:health_data_hub/models/organ_detail.dart';
import 'package:health_data_hub/presentation/ui/component/strength_meter.dart';

abstract final class OrganDetails {
  static const OrganDetail heart = OrganDetail(
    name: "Heart",
    condition: 0.76,
    meterPalette: StrengthMeterPalette.green,
    wash: AppColors.backgroundGreen,
    figure: OrganFigure(
      image: ImageManager.heartLarge,
      width: 330,
      height: 330,
      top: 40,
      baseline: 338,
      hotspots: [
        OrganHotspot(left: 222, top: 76, tone: OrganTone.positive),
        OrganHotspot(left: 172, top: 92, tone: OrganTone.positive),
        OrganHotspot(left: 168, top: 248, tone: OrganTone.negative),
      ],
      callouts: [
        OrganCallout(
          text: "Recovery phase\nwith mild\ndiscomfort noted",
          link: "View in Details →",
          left: 252,
          top: 55,
          width: 132,
          fontSize: 12,
          tone: OrganTone.positive,
          padding: EdgeInsets.fromLTRB(12, 8, 10, 8),
          lineHeight: 1.35,
        ),
        OrganCallout(
          text: "Better Cardiac\nCondition than Past.",
          left: 70,
          top: 114,
          width: 134,
          fontSize: 11,
          tone: OrganTone.positive,
          shaded: true,
        ),
        OrganCallout(
          text: "Notice a minor\nblockage in the lower\n4 th chamber.",
          left: 66,
          top: 264,
          width: 134,
          fontSize: 10,
          tone: OrganTone.negative,
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        ),
      ],
    ),
    description:
        "Maintaining a healthy heart is essential for overall well-being "
        "and longevity.",
    recommendations: [
      "Eating a heart-friendly diet rich in fruits, vegetables, whole grains, and lean proteins.",
      "Reducing salt, sugar, and unhealthy fats to help manage blood pressure and cholesterol.",
      "Staying active with regular cardiovascular exercise, such as any concerns early.",
      "Managing stress through relaxation techniques and maintaining.",
    ],
    riskTitle: "Chronic Heart Disease Risk Assessment",
    strengths: sampleHealthMarkers,
    weaknesses: sampleHealthMarkers,
  );

  static const OrganDetail lungs = OrganDetail(
    name: "Lungs",
    condition: 0.66,
    meterPalette: StrengthMeterPalette.gold,
    wash: AppColors.backgroundGold,
    figure: OrganFigure(
      image: ImageManager.lungsLarge,
      width: 250,
      height: 220,
      top: 34,
      baseline: 285,
      hotspots: [
        OrganHotspot(left: 271, top: 99, tone: OrganTone.positive),
        OrganHotspot(left: 194, top: 104, tone: OrganTone.positive),
        OrganHotspot(left: 129, top: 174, tone: OrganTone.negative),
      ],
      callouts: [
        OrganCallout(
          text: "Recovery phase\nwith better\noxygen Supply",
          link: "View in Details →",
          left: 265,
          top: 108,
          width: 130,
          fontSize: 12,
          tone: OrganTone.positive,
          padding: EdgeInsets.fromLTRB(12, 8, 10, 8),
        ),
        OrganCallout(
          text: "Better Respiration\nCondition than Past.",
          left: 71,
          top: 34,
          width: 116,
          fontSize: 9.5,
          tone: OrganTone.positive,
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 7),
          shaded: true,
        ),
        OrganCallout(
          text: "Notice a minor\nblockage in the lower.",
          left: 6,
          top: 175,
          width: 120,
          fontSize: 9.5,
          tone: OrganTone.negative,
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 7),
          shaded: true,
        ),
      ],
    ),
    recommendations: [
      "Maintaining healthy lungs is essential for overall well-being and vitality",
      "Eating a lung-friendly diet rich in fruits, vegetables, whole grains, and antioxidants to support respiratory health.",
      "Avoiding smoking, air pollution, and harmful chemicals to protect lung function.",
      "Staying active with regular aerobic exercise, such as walking, swimming, or cycling, to strengthen lung capacity.",
      "Practicing deep breathing exercises and maintaining good.",
    ],
    riskTitle: "Chronic lungs Disease Risk Assessment",
    strengths: sampleHealthMarkers,
    weaknesses: sampleHealthMarkers,
  );

  static const Map<String, OrganDetail> _byOrgan = {
    "Heart": heart,
    "Lungs": lungs,
  };

  /// organs without a detail design return null, keeping their row inert
  static OrganDetail? forOrgan(String label) => _byOrgan[label];
}
