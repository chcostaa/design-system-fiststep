import 'package:flutter/material.dart';
import 'package:haras_manager/core/constants/spacing.dart';
import 'package:haras_manager/core/constants/typography.dart';
import 'package:haras_manager/core/constants/colors.dart';
import 'package:haras_manager/design_system/components/cards/card_service.dart';
import 'package:haras_manager/design_system/components/cards/card_report.dart';
import 'package:haras_manager/design_system/layout/bottom_tabs.dart';
import 'package:haras_manager/scenes/services/services_view_model.dart';

class ServicesView extends StatefulWidget {
  final ServicesViewModel viewModel;

  const ServicesView({super.key, required this.viewModel});

  @override
  State<ServicesView> createState() => _ServicesViewState();
}

class _ServicesViewState extends State<ServicesView> {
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
    return Scaffold(
      appBar: AppBar(title: const Text('Serviços')),
      body: widget.viewModel.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Serviços', style: AppTypography.heading4),
                      Text(
                        '${widget.viewModel.services.length} serviços',
                        style: AppTypography.labelMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  SizedBox(
                    height: 240,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: widget.viewModel.services.length,
                      separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.md),
                      itemBuilder: (_, i) {
                        final item = widget.viewModel.services[i];
                        return CardService(
                          title: item['title']!,
                          imageUrl: item['image']!,
                          onTap: () => widget.viewModel.onTapService(
                            context,
                            item['id']!,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Relatórios', style: AppTypography.heading4),
                      Text(
                        '${widget.viewModel.reports.length} relatórios',
                        style: AppTypography.labelMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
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
                          onTap: () => widget.viewModel.onTapReport(context, r['id']!),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
      bottomNavigationBar: BottomTabs(
        currentIndex: widget.viewModel.currentIndex,
        onTap: (i) => widget.viewModel.onTabSelected(context, i),
      ),
    );
  }
}
