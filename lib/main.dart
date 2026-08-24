import 'package:flutter/material.dart';
import 'package:health_data_hub/core/di/injection.dart';
import 'package:health_data_hub/health_data_hub_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencyInjection();
  runApp(const HealthDataHubApp());
}
