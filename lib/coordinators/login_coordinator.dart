import 'package:flutter/material.dart';
import 'package:haras_manager/scenes/login/login_view.dart';
import 'package:haras_manager/scenes/login/login_view_model.dart';
import 'package:haras_manager/coordinators/home_coordinator.dart';

class LoginCoordinator {
  Widget start() {
    final viewModel = LoginViewModel(this);
    return LoginView(viewModel: viewModel);
  }

  void goToHome(BuildContext context) {
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => HomeCoordinator().start()));
  }

  void forgotPassword(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Recuperação de senha não implementada')),
    );
  }
}
