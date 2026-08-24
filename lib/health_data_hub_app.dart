import 'package:flutter/material.dart';
import 'package:health_data_hub/core/theme/app_theme.dart';
import 'package:health_data_hub/presentation/screens/health_profile_screen/health_profile_screen.dart';

class HealthDataHubApp extends StatelessWidget {
  const HealthDataHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Health Data Hub',
      theme: AppTheme.dark,
      home: const HealthProfileScreen(),
    );
  }
}
