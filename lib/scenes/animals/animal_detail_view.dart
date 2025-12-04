import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:haras_manager/core/constants/spacing.dart';
import 'package:haras_manager/core/constants/typography.dart';
import 'package:haras_manager/core/constants/colors.dart';
import 'package:haras_manager/design_system/components/cards/card_report.dart';
import 'package:haras_manager/scenes/reports/report_detail_view.dart';
import 'package:haras_manager/scenes/reports/report_detail_view_model.dart';
import 'package:haras_manager/scenes/animals/animal_detail_view_model.dart';

class AnimalDetailView extends StatefulWidget {
  final AnimalDetailViewModel viewModel;

  const AnimalDetailView({super.key, required this.viewModel});

  @override
  State<AnimalDetailView> createState() => _AnimalDetailViewState();
}

class _AnimalDetailViewState extends State<AnimalDetailView> {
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
    final name = widget.viewModel.animal?['name'] as String? ?? 'Animal';
    final imageUrl = widget.viewModel.animal?['image'] as String? ?? '';
    String resolveImageUrl(String url) {
      if (kIsWeb) {
        final u = Uri.parse(url);
        final withoutScheme = '${u.host}${u.path}${u.hasQuery ? '?${u.query}' : ''}';
        return 'https://images.weserv.nl/?url=${Uri.encodeComponent(withoutScheme)}';
      }
      return url;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLarge),
          child: imageUrl.isEmpty
              ? Container(
                  height: 200,
                  color: AppColors.greyLight,
                  child: const Icon(Icons.image_not_supported),
                )
              : Image.network(
                  resolveImageUrl(imageUrl),
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 200,
                      color: AppColors.greyLight,
                      child: const Icon(Icons.image_not_supported),
                    );
                  },
                ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(name, style: AppTypography.heading4),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Animal')),
      body: widget.viewModel.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: AppSpacing.lg),
                  Text('Relatórios', style: AppTypography.heading4),
                  const SizedBox(height: AppSpacing.md),
                  Expanded(
                    child: ListView.separated(
                      itemCount: widget.viewModel.reports.length,
                      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
                      itemBuilder: (_, i) {
                        final r = widget.viewModel.reports[i];
                        final title = widget.viewModel.serviceTitleById(r['serviceId'] ?? '');
                        return CardReport(
                          title: title,
                          date: r['date']!,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => ReportDetailView(
                                  viewModel: ReportDetailViewModel(r['id']!),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
