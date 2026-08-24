part of 'health_profile_cubit.dart';

enum HealthProfileTab {
  genotype("Genotype"),
  phenotype("Phenotype");

  const HealthProfileTab(this.label);

  final String label;
}

@freezed
abstract class HealthProfileState with _$HealthProfileState {
  const factory HealthProfileState.initial({
    @Default(HealthProfileTab.phenotype) HealthProfileTab selectedTab,
  }) = _Initial;
}
