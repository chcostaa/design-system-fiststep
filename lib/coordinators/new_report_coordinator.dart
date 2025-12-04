import 'package:flutter/material.dart';
import 'package:haras_manager/scenes/reports/new_report_select_view.dart';
import 'package:haras_manager/scenes/reports/new_report_select_view_model.dart';
import 'package:haras_manager/scenes/reports/report_form_view.dart';
import 'package:haras_manager/scenes/reports/report_form_view_model.dart';
import 'package:haras_manager/coordinators/report_form_coordinator.dart';

class NewReportCoordinator {
  Widget start(String serviceId) {
    final vm = NewReportSelectViewModel(this, serviceId);
    return NewReportSelectView(viewModel: vm);
  }

  void startReportForm(BuildContext context, String serviceId, List<String> selectedAnimalIds) {
    final vm = ReportFormViewModel(ReportFormCoordinator(), serviceId, selectedAnimalIds);
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => ReportFormView(viewModel: vm)),
    );
  }

  void finishReport(BuildContext context) {
    Navigator.of(context).pop();
  }
}
