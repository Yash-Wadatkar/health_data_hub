import 'package:flutter/material.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/presentation/ui/component/section_dropdown_menu.dart';

/// Vertical band the selection notch is carved along.
typedef NotchBand = ({double top, double height});

/// Rounded dropdown panel with a pill-shaped notch cut out of it, tinted so the
/// selected row reads as a hole punched through the panel rather than a chip
/// laid on top. Subclasses only decide where the notch sits.
abstract class NotchedPanelPainter extends CustomPainter {
  const NotchedPanelPainter();

  /// null paints a solid panel, with nothing selected
  NotchBand? get notchBand;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint panelPaint = Paint()..color = AppColors.dropdownPanel;
    final Path panel = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Offset.zero & size,
          const Radius.circular(SectionDropdownMenu.panelRadius),
        ),
      );

    final NotchBand? band = notchBand;
    if (band == null) {
      canvas.drawPath(panel, panelPaint);
      return;
    }

    final Path notch = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTRB(
            SectionDropdownMenu.notchLeftInset,
            band.top,
            size.width + SectionDropdownMenu.notchRightOverhang,
            band.top + band.height,
          ),
          Radius.circular(band.height / 2),
        ),
      );

    canvas.drawPath(
      Path.combine(PathOperation.difference, panel, notch),
      panelPaint,
    );
    canvas.drawPath(
      notch,
      Paint()..color = AppColors.dropdownNotchTint.withValues(alpha: 0.6),
    );
  }
}
