import 'package:flutter_test/flutter_test.dart';
import 'package:health_data_hub/presentation/screens/health_profile_screen/cubit/health_profile_cubit.dart';

void main() {
  group('HealthProfileCubit', () {
    test('opens on the phenotype tab', () {
      final HealthProfileCubit cubit = HealthProfileCubit();

      expect(cubit.state.selectedTab, HealthProfileTab.phenotype);

      cubit.close();
    });

    test('selectTab switches to the requested tab', () {
      final HealthProfileCubit cubit = HealthProfileCubit();

      cubit.selectTab(HealthProfileTab.genotype);

      expect(cubit.state.selectedTab, HealthProfileTab.genotype);

      cubit.close();
    });

    test('re-selecting the open tab emits nothing', () async {
      final HealthProfileCubit cubit = HealthProfileCubit();
      final List<HealthProfileState> emitted = <HealthProfileState>[];
      final sub = cubit.stream.listen(emitted.add);

      cubit.selectTab(HealthProfileTab.phenotype);
      await Future<void>.delayed(Duration.zero);

      expect(emitted, isEmpty);

      await sub.cancel();
      await cubit.close();
    });
  });
}
