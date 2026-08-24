import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/models/organ_detail.dart';
import 'package:health_data_hub/presentation/ui/component/glow_dot.dart';
import 'package:health_data_hub/presentation/ui/component/hologram_stage.dart';

class OrganOverviewSection extends StatelessWidget {
  const OrganOverviewSection({required this.figure, super.key});

  final OrganFigure figure;

  @override
  Widget build(BuildContext context) {
    return HologramStage(
      figureBottom: figure.baseline,
      children: [
        Positioned(
          left: (HologramStage.width - figure.width) / 2,
          top: figure.top,
          child: Image.asset(
            figure.image,
            width: figure.width,
            height: figure.height,
          ),
        ),
        for (final OrganHotspot hotspot in figure.hotspots)
          Positioned(
            left: hotspot.left,
            top: hotspot.top,
            child: GlowDot(color: hotspot.tone.accent),
          ),
        for (final OrganCallout callout in figure.callouts)
          Positioned(
            left: callout.left,
            top: callout.top,
            child: _calloutBox(callout),
          ),
      ],
    );
  }

  Widget _calloutBox(OrganCallout callout) {
    final String? link = callout.link;

    return Container(
      width: callout.width,
      padding: callout.padding,
      decoration: ShapeDecoration(
        color: callout.shaded
            ? AppColors.black.withValues(alpha: 0.35)
            : null,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: callout.tone.accent),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            callout.text,
            style: AppTypography.spaceGroteskBold.copyWith(
              fontSize: callout.fontSize,
              height: callout.lineHeight,
              color: callout.tone.text,
            ),
          ),
          if (link != null) ...[
            const Gap(4),
            Text(
              link,
              style: AppTypography.spaceMonoBold.copyWith(
                fontSize: 8,
                color: callout.tone.accent,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

extension _OrganToneStyle on OrganTone {
  Color get accent => switch (this) {
    OrganTone.positive => AppColors.positive,
    OrganTone.negative => AppColors.negative,
  };

  Color get text => switch (this) {
    OrganTone.positive => AppColors.white,
    OrganTone.negative => AppColors.greyText,
  };
}
