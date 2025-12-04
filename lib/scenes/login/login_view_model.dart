import 'package:flutter/material.dart';
import 'package:haras_manager/coordinators/login_coordinator.dart';
import 'package:haras_manager/scenes/login/login_credentials.dart';

class LoginViewModel extends ChangeNotifier {
  final LoginCoordinator coordinator;
  LoginCredentials _credentials = const LoginCredentials();
  bool _isLoading = false;
  String? _error;

  LoginViewModel(this.coordinator);

  String get email => _credentials.email;
  String get password => _credentials.password;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get canSubmit => email.isNotEmpty && password.isNotEmpty && !_isLoading;

  void setEmail(String value) {
    _credentials = _credentials.copyWith(email: value);
    notifyListeners();
  }

  void setPassword(String value) {
    _credentials = _credentials.copyWith(password: value);
    notifyListeners();
  }

  Future<void> submit(BuildContext context) async {
    if (!canSubmit) return;
    _isLoading = true;
    _error = null;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 800));
    if (!context.mounted) {
      _isLoading = false;
      notifyListeners();
      return;
    }
    if (email == 'admin' && password == 'admin') {
      _isLoading = false;
      notifyListeners();
      coordinator.goToHome(context);
    } else {
      _isLoading = false;
      _error = 'Credenciais inválidas';
      notifyListeners();
    }
  }

  void onForgotPasswordTap(BuildContext context) {
    coordinator.forgotPassword(context);
  }
}
