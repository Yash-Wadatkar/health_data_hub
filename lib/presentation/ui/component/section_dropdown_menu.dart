import 'package:flutter/material.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/presentation/ui/component/notched_panel_painter.dart';
import 'package:health_data_hub/presentation/ui/component/section_dropdown_button.dart';

class SectionDropdownMenu extends StatelessWidget {
  const SectionDropdownMenu({
    super.key,
    required this.options,
    required this.onSelected,
    this.selectedIndex,
  });

  static const double width = 200;
  static const double panelRadius = 32;
  static const double panelPadding = 10;
  static const double itemHeight = 48;
  static const double itemGap = 42;
  static const double notchLeftInset = 20;
  static const double notchRightOverhang = 24;
  static const double buttonSize = 28;
  static const double anchorInsetFromRight = 24;

  final List<String> options;
  final int? selectedIndex;
  final ValueChanged<int> onSelected;

  static double heightFor(int optionCount) {
    return panelPadding * 2 +
        optionCount * itemHeight +
        (optionCount - 1) * itemGap;
  }

  static double _itemTop(int index) {
    return panelPadding + index * (itemHeight + itemGap);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: heightFor(options.length),
      child: CustomPaint(
        painter: _PanelPainter(selectedIndex: selectedIndex),
        child: Stack(
          children: [
            for (int i = 0; i < options.length; i++)
              Positioned(
                top: _itemTop(i),
                left: i == selectedIndex ? 0 : panelPadding,
                right: i == selectedIndex ? 0 : panelPadding,
                height: itemHeight,
                child: i == selectedIndex
                    ? _selectedItem(options[i], index: i)
                    : _item(options[i], index: i),
              ),
          ],
        ),
      ),
    );
  }

  Widget _item(String label, {required int index}) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onSelected(index),
      child: Container(
        padding: const EdgeInsets.only(left: 14, right: 8),
        decoration: BoxDecoration(
          color: AppColors.dropdownItem,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.orbitronBold.copyWith(
                  fontSize: 14,
                  height: 1.1,
                  color: AppColors.white,
                ),
              ),
            ),
            const SectionDropdownButton(size: buttonSize),
          ],
        ),
      ),
    );
  }

  Widget _selectedItem(String label, {required int index}) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => onSelected(index),
      child: Center(
        child: Text(
          label,
          style: AppTypography.orbitronSemiBold.copyWith(
            fontSize: 17,
            height: 1.1,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }
}

class _PanelPainter extends NotchedPanelPainter {
  const _PanelPainter({this.selectedIndex});

  final int? selectedIndex;

  @override
  NotchBand? get notchBand {
    final int? index = selectedIndex;
    return index == null
        ? null
        : (
            top: SectionDropdownMenu._itemTop(index),
            height: SectionDropdownMenu.itemHeight,
          );
  }

  @override
  bool shouldRepaint(_PanelPainter oldDelegate) {
    return oldDelegate.selectedIndex != selectedIndex;
  }
}
