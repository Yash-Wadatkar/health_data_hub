import 'package:get_it/get_it.dart';
import 'package:health_data_hub/core/di/injection.config.dart';
import 'package:injectable/injectable.dart';

final getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
Future<void> configureDependencyInjection() async {
  getIt.init();
}
