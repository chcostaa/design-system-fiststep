import 'package:flutter/material.dart';
import 'package:haras_manager/scenes/reports/reports_view.dart';
import 'package:haras_manager/scenes/reports/reports_view_model.dart';
import 'package:haras_manager/coordinators/home_coordinator.dart';
import 'package:haras_manager/coordinators/services_coordinator.dart';
import 'package:haras_manager/coordinators/animals_coordinator.dart';
import 'package:haras_manager/scenes/reports/report_detail_view.dart';
import 'package:haras_manager/scenes/reports/report_detail_view_model.dart';

class ReportsCoordinator {
  Widget start() {
    final vm = ReportsViewModel(this);
    return ReportsView(viewModel: vm);
  }

  void openReport(BuildContext context, String reportId) {
    final vm = ReportDetailViewModel(reportId);
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ReportDetailView(viewModel: vm)),
    );
  }

  void goToHome(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => HomeCoordinator().start()),
    );
  }

  void goToServices(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => ServicesCoordinator().start()),
    );
  }

  void goToAnimals(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => AnimalsCoordinator().start()),
    );
  }

  void onTabSelected(BuildContext context, int index) {
    if (index == 0) {
      goToHome(context);
    } else if (index == 1) {
      goToServices(context);
    } else if (index == 2) {
      goToAnimals(context);
    }
  }
}
