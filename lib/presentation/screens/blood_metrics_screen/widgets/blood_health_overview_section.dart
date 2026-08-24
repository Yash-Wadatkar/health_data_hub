import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:health_data_hub/core/theme/foundations/colors/app_colors.dart';
import 'package:health_data_hub/core/theme/foundations/typography/app_typography.dart';
import 'package:health_data_hub/data/blood_metrics_data.dart';
import 'package:health_data_hub/models/blood_metric.dart';

class BloodHealthOverviewSection extends StatelessWidget {
  const BloodHealthOverviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(14, 16, 14, 6),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.overviewCardFill,
              AppColors.overviewCardDark,
            ],
            stops: [0, 0.8],
          ),
          border: Border.all(
            color: AppColors.overviewCardBorder.withValues(alpha: 0.85),
            width: 0.9,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Blood Health Overview",
              style: AppTypography.orbitronSemiBold.copyWith(
                fontSize: 14.5,
                height: 1.2,
                color: AppColors.white,
              ),
            ),
            const Gap(7),
            Text(
              "A detailed look at key blood metrics influencing your energy, "
              "immunity, and overall well-being.",
              style: AppTypography.openSansRegular.copyWith(
                fontSize: 9,
                height: 1.4,
                color: AppColors.overviewDescription,
              ),
            ),
            const Gap(16),
            _row(
              metrics: Text(
                "METRICS",
                style: _headerStyle,
              ),
              values: Text("VALUES", style: _headerStyle),
              range: Text("HEALTHY RANGE", style: _headerStyle),
              status: Text("STATUS", style: _headerStyle),
            ),
            const Gap(4),
            for (final BloodMetric metric in bloodMetrics) _metricRow(metric),
          ],
        ),
      ),
    );
  }

  static final TextStyle _headerStyle = AppTypography.spaceGroteskBold
      .copyWith(fontSize: 8.5, height: 1.2, color: AppColors.white);

  Widget _row({
    required Widget metrics,
    required Widget values,
    required Widget range,
    required Widget status,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 102, child: metrics),
        const Gap(8),
        Expanded(flex: 50, child: values),
        const Gap(8),
        Expanded(flex: 58, child: range),
        const Gap(8),
        Expanded(flex: 56, child: status),
      ],
    );
  }

  Widget _metricRow(BloodMetric metric) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: AppColors.white.withValues(alpha: 0.1),
            width: 0.7,
          ),
        ),
      ),
      child: _row(
        metrics: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              metric.name,
              style: AppTypography.spaceGroteskBold.copyWith(
                fontSize: 10.5,
                height: 1.2,
                color: AppColors.white,
              ),
            ),
            const Gap(4),
            Text(
              metric.description,
              style: AppTypography.openSansRegular.copyWith(
                fontSize: 6.8,
                height: 1.4,
                color: AppColors.overviewDescription,
              ),
            ),
          ],
        ),
        values: Text(
          metric.value,
          style: AppTypography.spaceGroteskRegular.copyWith(
            fontSize: 9.5,
            height: 1.3,
            color: AppColors.white,
          ),
        ),
        range: Text(
          metric.range,
          style: AppTypography.spaceGroteskRegular.copyWith(
            fontSize: 9,
            height: 1.35,
            color: AppColors.overviewDescription,
          ),
        ),
        status: Align(
          alignment: Alignment.centerLeft,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: metric.status.color.withValues(alpha: 0.12),
              border: Border.all(color: metric.status.color, width: 0.9),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              metric.status.label,
              maxLines: 1,
              overflow: TextOverflow.visible,
              softWrap: false,
              style: AppTypography.exo2Bold.copyWith(
                fontSize: 8.5,
                height: 1.2,
                fontStyle: FontStyle.italic,
                letterSpacing: 0,
                color: metric.status.color,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

extension _MetricStatusStyle on MetricStatus {
  Color get color => switch (this) {
    MetricStatus.optimal => AppColors.statusOptimal,
    MetricStatus.moderate => AppColors.statusModerate,
    MetricStatus.low => AppColors.statusLow,
  };

  String get label => switch (this) {
    MetricStatus.optimal => "Optimal",
    MetricStatus.moderate => "Moderate",
    MetricStatus.low => "Low",
  };
}
