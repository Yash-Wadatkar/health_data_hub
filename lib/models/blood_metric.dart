enum MetricStatus { optimal, moderate, low }

class BloodMetric {
  const BloodMetric({
    required this.name,
    required this.description,
    required this.value,
    required this.range,
    required this.status,
  });

  final String name;
  final String description;
  final String value;
  final String range;
  final MetricStatus status;
}
