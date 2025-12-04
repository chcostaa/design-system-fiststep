import 'package:flutter/material.dart';
import 'package:haras_manager/coordinators/services_coordinator.dart';

class ReportFormCoordinator {
  void finish(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => ServicesCoordinator().start()),
    );
  }
}
