import 'package:flutter/material.dart';
import 'package:haras_manager/coordinators/animals_coordinator.dart';
import 'package:haras_manager/core/data/fake_api.dart';

class AnimalsViewModel extends ChangeNotifier {
  final AnimalsCoordinator coordinator;

  List<Map<String, dynamic>> animals = [];

  int currentIndex = 2;
  bool isLoading = false;

  AnimalsViewModel(this.coordinator);
  final FakeApi _api = FakeApi();

  Future<void> load() async {
    isLoading = true;
    notifyListeners();
    animals = await _api.fetchAnimals();
    isLoading = false;
    notifyListeners();
  }

  void onTabSelected(BuildContext context, int index) {
    currentIndex = index;
    notifyListeners();
    coordinator.onTabSelected(context, index);
  }

  void onTapAnimal(BuildContext context, String id) {
    coordinator.openAnimal(context, id);
  }
}
