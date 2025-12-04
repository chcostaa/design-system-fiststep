import 'package:flutter/material.dart';
import 'package:haras_manager/coordinators/animals_coordinator.dart';
import 'package:haras_manager/core/data/fake_api.dart';

class AnimalDetailViewModel extends ChangeNotifier {
  final AnimalsCoordinator coordinator;
  final String animalId;

  bool isLoading = false;
  Map<String, dynamic>? animal;
  List<Map<String, String>> reports = [];
  List<Map<String, String>> services = [];

  AnimalDetailViewModel(this.coordinator, this.animalId);

  final FakeApi _api = FakeApi();

  Future<void> load() async {
    isLoading = true;
    notifyListeners();
    animal = await _api.fetchAnimalById(animalId);
    reports = await _api.fetchReportsByAnimal(animalId);
    services = await _api.fetchServices();
    isLoading = false;
    notifyListeners();
  }

  String serviceTitleById(String id) {
    final s = services.firstWhere(
      (e) => e['id'] == id,
      orElse: () => const {'title': 'Serviço'},
    );
    return s['title'] ?? 'Serviço';
  }
}
