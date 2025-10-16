import 'package:flutter/material.dart';
import 'package:designsystemsampleapp/DesignSystem/Components/Buttons/ActionButton/action_button.dart';
import 'package:designsystemsampleapp/DesignSystem/Components/Buttons/ActionButton/action_button_view_model.dart';
import 'package:designsystemsampleapp/DesignSystem/Components/InputField/input_text.dart';
import 'package:designsystemsampleapp/DesignSystem/Components/InputField/input_text_view_model.dart';
import 'package:designsystemsampleapp/DesignSystem/shared/colors.dart';
import 'package:designsystemsampleapp/DesignSystem/shared/styles.dart'; 
import 'home_wrapper.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  void _login() {
    const String correctEmail = 'admin';
    const String correctPassword = 'admin';

    if (_emailController.text == correctEmail &&
        _passwordController.text == correctPassword) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeWrapper()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Credenciais inválidas. Use "admin" para email e senha.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Login',
                style: AppTextStyle.largeTitle,
              ),
              const SizedBox(height: 8),
              Text(
                'Entre com suas credenciais',
                style: AppTextStyle.body,
              ),
              const SizedBox(height: 32),
              StyledInputField.instantiate(
                viewModel: InputTextViewModel(
                  controller: _emailController,
                  placeholder: 'Email',
                  password: false,

                ),
              ),
              const SizedBox(height: 16),
StyledInputField.instantiate(
                viewModel: InputTextViewModel(
                  controller: _passwordController,
                  placeholder: 'Senha',
                  password: true,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                      color: normalBrandColor,
                    ),
                    onPressed: () {
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible;
                      });
                    },
                  ),

                ),
              ),
              const SizedBox(height: 32),
              ActionButton.instantiate(
                viewModel: ActionButtonViewModel(
                  text: 'Entrar',
                  onPressed: _login,
                  size: ActionButtonSize.large, 
                  style: ActionButtonStyle.primary, 
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
