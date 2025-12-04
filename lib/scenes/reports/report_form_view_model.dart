import 'package:flutter/material.dart';
import 'package:haras_manager/coordinators/report_form_coordinator.dart';
import 'package:haras_manager/core/data/fake_api.dart';

class ReportFormViewModel extends ChangeNotifier {
  final ReportFormCoordinator coordinator;
  final String serviceId;
  final List<String> selectedAnimalIds;

  DateTime date = DateTime.now();
  String notes = '';
  bool isSaving = false;
  String serviceTitle = 'Serviço';
  List<Map<String, dynamic>> selectedAnimals = [];

  ReportFormViewModel(this.coordinator, this.serviceId, this.selectedAnimalIds);

  final FakeApi _api = FakeApi();

  Future<void> load() async {
    final s = await _api.fetchServiceById(serviceId);
    if (s != null && s.isNotEmpty) {
      serviceTitle = s['title'] ?? serviceTitle;
    }
    final List<Map<String, dynamic>> items = [];
    for (final id in selectedAnimalIds) {
      final a = await _api.fetchAnimalById(id);
      if (a != null && a.isNotEmpty) {
        items.add(a);
      }
    }
    selectedAnimals = items;
    notifyListeners();
  }

  void setDate(DateTime d) {
    date = d;
    notifyListeners();
  }

  void setNotes(String value) {
    notes = value;
    notifyListeners();
  }

  Future<void> save(BuildContext context) async {
    isSaving = true;
    notifyListeners();
    await _api.addReportsForAnimals(
      serviceId: serviceId,
      animalIds: selectedAnimalIds,
      date: date,
      title: serviceTitle,
    );
    if (!context.mounted) {
      isSaving = false;
      notifyListeners();
      return;
    }
    isSaving = false;
    notifyListeners();
    coordinator.finish(context);
  }
}
