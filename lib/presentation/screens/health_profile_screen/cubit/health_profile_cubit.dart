import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'health_profile_cubit.freezed.dart';

part 'health_profile_state.dart';

@lazySingleton
class HealthProfileCubit extends Cubit<HealthProfileState> {
  HealthProfileCubit() : super(const HealthProfileState.initial());

  void selectTab(HealthProfileTab tab) {
    if (state.selectedTab == tab) return;
    emit(state.copyWith(selectedTab: tab));
  }
}
