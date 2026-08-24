import 'package:health_data_hub/models/risk_metric.dart';

const List<RiskMetric> riskMetrics = [
  RiskMetric(
    title: "Mentzer",
    range: "12.3 - 15.5 secs",
    value: "16.7",
    level: RiskLevel.moderate,
  ),
  RiskMetric(
    title: "HCV AntiBody",
    range: "< 0.389",
    value: "56.6",
    level: RiskLevel.low,
  ),
  RiskMetric(
    title: "Apolipoprotine A1",
    range: "12.3 - 15.5 secs",
    value: "14.9",
    level: RiskLevel.high,
  ),
  RiskMetric(
    title: "Prothorombine Time",
    range: "12.3 - 15.5 secs",
    value: "6.2",
    level: RiskLevel.moderate,
  ),
  RiskMetric(
    title: "HCV AntiBody",
    range: "< 0.389",
    value: "26.0",
    level: RiskLevel.low,
  ),
  RiskMetric(
    title: "Immunoglobulim E2",
    range: "< 152.9 KUI/L",
    value: "69",
    level: RiskLevel.high,
  ),
];
