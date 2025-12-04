import 'package:flutter/material.dart';
import 'package:haras_manager/core/constants/spacing.dart';
import 'package:haras_manager/core/constants/typography.dart';
import 'package:haras_manager/core/constants/colors.dart';
import 'package:haras_manager/design_system/components/buttons/button_action.dart';
import 'package:haras_manager/design_system/components/inputs/input_component.dart';
import 'package:haras_manager/scenes/reports/report_form_view_model.dart';

class ReportFormView extends StatefulWidget {
  final ReportFormViewModel viewModel;

  const ReportFormView({super.key, required this.viewModel});

  @override
  State<ReportFormView> createState() => _ReportFormViewState();
}

class _ReportFormViewState extends State<ReportFormView> {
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
    String resolveImageUrl(String url) {
      final u = Uri.parse(url);
      final withoutScheme = '${u.host}${u.path}${u.hasQuery ? '?${u.query}' : ''}';
      return 'https://images.weserv.nl/?url=${Uri.encodeComponent(withoutScheme)}';
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Novo relatório')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.viewModel.serviceTitle, style: AppTypography.labelLarge),
            const SizedBox(height: AppSpacing.md),
            Text('Animais selecionados', style: AppTypography.heading4),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              height: 140,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: widget.viewModel.selectedAnimals.length,
                separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.md),
                itemBuilder: (_, i) {
                  final a = widget.viewModel.selectedAnimals[i];
                  final name = a['name'] as String? ?? '';
                  final imageUrl = a['image'] as String? ?? '';
                  return SizedBox(
                    width: 160,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
                          child: imageUrl.isEmpty
                              ? Container(
                                  height: 90,
                                  color: AppColors.greyLight,
                                  child: const Icon(Icons.image_not_supported),
                                )
                              : Image.network(
                                  resolveImageUrl(imageUrl),
                                  height: 90,
                                  width: 160,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      height: 90,
                                      color: AppColors.greyLight,
                                      child: const Icon(Icons.image_not_supported),
                                    );
                                  },
                                ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          name,
                          style: AppTypography.labelMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Selecionar data', style: AppTypography.heading4),
            const SizedBox(height: AppSpacing.md),
            CalendarDatePicker(
              firstDate: DateTime(2020),
              lastDate: DateTime(2030),
              initialDate: widget.viewModel.date,
              onDateChanged: widget.viewModel.setDate,
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Observações', style: AppTypography.heading4),
            const SizedBox(height: AppSpacing.md),
            InputComponent(
              label: 'Observações',
              placeholder: 'Digite suas observações',
              initialValue: widget.viewModel.notes,
              onChanged: widget.viewModel.setNotes,
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: ButtonAction(
          title: 'Salvar',
          isLoading: widget.viewModel.isSaving,
          onClick: () => widget.viewModel.save(context),
        ),
      ),
    );
  }
}
