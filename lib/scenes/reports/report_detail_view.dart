import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:haras_manager/core/constants/spacing.dart';
import 'package:haras_manager/core/constants/typography.dart';
import 'package:haras_manager/core/constants/colors.dart';
import 'package:haras_manager/scenes/reports/report_detail_view_model.dart';
import 'package:haras_manager/design_system/components/buttons/button_action.dart';
import 'package:haras_manager/coordinators/reports_coordinator.dart';
import 'package:haras_manager/scenes/animals/animal_detail_view.dart';
import 'package:haras_manager/scenes/animals/animal_detail_view_model.dart';
import 'package:haras_manager/coordinators/animals_coordinator.dart';

class ReportDetailView extends StatefulWidget {
  final ReportDetailViewModel viewModel;

  const ReportDetailView({super.key, required this.viewModel});

  @override
  State<ReportDetailView> createState() => _ReportDetailViewState();
}

class _ReportDetailViewState extends State<ReportDetailView> {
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

  String _resolveImageUrl(String url) {
    if (kIsWeb) {
      final u = Uri.parse(url);
      final withoutScheme = '${u.host}${u.path}${u.hasQuery ? '?${u.query}' : ''}';
      return 'https://images.weserv.nl/?url=${Uri.encodeComponent(withoutScheme)}';
    }
    return url;
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.viewModel.report;
    final s = widget.viewModel.service;
    final a = widget.viewModel.animal;
    final title = s?['title'] ?? 'Relatório';
    final date = r?['date'] ?? '';
    final animalName = a?['name'] as String? ?? '';
    final animalImage = a?['image'] as String? ?? '';
    final serviceImage = s?['image'] ?? '';
    final animalId = r?['animalId'] ?? '';

    return Scaffold(
      appBar: AppBar(title: const Text('Detalhe do relatório')),
      body: widget.viewModel.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypography.heading3),
                  const SizedBox(height: AppSpacing.sm),
                  Text(date, style: AppTypography.caption.copyWith(color: AppColors.textSecondary)),
                  const SizedBox(height: AppSpacing.lg),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
                    child: serviceImage.isEmpty
                        ? Container(
                            height: 160,
                            color: AppColors.greyLight,
                            child: const Icon(Icons.image_not_supported),
                          )
                        : Image.network(
                            _resolveImageUrl(serviceImage),
                            height: 160,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 160,
                                color: AppColors.greyLight,
                                child: const Icon(Icons.image_not_supported),
                              );
                            },
                          ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
                    child: animalImage.isEmpty
                        ? Container(
                            height: 180,
                            color: AppColors.greyLight,
                            child: const Icon(Icons.image_not_supported),
                          )
                        : Image.network(
                            _resolveImageUrl(animalImage),
                            height: 180,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 180,
                                color: AppColors.greyLight,
                                child: const Icon(Icons.image_not_supported),
                              );
                            },
                          ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  GestureDetector(
                    onTap: animalId.isEmpty
                        ? null
                        : () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => AnimalDetailView(
                                  viewModel: AnimalDetailViewModel(AnimalsCoordinator(), animalId),
                                ),
                              ),
                            );
                          },
                    child: Text('Animal: $animalName', style: AppTypography.labelLarge),
                  ),
                ],
              ),
            ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ButtonAction(
              title: 'Voltar',
              onClick: () => Navigator.of(context).pop(),
            ),
            const SizedBox(height: AppSpacing.md),
            ButtonAction(
              title: 'Ver todos relatórios',
              onClick: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => ReportsCoordinator().start()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
