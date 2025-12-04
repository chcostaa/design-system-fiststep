import 'package:flutter/material.dart';
import 'package:haras_manager/core/constants/spacing.dart';
import 'package:haras_manager/core/constants/typography.dart';
import 'package:haras_manager/core/constants/colors.dart';
import 'package:haras_manager/design_system/components/cards/card_animal.dart';
import 'package:haras_manager/design_system/layout/bottom_tabs.dart';
import 'package:haras_manager/scenes/animals/animals_view_model.dart';

class AnimalsView extends StatefulWidget {
  final AnimalsViewModel viewModel;

  const AnimalsView({super.key, required this.viewModel});

  @override
  State<AnimalsView> createState() => _AnimalsViewState();
}

class _AnimalsViewState extends State<AnimalsView> {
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
      appBar: AppBar(title: const Text('Animais')),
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
                      Text('Animais', style: AppTypography.heading4),
                      Text(
                        '${widget.viewModel.animals.length} animais',
                        style: AppTypography.labelMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Expanded(
                    child: ListView.separated(
                      itemCount: widget.viewModel.animals.length,
                      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
                      itemBuilder: (_, i) {
                        final item = widget.viewModel.animals[i];
                        return CardAnimal(
                          name: item['name'] as String,
                          reports: item['reports'] as int,
                          imageUrl: item['image'] as String,
                          onTap: () => widget.viewModel.onTapAnimal(
                            context,
                            item['id'] as String,
                          ),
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
