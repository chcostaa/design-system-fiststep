import 'package:flutter/material.dart';
import 'package:haras_manager/scenes/animals/animals_view.dart';
import 'package:haras_manager/scenes/animals/animals_view_model.dart';
import 'package:haras_manager/coordinators/home_coordinator.dart';
import 'package:haras_manager/coordinators/services_coordinator.dart';
import 'package:haras_manager/scenes/animals/animal_detail_view.dart';
import 'package:haras_manager/scenes/animals/animal_detail_view_model.dart';

class AnimalsCoordinator {
  Widget start() {
    final vm = AnimalsViewModel(this);
    return AnimalsView(viewModel: vm);
  }

  void openAnimal(BuildContext context, String animalId) {
    final vm = AnimalDetailViewModel(this, animalId);
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => AnimalDetailView(viewModel: vm)),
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

  void onTabSelected(BuildContext context, int index) {
    if (index == 0) {
      goToHome(context);
    } else if (index == 1) {
      goToServices(context);
    }
  }
}
