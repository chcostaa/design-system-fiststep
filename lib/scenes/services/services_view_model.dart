import 'package:flutter/material.dart';
import 'package:haras_manager/coordinators/services_coordinator.dart';
import 'package:haras_manager/core/data/fake_api.dart';

class ServicesViewModel extends ChangeNotifier {
  final ServicesCoordinator coordinator;

  List<Map<String, String>> services = [];
  List<Map<String, String>> reports = [];

  int currentIndex = 1;
  bool isLoading = false;

  ServicesViewModel(this.coordinator);
  final FakeApi _api = FakeApi();

  Future<void> load() async {
    isLoading = true;
    notifyListeners();
    services = await _api.fetchServices();
    reports = await _api.fetchReports();
    isLoading = false;
    notifyListeners();
  }

  void onTabSelected(BuildContext context, int index) {
    currentIndex = index;
    notifyListeners();
    coordinator.onTabSelected(context, index);
  }

  void onTapService(BuildContext context, String id) {
    coordinator.openService(context, id);
  }

  void onTapReport(BuildContext context, String id) {
    coordinator.openReport(context, id);
  }

  String serviceTitleById(String id) {
    final s = services.firstWhere(
      (e) => e['id'] == id,
      orElse: () => const {'title': 'Serviço'},
    );
    return s['title'] ?? 'Serviço';
  }
}
