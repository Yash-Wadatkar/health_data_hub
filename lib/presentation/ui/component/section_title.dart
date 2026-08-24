import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/presentation/screens/blood_metrics_screen/blood_metrics_screen.dart';
import 'package:health_data_hub/data/organ_details_data.dart';
import 'package:health_data_hub/models/organ_detail.dart';
import 'package:health_data_hub/presentation/screens/organ_detail_screen/organ_detail_screen.dart';
import 'package:health_data_hub/presentation/ui/component/section_dropdown_button.dart';
import 'package:health_data_hub/presentation/ui/component/section_dropdown_menu.dart';
import 'package:health_data_hub/presentation/ui/component/section_organ_dropdown_menu.dart';
import 'package:health_data_hub/presentation/ui/navigation/fade_slide_page_route.dart';

class DropdownSelection {
  const DropdownSelection({
    this.optionIndex,
    this.organIndex,
    this.organExpanded = false,
  });

  final int? optionIndex;
  final int? organIndex;
  final bool organExpanded;

  DropdownSelection copyWith({
    int? optionIndex,
    int? organIndex,
    bool? organExpanded,
  }) {
    return DropdownSelection(
      optionIndex: optionIndex ?? this.optionIndex,
      organIndex: organIndex ?? this.organIndex,
      organExpanded: organExpanded ?? this.organExpanded,
    );
  }
}

class SectionTitle extends StatefulWidget {
  const SectionTitle(
    this.text, {
    super.key,
    this.options = _defaultOptions,
    this.fontSize = 17,
    this.currentOrgan,
    this.replacesRoute = false,
  });

  static const List<String> _defaultOptions = [
    "Organ Metrics",
    "Blood Metrics",
    "Hormone",
  ];

  final String text;
  final List<String> options;
  final double fontSize;

  /// organ the host screen already shows, opened preselected in the menu
  final String? currentOrgan;

  /// swap the current route rather than stacking another detail screen,
  /// so back always leads out to the health profile
  final bool replacesRoute;

  @override
  State<SectionTitle> createState() => _SectionTitleState();
}

class _SectionTitleState extends State<SectionTitle> {
  static const double _menuGap = 12;

  final LayerLink _link = LayerLink();
  final OverlayPortalController _controller = OverlayPortalController();
  late final ValueNotifier<DropdownSelection> _selection = ValueNotifier(
    _initialSelection,
  );

  /// a screen already showing an organ opens straight onto the organ list
  DropdownSelection get _initialSelection {
    final int index = _organIndex(widget.currentOrgan);
    return index < 0
        ? const DropdownSelection()
        : DropdownSelection(
            optionIndex: 0,
            organIndex: index,
            organExpanded: true,
          );
  }

  int _organIndex(String? label) => SectionOrganDropdownMenu.organs.indexWhere(
    (OrganOption organ) => organ.label == label,
  );

  @override
  void dispose() {
    _selection.dispose();
    super.dispose();
  }

  void _onSelected(int index) {
    if (index == 0) {
      _selection.value = _selection.value.copyWith(organExpanded: true);
      return;
    }
    _selection.value = _selection.value.copyWith(
      optionIndex: index,
      organExpanded: false,
    );
    if (widget.options[index] == "Blood Metrics") {
      _openBloodMetrics();
      return;
    }
    _controller.hide();
  }

  Future<void> _openBloodMetrics() async {
    /// let the selection blob settle before leaving the screen
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (!mounted) return;
    _controller.hide();

    final NavigatorState navigator = Navigator.of(context);
    final FadeSlidePageRoute<void> route = FadeSlidePageRoute<void>(
      page: const BloodMetricsScreen(),
    );
    if (widget.replacesRoute) {
      await navigator.pushReplacement<void, void>(route);
    } else {
      await navigator.push<void>(route);
    }

    if (!mounted) return;
    _selection.value = _initialSelection;
  }

  Future<void> _onOrganSelected(int index) async {
    _selection.value = _selection.value.copyWith(
      optionIndex: 0,
      organIndex: index,
    );

    /// let the selection blob settle before leaving the screen
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (!mounted) return;
    _controller.hide();

    /// only the organs with a detail design are navigable, and the one
    /// already on screen needs no trip at all
    final OrganOption organ = SectionOrganDropdownMenu.organs[index];
    final OrganDetail? detail = OrganDetails.forOrgan(organ.label);
    if (detail == null || organ.label == widget.currentOrgan) return;

    final NavigatorState navigator = Navigator.of(context);
    final FadeSlidePageRoute<void> route = FadeSlidePageRoute<void>(
      page: OrganDetailScreen(detail: detail),
    );
    if (widget.replacesRoute) {
      await navigator.pushReplacement<void, void>(route);
    } else {
      await navigator.push<void>(route);
    }

    /// the drill down is spent once the detail screen closes, so the menu
    /// reopens from the top instead of resuming on the organ it navigated to
    if (!mounted) return;
    _selection.value = _initialSelection;
  }

  void _dismiss() {
    _selection.value = _selection.value.copyWith(organExpanded: false);
    _controller.hide();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(
          child: Text(
            widget.text,
            textAlign: TextAlign.center,
            style: AppTypography.orbitronBold.copyWith(
              fontSize: widget.fontSize,
              height: 1.2,
              fontWeight: FontWeight.bold,
              color: AppColors.white,
            ),
          ),
        ),
        const Gap(10),
        CompositedTransformTarget(
          link: _link,
          child: OverlayPortal(
            controller: _controller,
            overlayChildBuilder: _menu,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                if (_controller.isShowing) {
                  _dismiss();
                } else {
                  _controller.show();
                }
              },
              child: const SectionDropdownButton(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _menu(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _dismiss,
          ),
        ),
        CompositedTransformFollower(
          link: _link,
          targetAnchor: Alignment.bottomRight,
          followerAnchor: Alignment.topRight,
          offset: const Offset(
            SectionDropdownMenu.anchorInsetFromRight,
            _menuGap,
          ),
          child: _MenuReveal(
            child: ValueListenableBuilder<DropdownSelection>(
              valueListenable: _selection,
              builder: (context, selection, child) {
                return selection.organExpanded
                    ? SectionOrganDropdownMenu(
                        selectedOrgan: selection.organIndex,
                        onOrganSelected: _onOrganSelected,
                        onCollapse: () {
                          _selection.value = selection.copyWith(
                            organExpanded: false,
                          );
                        },
                        onOptionSelected: _onSelected,
                      )
                    : SectionDropdownMenu(
                        options: widget.options,
                        selectedIndex: selection.optionIndex,
                        onSelected: _onSelected,
                      );
              },
            ),
          ),
        ),
      ],
    );
  }
}

/// fade + drop reveal played when the overlay is inserted
class _MenuReveal extends StatelessWidget {
  const _MenuReveal({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      child: child,
      builder: (context, t, child) {
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * -10),
            child: child,
          ),
        );
      },
    );
  }
}
