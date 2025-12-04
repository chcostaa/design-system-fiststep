import 'package:flutter/material.dart';
import 'package:haras_manager/core/constants/spacing.dart';
import 'package:haras_manager/core/constants/colors.dart';
import 'package:haras_manager/core/constants/typography.dart';
import 'package:haras_manager/design_system/components/inputs/input_component.dart';
import 'package:haras_manager/design_system/components/buttons/button_action.dart';
import 'package:haras_manager/helpers/validators.dart';
import 'package:haras_manager/scenes/login/login_view_model.dart';

class LoginView extends StatefulWidget {
  final LoginViewModel viewModel;

  const LoginView({super.key, required this.viewModel});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  Widget _buildEmailInput() {
    return InputComponent(
      label: 'Email',
      placeholder: 'Digite seu email',
      initialValue: widget.viewModel.email,
      keyboardType: TextInputType.emailAddress,
      onChanged: widget.viewModel.setEmail,
      validator: Validators.email,
    );
  }

  Widget _buildPasswordInput() {
    return InputComponent(
      label: 'Senha',
      placeholder: 'Digite sua senha',
      initialValue: widget.viewModel.password,
      obscureText: true,
      enableVisibilityToggle: true,
      onChanged: widget.viewModel.setPassword,
      validator: Validators.password,
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    return ButtonAction(
      title: 'Entrar',
      isLoading: widget.viewModel.isLoading,
      onClick: () => widget.viewModel.submit(context),
    );
  }

  Widget _buildForgotButton(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: TextButton(
        onPressed: () => widget.viewModel.onForgotPasswordTap(context),
        child: const Text('Esqueci minha senha'),
      ),
    );
  }

  Widget _buildErrorText() {
    if (widget.viewModel.error == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: Text(
        widget.viewModel.error!,
        style: AppTypography.bodySmall.copyWith(color: AppColors.error),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Text(
            'Login',
            style: AppTypography.heading3,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        _buildEmailInput(),
        const SizedBox(height: AppSpacing.md),
        _buildPasswordInput(),
        const SizedBox(height: AppSpacing.lg),
        _buildSubmitButton(context),
        _buildErrorText(),
        const SizedBox(height: AppSpacing.md),
        _buildForgotButton(context),
      ],
    );
  }

  Widget _buildContent(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: _buildForm(context),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    widget.viewModel.addListener(_onChanged);
  }

  @override
  void dispose() {
    widget.viewModel.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _buildContent(context));
  }
}
