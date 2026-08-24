import 'package:flutter/material.dart';
import 'package:health_data_hub/core/constants/image_manager.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/presentation/ui/component/notched_panel_painter.dart';
import 'package:health_data_hub/presentation/ui/component/section_dropdown_button.dart';
import 'package:health_data_hub/presentation/ui/component/section_dropdown_menu.dart';

class OrganOption {
  const OrganOption(this.label, this.image);

  final String label;
  final String image;
}

class SectionOrganDropdownMenu extends StatelessWidget {
  const SectionOrganDropdownMenu({
    super.key,
    required this.selectedOrgan,
    required this.onOrganSelected,
    required this.onCollapse,
    required this.onOptionSelected,
  });

  static const List<OrganOption> organs = [
    OrganOption("Heart", ImageManager.heart),
    OrganOption("Lungs", ImageManager.lungs),
    OrganOption("kidneys", ImageManager.kidneys),
    OrganOption("Brain", ImageManager.brain),
    OrganOption("Bones", ImageManager.bones),
    OrganOption("Stomach", ImageManager.stomach),
    OrganOption("Intestine", ImageManager.intestine),
  ];

  static const double width = SectionDropdownMenu.width;
  static const double headerTop = 10;
  static const double headerHeight = 48;
  static const double listTop = 66;
  static const double organRowHeight = 52;
  static const double pillHeight = 46;
  static const double pillGap = 10;

  final int? selectedOrgan;
  final ValueChanged<int> onOrganSelected;
  final VoidCallback onCollapse;
  final ValueChanged<int> onOptionSelected;

  static double get _bloodTop =>
      listTop + organs.length * organRowHeight + pillGap;

  static double get height => _bloodTop + pillHeight * 2 + pillGap + 12;

  Rect get _notchTarget => selectedOrgan == null
      ? const Rect.fromLTWH(0, headerTop, 0, headerHeight)
      : Rect.fromLTWH(
          0,
          listTop + selectedOrgan! * organRowHeight,
          0,
          organRowHeight,
        );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: TweenAnimationBuilder<Rect?>(
        tween: RectTween(end: _notchTarget),
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeInOutCubic,
        builder: (context, notch, child) {
          return CustomPaint(
            painter: _OrganPanelPainter(
              notchTop: notch!.top,
              notchHeight: notch.height,
            ),
            child: child,
          );
        },
        child: Stack(
          children: [
            Positioned(
              top: headerTop,
              left: 0,
              right: 0,
              height: headerHeight,
              child: _header(),
            ),
            for (int i = 0; i < organs.length; i++)
              Positioned(
                top: listTop + i * organRowHeight,
                left: 0,
                right: 0,
                height: organRowHeight,
                child: i == selectedOrgan
                    ? _selectedOrganPill(organs[i])
                    : _organRow(i),
              ),
            Positioned(
              top: _bloodTop,
              left: 10,
              right: 10,
              height: pillHeight,
              child: _optionPill("Blood Metrics", index: 1),
            ),
            Positioned(
              top: _bloodTop + pillHeight + pillGap,
              left: 10,
              right: 10,
              height: pillHeight,
              child: _optionPill("Hormone", index: 2),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: onCollapse,
      child: Padding(
        padding: const EdgeInsets.only(left: 20, right: 14),
        child: Row(
          children: [
            Expanded(
              child: Text(
                "Organ Metrics",
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.orbitronSemiBold.copyWith(
                  fontSize: 16,
                  height: 1.1,
                  color: AppColors.white,
                ),
              ),
            ),
            const SectionDropdownButton(size: 22, pointsUp: true),
          ],
        ),
      ),
    );
  }

  Widget _selectedOrganPill(OrganOption organ) {
    return Padding(
      padding: const EdgeInsets.only(left: 24, right: 6, top: 5, bottom: 5),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.dropdownNotchTint,
          borderRadius: BorderRadius.circular(21),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 10,
              top: 0,
              bottom: 0,
              child: Center(
                child: Image.asset(organ.image, width: 32, height: 32),
              ),
            ),
            Center(
              child: Text(
                organ.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.spaceGroteskBold.copyWith(
                  fontSize: 16,
                  height: 1.1,
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _organRow(int index) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => onOrganSelected(index),
      child: Padding(
        padding: const EdgeInsets.only(left: 26),
        child: Row(
          children: [
            Image.asset(organs[index].image, width: 32, height: 32),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                organs[index].label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.spaceGroteskBold.copyWith(
                  fontSize: 14,
                  height: 1.1,
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _optionPill(String label, {required int index}) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onOptionSelected(index),
      child: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 20),
        decoration: BoxDecoration(
          color: AppColors.dropdownItem,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.orbitronBold.copyWith(
            fontSize: 15,
            height: 1.1,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }
}

class _OrganPanelPainter extends NotchedPanelPainter {
  const _OrganPanelPainter({required this.notchTop, required this.notchHeight});

  final double notchTop;
  final double notchHeight;

  @override
  NotchBand get notchBand => (top: notchTop, height: notchHeight);

  @override
  bool shouldRepaint(_OrganPanelPainter oldDelegate) {
    return oldDelegate.notchTop != notchTop ||
        oldDelegate.notchHeight != notchHeight;
  }
}
