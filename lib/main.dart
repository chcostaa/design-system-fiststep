import 'package:flutter/material.dart';
import 'package:haras_manager/design_system/styles/theme.dart';
import 'package:haras_manager/coordinators/login_coordinator.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Haras Manager',
      theme: AppTheme.lightTheme,
      home: LoginCoordinator().start(),
    );
  }
}
