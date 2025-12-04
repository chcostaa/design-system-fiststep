import 'package:flutter/material.dart';
import 'package:haras_manager/scenes/home/home_view.dart';
import 'package:haras_manager/scenes/home/home_view_model.dart';
import 'package:haras_manager/coordinators/services_coordinator.dart';
import 'package:haras_manager/coordinators/animals_coordinator.dart';
import 'package:haras_manager/coordinators/reports_coordinator.dart';

class HomeCoordinator {
  Widget start() {
    final viewModel = HomeViewModel(this);
    return HomeView(viewModel: viewModel);
  }

  void openSettings(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Abrir configurações')),
    );
  }

  void goToAnimals(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => AnimalsCoordinator().start()),
    );
  }

  void goToServices(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => ServicesCoordinator().start()),
    );
  }

  void goToReports(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => ReportsCoordinator().start()),
    );
  }

  void onTabSelected(BuildContext context, int index) {
    if (index == 0) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => HomeCoordinator().start()),
      );
    } else if (index == 1) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => ServicesCoordinator().start()),
      );
    } else if (index == 2) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => AnimalsCoordinator().start()),
      );
    }
  }
}
