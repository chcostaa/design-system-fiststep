import 'package:flutter/material.dart';
import 'package:haras_manager/core/constants/spacing.dart';
import 'package:haras_manager/core/constants/typography.dart';
import 'package:haras_manager/core/constants/colors.dart';
import 'package:haras_manager/design_system/components/cards/card_report.dart';
import 'package:haras_manager/design_system/layout/bottom_tabs.dart';
import 'package:haras_manager/scenes/reports/reports_view_model.dart';

class ReportsView extends StatefulWidget {
  final ReportsViewModel viewModel;

  const ReportsView({super.key, required this.viewModel});

  @override
  State<ReportsView> createState() => _ReportsViewState();
}

class _ReportsViewState extends State<ReportsView> {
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
      appBar: AppBar(title: const Text('Relatórios')),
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
                        final item = widget.viewModel.reports[i];
                        return CardReport(
                          title: item['title']!,
                          date: item['date']!,
                          onTap: () => widget.viewModel.onTapReport(context, item['id']!),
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
