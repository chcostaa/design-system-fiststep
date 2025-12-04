import 'package:flutter/material.dart';
import 'package:haras_manager/coordinators/reports_coordinator.dart';
import 'package:haras_manager/core/data/fake_api.dart';

class ReportsViewModel extends ChangeNotifier {
  final ReportsCoordinator coordinator;

  List<Map<String, String>> reports = [];

  int currentIndex = 0;
  bool isLoading = false;

  ReportsViewModel(this.coordinator);
  final FakeApi _api = FakeApi();

  Future<void> load() async {
    isLoading = true;
    notifyListeners();
    reports = await _api.fetchReports();
    isLoading = false;
    notifyListeners();
  }

  void onTabSelected(BuildContext context, int index) {
    currentIndex = index;
    notifyListeners();
    coordinator.onTabSelected(context, index);
  }

  void onTapReport(BuildContext context, String id) {
    coordinator.openReport(context, id);
  }
}
