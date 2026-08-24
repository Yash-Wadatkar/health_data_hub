import 'package:flutter/painting.dart';
import 'package:health_data_hub/models/health_marker.dart';
import 'package:health_data_hub/presentation/ui/component/strength_meter.dart';

enum OrganTone { positive, negative }

/// glowing marker pinned onto the organ figure, laid out in stage coordinates
class OrganHotspot {
  const OrganHotspot({
    required this.left,
    required this.top,
    required this.tone,
  });

  final double left;
  final double top;
  final OrganTone tone;
}

/// annotation bubble pointing at a region of the organ figure
class OrganCallout {
  const OrganCallout({
    required this.text,
    required this.left,
    required this.top,
    required this.width,
    required this.fontSize,
    required this.tone,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    this.lineHeight = 1.4,
    this.shaded = false,
    this.link,
  });

  final String text;
  final double left;
  final double top;
  final double width;
  final double fontSize;
  final OrganTone tone;
  final EdgeInsets padding;
  final double lineHeight;
  final bool shaded;
  final String? link;
}

/// organ artwork plus the annotations floating around it
class OrganFigure {
  const OrganFigure({
    required this.image,
    required this.width,
    required this.height,
    required this.top,
    required this.baseline,
    required this.callouts,
    required this.hotspots,
  });

  final String image;
  final double width;
  final double height;
  final double top;

  /// stage line the hologram disk is anchored to
  final double baseline;

  final List<OrganCallout> callouts;
  final List<OrganHotspot> hotspots;
}

class OrganDetail {
  const OrganDetail({
    required this.name,
    required this.figure,
    required this.condition,
    required this.meterPalette,
    required this.wash,
    required this.recommendations,
    required this.riskTitle,
    required this.strengths,
    required this.weaknesses,
    this.description,
  });

  final String name;
  final OrganFigure figure;

  /// health score in the 0-1 range, rendered on the condition meter
  final double condition;

  final StrengthMeterPalette meterPalette;
  final Color wash;
  final String? description;
  final List<String> recommendations;
  final String riskTitle;
  final List<HealthMarker> strengths;
  final List<HealthMarker> weaknesses;
}
