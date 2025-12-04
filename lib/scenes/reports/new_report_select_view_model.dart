import 'package:flutter/material.dart';
import 'package:haras_manager/coordinators/new_report_coordinator.dart';
import 'package:haras_manager/core/data/fake_api.dart';

class NewReportSelectViewModel extends ChangeNotifier {
  final NewReportCoordinator coordinator;
  final String serviceId;

  bool isLoading = false;
  Map<String, String>? service;
  List<Map<String, dynamic>> animals = [];
  final Set<String> selectedAnimalIds = {};

  NewReportSelectViewModel(this.coordinator, this.serviceId);

  final FakeApi _api = FakeApi();

  Future<void> load() async {
    isLoading = true;
    notifyListeners();
    service = await _api.fetchServiceById(serviceId);
    animals = await _api.fetchAnimals();
    isLoading = false;
    notifyListeners();
  }

  void toggleSelect(String animalId) {
    if (selectedAnimalIds.contains(animalId)) {
      selectedAnimalIds.remove(animalId);
    } else {
      selectedAnimalIds.add(animalId);
    }
    notifyListeners();
  }

  void startReport(BuildContext context) {
    coordinator.startReportForm(context, serviceId, selectedAnimalIds.toList());
  }
}

