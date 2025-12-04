import 'package:flutter/material.dart';
import 'package:haras_manager/coordinators/home_coordinator.dart';
import 'package:haras_manager/core/data/fake_api.dart';

class HomeViewModel extends ChangeNotifier {
  final HomeCoordinator coordinator;

  String email = 'admin';
  String ranchName = 'Haras Premium';

  int animalsCount = 4;
  int servicesCount = 3;
  int reportsCount = 3;

  int currentIndex = 0;
  bool isLoading = false;

  HomeViewModel(this.coordinator);

  final FakeApi _api = FakeApi();

  Future<void> load() async {
    isLoading = true;
    notifyListeners();
    final summary = await _api.fetchHomeSummary();
    animalsCount = summary['animals'] ?? animalsCount;
    servicesCount = summary['services'] ?? servicesCount;
    reportsCount = summary['reports'] ?? reportsCount;
    isLoading = false;
    notifyListeners();
  }

  void onSettingsTap(BuildContext context) {
    coordinator.openSettings(context);
  }

  void onAnimalsTap(BuildContext context) {
    coordinator.goToAnimals(context);
  }

  void onServicesTap(BuildContext context) {
    coordinator.goToServices(context);
  }

  void onReportsTap(BuildContext context) {
    coordinator.goToReports(context);
  }

  void onTabSelected(BuildContext context, int index) {
    currentIndex = index;
    notifyListeners();
    coordinator.onTabSelected(context, index);
  }
}
