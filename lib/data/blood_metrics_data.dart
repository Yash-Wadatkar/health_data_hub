import 'package:health_data_hub/models/blood_metric.dart';
import 'package:health_data_hub/models/recommendation_group.dart';

const List<BloodMetric> bloodMetrics = [
  BloodMetric(
    name: "Hemoglobin (Hb)",
    description:
        "Hemoglobin is a protein in red blood cells that carries oxygen "
        "throughout your body.",
    value: "14.5 g/dL",
    range: "13.5 - 17.5 g/dL",
    status: MetricStatus.optimal,
  ),
  BloodMetric(
    name: "Glucose (Fasting)",
    description:
        "Blood sugar levels affect metabolism and energy. Well-regulated "
        "glucose helps prevent fatigue.",
    value: "88 mg/dL",
    range: "70 - 99 mg/dL",
    status: MetricStatus.optimal,
  ),
  BloodMetric(
    name: "Platelet Count",
    description:
        "Platelets are essential for blood clotting and wound healing. "
        "Balanced levels prevent excessive bleeding or clotting issues.",
    value: "250,000/µL",
    range: "150,000-450,\n000/µL",
    status: MetricStatus.optimal,
  ),
  BloodMetric(
    name: "WBC Count",
    description:
        "WBCs are the body's defense system, fighting infections and "
        "inflammation. A strong count ensures a resilient immune response.",
    value: "5,500/µL",
    range: "4,500-\n11,000/µL",
    status: MetricStatus.moderate,
  ),
  BloodMetric(
    name: "LDL Cholesterol",
    description:
        "\"Bad\" cholesterol can build up in arteries, increasing heart "
        "disease risk. Maintaining healthy levels is key for "
        "cardiovascular health.",
    value: "50 mg/dL",
    range: "<100 mg/dL",
    status: MetricStatus.moderate,
  ),
  BloodMetric(
    name: "Triglycerides",
    description:
        "These fats store unused calories for energy. Normal levels "
        "indicate good heart and metabolic health.",
    value: "20 mg/dL",
    range: "<150 mg/dL",
    status: MetricStatus.low,
  ),
];

const List<RecommendationGroup> bloodRecommendations = [
  RecommendationGroup(
    title: "Oxygen & Circulation",
    lead: "Hemoglobin & RBC (Normal):",
    detail:
        " Eat iron-rich foods like spinach and lean meats, and stay "
        "hydrated.",
  ),
  RecommendationGroup(
    title: "Cardiovascular Health",
    lead: "LDL Cholesterol (Slightly Elevated):",
    detail:
        " Reduce fried foods, processed snacks, and saturated fats; add "
        "fibre-rich oats, nuts, and olive oil.",
  ),
];
