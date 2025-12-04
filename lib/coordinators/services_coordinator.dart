import 'package:flutter/material.dart';
import 'package:haras_manager/scenes/services/services_view.dart';
import 'package:haras_manager/scenes/services/services_view_model.dart';
import 'package:haras_manager/coordinators/home_coordinator.dart';
import 'package:haras_manager/coordinators/animals_coordinator.dart';
import 'package:haras_manager/coordinators/new_report_coordinator.dart';
import 'package:haras_manager/scenes/reports/report_detail_view.dart';
import 'package:haras_manager/scenes/reports/report_detail_view_model.dart';

class ServicesCoordinator {
  Widget start() {
    final vm = ServicesViewModel(this);
    return ServicesView(viewModel: vm);
  }

  void openService(BuildContext context, String serviceId) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => NewReportCoordinator().start(serviceId)),
    );
  }

  void openReport(BuildContext context, String reportId) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ReportDetailView(viewModel: ReportDetailViewModel(reportId))),
    );
  }

  void goToHome(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => HomeCoordinator().start()),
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
    } else if (index == 2) {
      goToAnimals(context);
    }
  }
}
