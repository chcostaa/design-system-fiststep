import 'package:flutter/material.dart';
import 'package:haras_manager/core/constants/spacing.dart';
import 'package:haras_manager/core/constants/typography.dart';
import 'package:haras_manager/design_system/components/user/user_view.dart';
import 'package:haras_manager/design_system/components/cards/card_dash.dart';
import 'package:haras_manager/design_system/layout/bottom_tabs.dart';
import 'package:haras_manager/scenes/home/home_view_model.dart';

class HomeView extends StatefulWidget {
  final HomeViewModel viewModel;

  const HomeView({super.key, required this.viewModel});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.addListener(_onChanged);
    widget.viewModel.load();
  }

  @override
  void dispose() {
    widget.viewModel.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  Widget _buildHeader() {
    return UserView(
      email: widget.viewModel.email,
      ranchName: widget.viewModel.ranchName,
      onSettingsTap: () => widget.viewModel.onSettingsTap(context),
    );
  }

  Widget _buildTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
      child: Center(
        child: Text('Início', style: AppTypography.heading4),
      ),
    );
  }

  Widget _buildCards() {
    return Column(
      children: [
        CardDash(
          title: 'Animais',
          icon: Icons.pets,
          value: widget.viewModel.animalsCount,
          onTap: () => widget.viewModel.onAnimalsTap(context),
        ),
        const SizedBox(height: AppSpacing.lg),
        CardDash(
          title: 'Serviços',
          icon: Icons.list,
          value: widget.viewModel.servicesCount,
          onTap: () => widget.viewModel.onServicesTap(context),
        ),
        const SizedBox(height: AppSpacing.lg),
        CardDash(
          title: 'Relatórios',
          icon: Icons.chat,
          value: widget.viewModel.reportsCount,
          onTap: () => widget.viewModel.onReportsTap(context),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Início')),
      body: widget.viewModel.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 600),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildHeader(),
                        _buildTitle(),
                        _buildCards(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
      bottomNavigationBar: BottomTabs(
        currentIndex: widget.viewModel.currentIndex,
        onTap: (i) => widget.viewModel.onTabSelected(context, i),
      ),
    );
  }
}
