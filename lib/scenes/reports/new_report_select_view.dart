import 'package:flutter/material.dart';
import 'package:haras_manager/core/constants/spacing.dart';
import 'package:haras_manager/core/constants/typography.dart';
import 'package:haras_manager/design_system/components/cards/card_animal.dart';
import 'package:haras_manager/design_system/components/buttons/button_action.dart';
import 'package:haras_manager/scenes/reports/new_report_select_view_model.dart';

class NewReportSelectView extends StatefulWidget {
  final NewReportSelectViewModel viewModel;

  const NewReportSelectView({super.key, required this.viewModel});

  @override
  State<NewReportSelectView> createState() => _NewReportSelectViewState();
}

class _NewReportSelectViewState extends State<NewReportSelectView> {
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

  @override
  Widget build(BuildContext context) {
    final title = widget.viewModel.service?['title'] ?? 'Serviço';
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: widget.viewModel.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Selecione animais', style: AppTypography.heading4),
                  const SizedBox(height: AppSpacing.lg),
                  Expanded(
                    child: ListView.separated(
                      itemCount: widget.viewModel.animals.length,
                      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
                      itemBuilder: (_, i) {
                        final a = widget.viewModel.animals[i];
                        final selected = widget.viewModel.selectedAnimalIds.contains(a['id'] as String);
                        return CardAnimal(
                          name: a['name'] as String,
                          reports: a['reports'] as int,
                          imageUrl: a['image'] as String,
                          onTap: () => widget.viewModel.toggleSelect(a['id'] as String),
                          showSelectButton: true,
                          isSelected: selected,
                          onSelectTap: () => widget.viewModel.toggleSelect(a['id'] as String),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  ButtonAction(
                    title: 'Iniciar relatório',
                    onClick: () => widget.viewModel.startReport(context),
                  ),
                ],
              ),
            ),
    );
  }
}

