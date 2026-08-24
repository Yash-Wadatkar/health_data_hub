enum RiskLevel { moderate, low, high }

class RiskMetric {
  const RiskMetric({
    required this.title,
    required this.range,
    required this.value,
    required this.level,
  });

  final String title;
  final String range;
  final String value;
  final RiskLevel level;
}
